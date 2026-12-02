## ===========================================================================
## analysis/18-veneto-bym/01-modelli.R
## Municipal mortality in Veneto (2018): Poisson GLMM (exchangeable random
## effects) vs BYM2 model (spatial + unstructured random effects), fitted
## with INLA. Book chapter 10. Tables in output/tables (prefix veneto_bym_).
##
## REQUIREMENTS (not in the repository):
##  - the INLA package, not on CRAN:
##      install.packages("INLA", repos = c(getOption("repos"),
##        INLA = "https://inla.r-inla-download.org/R/stable"), dep = TRUE)
##  - the ISTAT boundaries of the municipalities at 1 January 2018
##    (non-generalised version, WGS84 UTM32N), from
##      https://www.istat.it/it/archivio/222527
##    Unzip into data/external/, so that the file below exists.
## ===========================================================================

shp_file <- "data/external/Limiti01012018/Com01012018/Com01012018_WGS84.shp"
if (!file.exists(shp_file))
  stop("Shapefile not found: download the ISTAT boundaries (see the header)")

source("R/model_helpers.R")
library(sf)
library(spdep)
library(INLA)
library(lme4)

mun <- readRDS("data/processed/veneto_municipalities_clean.rds")

## --- Municipal boundaries, harmonised with the data ----------------------------------
## The data use the municipalities existing at the end of 2018 / early 2019,
## the boundaries those at 1 January 2018: the municipalities merged since
## then are united, and Negrar was renamed Negrar di Valpolicella (2019).
comuni <- st_read(shp_file, quiet = TRUE)
veneto <- comuni[comuni$COD_REG == 5, ]
merged <- list(
  "Borgo Valbelluna"  = c("Trichiana", "Mel", "Lentiai"),
  "Borgo Veneto"      = c("Megliadino San Fidenzio", "Saletto", "Santa Margherita d'Adige"),
  "Colceresa"         = c("Mason Vicentino", "Molvena"),
  "Lusiana Conco"     = c("Conco", "Lusiana"),
  "Barbarano Mossano" = c("Barbarano Vicentino", "Mossano"),
  "Pieve del Grappa"  = c("Crespano del Grappa", "Paderno del Grappa"),
  "Valbrenta"         = c("Campolongo sul Brenta", "Cismon del Grappa",
                          "San Nazario", "Valstagna"),
  "Negrar di Valpolicella" = "Negrar")
veneto$name <- veneto$COMUNE
for (new in names(merged)) veneto$name[veneto$COMUNE %in% merged[[new]]] <- new
veneto <- aggregate(veneto["geometry"], by = list(name = veneto$name), FUN = function(x) x[1],
                    do_union = TRUE)

## match the names ignoring accents, case and punctuation
key <- function(x) gsub("[^a-z]", "", tolower(iconv(x, "UTF-8", "ASCII//TRANSLIT")))
idx <- match(key(mun$municipality), key(veneto$name))
if (anyNA(idx)) stop("Municipalities without a polygon: ",
                     paste(mun$municipality[is.na(idx)], collapse = ", "))
veneto <- veneto[idx, ]                       # same order as the data
veneto$municipality <- mun$municipality

## --- Neighbourhood graph (municipalities sharing a border) ----------------------
nb <- poly2nb(veneto)
summary(card(nb))                             # number of neighbours
graph_file <- tempfile(fileext = ".graph")
nb2INLA(graph_file, nb)
g <- inla.read.graph(graph_file)
mun$idx <- seq_len(nrow(mun))

## --- Poisson GLMM: exchangeable random effects (borrow from everybody) ---------
fit_glmm <- glmer(deaths ~ share65 + (1 | municipality) + offset(log(PY)),
                  data = mun, family = poisson)

## --- BYM2: b_i = sigma (sqrt(1 - phi) v_i + sqrt(phi) u_i) -----------------------
## u: spatially structured (ICAR, scaled), borrows from the neighbours;
## v: unstructured, as in the GLMM; phi: share of the variance that is spatial
fit_bym2 <- inla(deaths ~ share65 + f(idx, model = "bym2", graph = g) +
                   offset(log(PY)),
                 family = "poisson", data = mun,
                 control.compute = list(dic = TRUE, waic = TRUE))
summary(fit_bym2)
fit_bym2$summary.hyperpar                     # precision of b and phi

## In the bym/bym2 models the first n rows of summary.random$idx are the
## TOTAL area effect b_i, rows n+1..2n its spatially structured part u_i.
n <- nrow(mun)
mun$re_glmm  <- ranef(fit_glmm)$municipality[mun$municipality, 1]
mun$re_bym   <- fit_bym2$summary.random$idx$mean[1:n]
mun$re_spat  <- fit_bym2$summary.random$idx$mean[(n + 1):(2 * n)]
mun$rr_glmm  <- exp(mun$re_glmm)
mun$rr_bym   <- exp(mun$re_bym)

## How spatially correlated are the GLMM random effects? (Moran's I)
moran.test(mun$re_glmm, nb2listw(nb, style = "B", zero.policy = TRUE))

out <- mun[, c("municipality", "deaths", "PY", "share65", "cv_class",
               "re_glmm", "re_bym", "re_spat", "rr_glmm", "rr_bym")]
out[, 6:10] <- round(out[, 6:10], 4)
save_table(out, "veneto_bym_random_effects")
saveRDS(list(mun = mun, veneto = veneto, fit_bym2 = fit_bym2, fit_glmm = fit_glmm),
        "output/veneto_bym_models.rds")
