## ===========================================================================
## analysis/24-vaers-km/01-modelli.R
## Time from COVID-19 vaccination to a life-threatening adverse event:
## Kaplan-Meier by manufacturer, Logrank test, probability of an event within
## 100 days (Lab 1, second example). Tables in output/tables (prefix vaers_).
## ===========================================================================

source("R/model_helpers.R")
library(survival)
v <- readRDS("data/processed/vaers_clean.rds")

fit <- survfit(Surv(time, Event) ~ manu, data = v)

## Logrank test: Janssen and "unknown" have many more events than expected
survdiff(Surv(time, Event) ~ manu, data = v)
## Peto & Peto version (more weight to early differences)
survdiff(Surv(time, Event) ~ manu, data = v, rho = 1)

## survival at 7, 30, 100 days and probability of an event within 100 days
s <- summary(fit, times = c(7, 30, 100))
tab <- data.frame(manufacturer = sub("manu=", "", s$strata), day = s$time,
                  at_risk = s$n.risk, surv = round(s$surv, 4),
                  lower = round(s$lower, 4), upper = round(s$upper, 4),
                  prob_event = round(1 - s$surv, 4))
tab[tab$day == 100, ]
save_table(tab, "vaers_km_by_manufacturer")

## a possible confounder: COVID-19 at vaccination. Janssen patients had COVID
## less often, so it does not explain the higher risk; stratified Logrank
round(tapply(v$Covid, v$manu, mean), 3)
survdiff(Surv(time, Event) ~ manu + strata(Covid), data = v)
