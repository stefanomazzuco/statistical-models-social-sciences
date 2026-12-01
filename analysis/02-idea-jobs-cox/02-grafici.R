## ===========================================================================
## analysis/02-idea-jobs-cox/02-grafici.R
## Duration of job episodes: diagnostic plots (Lab 2).
## Figures are saved in output/figures (prefix idea_jobs_).
## Requires 01-modelli.R to have been run.
## ===========================================================================

source("R/model_helpers.R")
source("R/plot_helpers.R")

dat <- readRDS("data/processed/idea_jobs_clean.rds")
mod <- readRDS("output/idea_jobs_models.rds")

## --- Scaled Schoenfeld residuals of the first model --------------------------------
pdf("output/figures/idea_jobs_schoenfeld.pdf", width = 9, height = 7)
par(mfrow = c(3, 3))
plot(cox.zph(mod$cox1))
dev.off()

## --- Martingale residuals: experience ------------------------------------------------
cox3 <- coxph(Surv(DUR, EVENT) ~ strata(female) + EDU + cohort + area + age0 +
                contract, data = dat)
dat$resid_mart <- residuals(cox3, type = "martingale")
p <- plot_martingale(dat, "lfx", title = "Labour market experience",
                     xlab = "Experience (months)", zero.point = TRUE)
save_figure("idea_jobs_martingale_lfx", p)

## --- Martingale residuals: age at the start of the episode -------------------------
cox4 <- coxph(Surv(DUR, EVENT) ~ strata(female) + EDU + cohort + area + lfx +
                contract, data = dat)
dat$resid_mart <- residuals(cox4, type = "martingale")
p <- plot_martingale(dat, "age0", title = "Age at the start of the episode",
                     xlab = "Age (years)")
save_figure("idea_jobs_martingale_age0", p)
