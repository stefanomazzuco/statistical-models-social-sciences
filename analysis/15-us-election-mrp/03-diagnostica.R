## ===========================================================================
## analysis/15-us-election-mrp/03-diagnostica.R
## Simulation-based (DHARMa) residual diagnostics of the MRP model M2.
## Figures in output/figures, tables in output/tables (prefix election2016_dharma_).
## Requires 01-modelli.R to have been run.
## ===========================================================================

source("R/model_helpers.R")
library(lme4)
library(DHARMa)

e <- readRDS("data/processed/election2016_clean.rds")
anes <- e$anes
mod <- readRDS("output/election2016_models.rds")

## Randomized quantile residuals: simulate 250 data sets from the model and
## take the ECDF of the simulated values at the observed one; under a correct
## model they are uniform on [0, 1]. Unconditional simulation (random effects
## re-drawn) checks the model as a whole. The argument changed in DHARMa 0.5.0:
sim_res <- function(model, conditional, n = 250) {
  if (packageVersion("DHARMa") >= "0.5.0")
    simulateResiduals(model, n = n, simulateREs =
                        if (conditional) "conditional" else "unconditional")
  else
    simulateResiduals(model, n = n, re.form = if (conditional) NULL else NA)
}
set.seed(1234)
res_elec <- sim_res(mod$m2, conditional = FALSE)

pdf("output/figures/election2016_dharma.pdf", width = 9, height = 4)
plot(res_elec)
dev.off()

## Overdispersion cannot be identified for a binary response at the level of
## the single observation: aggregate the residuals by state (observed vs
## simulated numbers of Clinton voters in each state)
res_state <- recalculateResiduals(res_elec, group = anes$state)
disp <- testDispersion(res_state, plot = FALSE)
c(dispersion.ratio = unname(disp$statistic), p = disp$p.value)

## Residuals within each state: uniformity (KS) and Levene's test of
## homogeneity of variance across the states
## (plot = FALSE fails in some DHARMa versions: the plot goes to a file)
pdf("output/figures/election2016_dharma_by_state.pdf", width = 10, height = 5)
cat_elec <- testCategorical(res_elec, catPred = anes$state)
dev.off()
c(states.p.below.0.05 = sum(cat_elec$uniformity$p.value < 0.05),
  after.correction = sum(cat_elec$uniformity$p.value.cor < 0.05),
  expected.by.chance = 0.05 * 51)
cat_elec$homogeneity

save_table(data.frame(test = c("dispersion (by state)", "Levene across states"),
                      statistic = round(c(disp$statistic, cat_elec$homogeneity[["F value"]][1]), 3),
                      p = signif(c(disp$p.value, cat_elec$homogeneity[["Pr(>F)"]][1]), 3)),
           "election2016_dharma_tests")
