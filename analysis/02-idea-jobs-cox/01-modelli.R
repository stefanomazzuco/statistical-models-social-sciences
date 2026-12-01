## ===========================================================================
## analysis/02-idea-jobs-cox/01-modelli.R
## Duration of job episodes: Cox models and diagnostics (Lab 2).
## Tables are saved in output/tables (prefix idea_jobs_).
## ===========================================================================

source("R/model_helpers.R")

dat <- readRDS("data/processed/idea_jobs_clean.rds")

## --- Cox model --------------------------------------------------------------------
cox1 <- coxph(Surv(DUR, EVENT) ~ female + EDU + cohort + area + lfx + age0 +
                contract, data = dat)
summary(cox1)
save_table(hr_table(cox1), "idea_jobs_cox1")

## Schoenfeld residuals
zph1 <- cox.zph(cox1)
zph1

## --- Stratification by sex ----------------------------------------------------
cox2 <- coxph(Surv(DUR, EVENT) ~ strata(female) + EDU + cohort + area + lfx +
                age0 + contract, data = dat)
summary(cox2)
cox.zph(cox2)

## --- Functional form: categorised experience, quadratic age ------------------
cox5 <- coxph(Surv(DUR, EVENT) ~ strata(female) + EDU + cohort + area +
                I(lfx > 0 & lfx <= 24) + I(lfx > 24 & lfx <= 72) + I(lfx > 72) +
                age0 + I(age0^2) + contract, data = dat)
summary(cox5)
AIC(cox2, cox5)
cox.zph(cox5)
save_table(hr_table(cox5), "idea_jobs_cox5")

## Schoenfeld tests of the three models
zph <- function(m, name) {
  z <- cox.zph(m)$table
  data.frame(model = name, term = rownames(z), round(z, 4), row.names = NULL)
}
save_table(rbind(zph(cox1, "cox1"), zph(cox2, "cox2"), zph(cox5, "cox5")),
           "idea_jobs_schoenfeld_tests")

saveRDS(list(cox1 = cox1, cox2 = cox2, cox5 = cox5),
        "output/idea_jobs_models.rds")
