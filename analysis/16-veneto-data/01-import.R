## ===========================================================================
## analysis/16-veneto-data/01-import.R
## Deaths and resident population by municipality and age class, Veneto 2018.
##
##   input : data/raw/Mortality_mun_Veneto_2018.csv (latin-1 encoded)
##   output: data/processed/veneto_mortality_clean.rds  (municipality x age class)
##           data/processed/veneto_municipalities_clean.rds (one row per municipality)
## ===========================================================================

source("R/clean_data.R")
source("R/model_helpers.R")

veneto <- read_veneto_mortality("data/raw/Mortality_mun_Veneto_2018.csv")
mun <- build_veneto_municipalities(veneto)

c(municipalities = nrow(mun), deaths = sum(mun$deaths), population = sum(mun$PY))
## NOTE: the population sums to 8.0 million, against about 4.9 million
## residents of Veneto in 2018, and many municipalities have no row for some
## age classes: see the codebook (known problems) before using the exposure.

## small municipalities
c(below.100 = sum(mun$PY < 100), below.200 = sum(mun$PY < 200),
  below.500 = sum(mun$PY < 500))

## Reliability of the crude death rate: CV = 1/sqrt(deaths) for a Poisson
## count. Statistics Canada thresholds: acceptable <= 16.5% (>= 37 deaths),
## marginal 16.5%-33.3%, unacceptable > 33.3% (9 deaths or fewer)
table(mun$cv_class)

saveRDS(veneto, "data/processed/veneto_mortality_clean.rds")
saveRDS(mun, "data/processed/veneto_municipalities_clean.rds")
out <- mun; out[, c("share65", "share70", "rate", "cv")] <- round(out[, c("share65", "share70", "rate", "cv")], 5)
save_table(out, "veneto_municipalities")
