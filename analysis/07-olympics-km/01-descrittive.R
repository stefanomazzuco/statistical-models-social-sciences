## ===========================================================================
## analysis/07-olympics-km/01-descrittive.R
## Time to the first gold medal: Kaplan-Meier survival functions and
## discrete-time hazards by sex. Tables in output/tables (prefix olympics_km_).
## ===========================================================================

source("R/model_helpers.R")

pp     <- readRDS("data/processed/olympics_first_gold_clean.rds")   # person-period
spells <- readRDS("data/processed/olympics_spells_clean.rds")       # one row per spell

## --- Kaplan-Meier -------------------------------------------------------------------
## The Kaplan-Meier estimator needs ONE row per spell (duration = last observed
## appearance, event = gold). Spells observed from their 2nd or later
## appearance (the athlete took part in the event before 1968) enter the risk
## set late: Surv(entry - 1, period, gold) handles this left truncation.
km <- survfit(Surv(entry - 1, period, gold) ~ Sex, data = spells)
summary(km)

## Ignoring left truncation (Surv(period, gold)) the athletes who started
## before 1968 are wrongly counted at risk at their first appearances.
km.naive <- survfit(Surv(period, gold) ~ Sex, data = spells)

## survival at each appearance, both estimates
tab <- data.frame(summary(km, times = 1:6, extend = TRUE)[c("strata", "time", "n.risk",
                                                            "n.event", "surv")])
tab$surv.naive <- summary(km.naive, times = 1:6, extend = TRUE)$surv
tab$strata <- sub("Sex=", "", tab$strata)
tab[, c("surv", "surv.naive")] <- round(tab[, c("surv", "surv.naive")], 4)
tab
save_table(tab, "olympics_km_survival_by_sex")

## --- Discrete-time hazard ------------------------------------------------------------
## In discrete time the hazard is a probability: h(k) = Pr(gold at appearance k
## | no gold before). On person-period data it is simply the proportion of
## records at appearance k that end with a gold medal (life-table estimate);
## it equals 1 - S(k)/S(k-1) computed from the Kaplan-Meier above.
haz <- aggregate(cbind(at.risk = 1, golds = gold) ~ Sex + period, data = pp, FUN = sum)
haz$hazard <- round(haz$golds / haz$at.risk, 4)
haz <- haz[order(haz$Sex, haz$period), ]
## check: same as from the Kaplan-Meier
S <- summary(km, times = 0:6, extend = TRUE)
haz.km <- unlist(tapply(S$surv, S$strata, function(s) 1 - s[-1] / s[-length(s)]))
haz$hazard.km <- round(haz.km[seq_len(nrow(haz))], 4)
haz
save_table(haz, "olympics_km_hazard_by_sex")
## men: the hazard peaks at the 2nd-3rd appearance; women: at the 2nd

saveRDS(list(km = km, km.naive = km.naive, haz = haz), "output/olympics_km_models.rds")
