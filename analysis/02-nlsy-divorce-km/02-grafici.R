## ===========================================================================
## analysis/02-nlsy-divorce-km/02-grafici.R
## Marriage durations in the USA: figures of the book section (Lab 1).
## Figures are saved in output/figures (prefix nlsy_); the names recall the
## chunk labels used in the book (KaplanMeier0, NelsonAalen, KaplanMeier1,
## loglog). Requires 01-modelli.R to have been run.
## ===========================================================================

library(survival)
library(RColorBrewer)

mod <- readRDS("output/nlsy_km_models.rds")
fit0 <- mod$fit0
fit1 <- mod$fit1
cohorts <- c("1957-1958", "1959-1960", "1961-1962", "1963-1964")
cols <- brewer.pal(4, "Pastel1")   # as in the book

## --- Kaplan-Meier, whole sample ---------------------------------------------------
pdf("output/figures/nlsy_KaplanMeier0.pdf", width = 7, height = 4.5)
plot(fit0, xlab = "Years of marriage", ylab = "Survival function")
dev.off()

## --- Nelson-Aalen cumulative hazard, from the Kaplan-Meier estimate -------------
pdf("output/figures/nlsy_NelsonAalen.pdf", width = 7, height = 4.5)
plot(fit0$time, -log(fit0$surv), type = "s", xlab = "Years of marriage",
     ylab = "Cumulative hazard")
dev.off()

## --- Kaplan-Meier by birth cohort, with confidence intervals ------------------------
pdf("output/figures/nlsy_KaplanMeier1.pdf", width = 7, height = 4.5)
plot(fit1, col = cols, lwd = 2, conf.int = TRUE, xlab = "Years of marriage",
     ylab = "Survival function")
legend("bottomleft", cohorts, lty = 1, col = cols, lwd = 2, bty = "n")
dev.off()

## --- log(-log S(t)) against log(t): check of proportional hazards ------------------
pdf("output/figures/nlsy_loglog.pdf", width = 7, height = 4.5)
plot(fit1, fun = "cloglog", col = cols, lwd = 2, xlab = "Years of marriage (log scale)",
     ylab = "log cumulative hazard")
legend("topleft", cohorts, lty = 1, col = cols, lwd = 2, bty = "n")
dev.off()
