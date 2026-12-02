## ===========================================================================
## analysis/17-veneto-glmm/03-diagnostica.R
## Simulation-based (DHARMa) residual diagnostics of the Poisson and negative
## binomial GLMMs. Figures and tables in output/ (prefix veneto_dharma_).
## Requires 01-modelli.R to have been run.
## ===========================================================================

source("R/model_helpers.R")
library(lme4)
library(DHARMa)

mun <- readRDS("data/processed/veneto_municipalities_clean.rds")
mod <- readRDS("output/veneto_glmm_models.rds")
vdat <- mod$vdat

## conditional simulation (random effects fixed at their conditional modes):
## more powerful for problems at the observation level
sim_res <- function(model, conditional, n = 250) {
  if (packageVersion("DHARMa") >= "0.5.0")
    simulateResiduals(model, n = n, simulateREs =
                        if (conditional) "conditional" else "unconditional")
  else
    simulateResiduals(model, n = n, re.form = if (conditional) NULL else NA)
}
set.seed(1234)
res_pois <- sim_res(mod$model2, conditional = TRUE)
res_nb   <- sim_res(mod$model3, conditional = TRUE)

## --- Overdispersion: variance of observed vs simulated residuals ------------------
## (with conditional simulation a ratio somewhat below 1 is not by itself a
## problem: the conditional modes have been fitted to the same data)
disp_pois <- testDispersion(res_pois, plot = FALSE)
disp_nb   <- testDispersion(res_nb,   plot = FALSE)

## --- Zero-inflation: observed vs expected zeros ---------------------------------
mean(vdat$deaths == 0)                 # share of cells without deaths
zi_pois <- testZeroInflation(res_pois, plot = FALSE)
zi_nb   <- testZeroInflation(res_nb,   plot = FALSE)

tests <- data.frame(model = rep(c("Poisson", "negative binomial"), 2),
                    test = rep(c("dispersion ratio", "zero-inflation ratio"), each = 2),
                    statistic = round(c(disp_pois$statistic, disp_nb$statistic,
                                        zi_pois$statistic, zi_nb$statistic), 3),
                    p = signif(c(disp_pois$p.value, disp_nb$p.value,
                                 zi_pois$p.value, zi_nb$p.value), 3))
tests

## --- Residuals by CV class of the municipality --------------------------------------
## uniformity within each class and Levene's test of homogeneity of variance
vdat$cv_class <- mun$cv_class[match(vdat$municipality, mun$municipality)]
pdf("output/figures/veneto_dharma_by_cv_class.pdf", width = 7, height = 6)
cat_pois <- testCategorical(res_pois, catPred = vdat$cv_class)
dev.off()
pdf("output/figures/veneto_dharma_by_cv_class_nb.pdf", width = 7, height = 6)
cat_nb <- testCategorical(res_nb, catPred = vdat$cv_class)
dev.off()
cat_pois$uniformity$p.value; cat_pois$homogeneity
cat_nb$uniformity$p.value;   cat_nb$homogeneity

pdf("output/figures/veneto_dharma_poisson.pdf", width = 9, height = 4)
plot(res_pois)
dev.off()

tests <- rbind(tests, data.frame(
  model = c("Poisson", "negative binomial"), test = "Levene across CV classes",
  statistic = round(c(cat_pois$homogeneity[["F value"]][1], cat_nb$homogeneity[["F value"]][1]), 3),
  p = signif(c(cat_pois$homogeneity[["Pr(>F)"]][1], cat_nb$homogeneity[["Pr(>F)"]][1]), 3)))
save_table(tests, "veneto_dharma_tests")
