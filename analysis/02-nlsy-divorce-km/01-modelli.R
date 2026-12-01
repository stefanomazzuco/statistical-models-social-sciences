## ===========================================================================
## analysis/02-nlsy-divorce-km/01-modelli.R
## Marriage durations in the USA: Kaplan-Meier, quantiles, Logrank and
## Peto & Peto tests by birth cohort (Lab 1, book section "Marriage durations
## in USA"). Tables are saved in output/tables (prefix nlsy_km_).
## ===========================================================================

source("R/model_helpers.R")

divorce <- readRDS("data/processed/nlsy_divorce_clean.rds")
surv0 <- Surv(divorce$MARDUR, divorce$event)

## --- Whole sample -----------------------------------------------------------------
fit0 <- survfit(surv0 ~ 1, data = divorce)
fit0                                  # median not reached

## --- By two-year birth cohort ----------------------------------------------------------
fit1 <- survfit(surv0 ~ BIRTY2, data = divorce)
fit1

## 25th percentile: duration by which 25% of marriages have ended, S(t) = 0.75
q25 <- quantile(fit1, probs = 0.25)
s10 <- summary(fit1, times = 10)
km <- data.frame(cohort = levels(divorce$BIRTY2),
                 n = fit1$n,
                 events = as.vector(summary(fit1)$table[, "events"]),
                 median = as.vector(summary(fit1)$table[, "median"]),
                 p25 = as.vector(q25$quantile),
                 p25.lower = as.vector(q25$lower),
                 p25.upper = as.vector(q25$upper),
                 surv10 = s10$surv, surv10.lower = s10$lower,
                 surv10.upper = s10$upper)
km[, -(1:3)] <- round(km[, -(1:3)], 3)
km
save_table(km, "nlsy_km_by_cohort")

## --- Tests: Logrank (rho = 0) and Peto & Peto (rho = 1) ---------------------------
lr <- survdiff(surv0 ~ BIRTY2, data = divorce)
pp <- survdiff(surv0 ~ BIRTY2, data = divorce, rho = 1)
lr; pp
tests <- data.frame(test = c("Logrank", "Peto & Peto"),
                    chisq = round(c(lr$chisq, pp$chisq), 2),
                    df = length(lr$n) - 1,
                    p = signif(c(pchisq(lr$chisq, length(lr$n) - 1, lower.tail = FALSE),
                                 pchisq(pp$chisq, length(pp$n) - 1, lower.tail = FALSE)), 3))
tests
save_table(tests, "nlsy_km_tests_cohort")

saveRDS(list(fit0 = fit0, fit1 = fit1), "output/nlsy_km_models.rds")
