## ===========================================================================
## analysis/18-veneto-bym/02-grafici.R
## Maps: crude rates, GLMM and BYM2 relative risks. Figures in output/figures
## (prefix veneto_bym_). Requires 01-modelli.R (INLA + ISTAT boundaries).
## ===========================================================================

library(sf)
library(ggplot2)
source("R/plot_helpers.R")

mod <- readRDS("output/veneto_bym_models.rds")
map <- cbind(mod$veneto, mod$mun[, c("rate", "cv_class", "rr_glmm", "rr_bym")])

## --- Reliability of the crude rates (CV classes) ----------------------------------
p <- ggplot(map) + geom_sf(aes(fill = cv_class), colour = "white", linewidth = 0.05) +
  scale_fill_manual(values = c(Acceptable = "forestgreen", Marginal = "goldenrod2",
                               Unacceptable = "firebrick"), name = "CV class") +
  theme_void()
save_figure("veneto_bym_cv_classes", p, width = 6, height = 6)

## --- GLMM vs BYM2 relative risks, common colour scale ----------------------------
long <- rbind(data.frame(model = "GLMM (exchangeable)", rr = map$rr_glmm, geometry = map$geometry),
              data.frame(model = "BYM2 (spatial)", rr = map$rr_bym, geometry = map$geometry))
long <- st_as_sf(long)
long$model <- factor(long$model, levels = c("GLMM (exchangeable)", "BYM2 (spatial)"))
p <- ggplot(long) + geom_sf(aes(fill = rr), colour = NA) + facet_wrap(~ model) +
  scale_fill_viridis_c(option = "plasma", name = "Relative\nrisk") + theme_void()
save_figure("veneto_bym_glmm_vs_bym2", p, width = 9, height = 4.5)
