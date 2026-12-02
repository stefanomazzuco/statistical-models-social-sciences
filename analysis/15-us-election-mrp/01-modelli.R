## ===========================================================================
## analysis/15-us-election-mrp/01-modelli.R
## State estimates of the Clinton two-party share from the ANES 2016 survey:
## multilevel logistic models and post-stratification (MRP).
## Tables in output/tables (prefix election2016_).
## ===========================================================================

source("R/model_helpers.R")
library(lme4)

e <- readRDS("data/processed/election2016_clean.rds")
anes <- e$anes; res <- e$res; ps <- e$ps
ctrl <- glmerControl(optimizer = "bobyqa")

## --- M0: states only, shrinkage towards the national mean -------------------------
m0 <- glmer(clinton ~ 1 + (1 | state), data = anes, family = binomial, control = ctrl)
## --- M1: individual demographics + state random intercepts ----------------------
m1 <- glmer(clinton ~ female + age + race + educ + (1 | state),
            data = anes, family = binomial, control = ctrl)
## --- M2: as M1 + a state-level predictor (logit of Obama 2012 share) -------------
m2 <- glmer(clinton ~ female + age + race + educ + z12 + (1 | state),
            data = anes, family = binomial, control = ctrl)
round(summary(m2)$coefficients, 2)

## SD of the state effects: the 2012 vote explains most of the between-state
## variance, so M2 shrinks more, but towards a much better target
sdU <- sapply(list(M0 = m0, M1 = m1, M2 = m2),
              function(m) unname(attr(VarCorr(m)$state, "stddev")))
sdU
## centre of the shrinkage in M0: too pro-Clinton
plogis(fixef(m0)[1])

## --- State estimates ----------------------------------------------------------------
st <- res[, c("state", "clinton16", "obama12")]
st$n   <- as.numeric(table(anes$state)[st$state])
st$raw <- as.vector(tapply(anes$clinton, anes$state, mean)[st$state])
st$m0  <- plogis(fixef(m0)[1] + ranef(m0)$state[st$state, 1])

## post-stratification: predict every cell and average with weights N_c
ps$p1 <- predict(m1, newdata = ps, type = "response")
ps$p2 <- predict(m2, newdata = ps, type = "response")
st$mrp1 <- as.vector(with(ps, tapply(p1 * N, state, sum) / tapply(N, state, sum))[st$state])
st$mrp2 <- as.vector(with(ps, tapply(p2 * N, state, sum) / tapply(N, state, sum))[st$state])
national <- c(ANES.weighted = weighted.mean(anes$clinton, anes$weight),
              MRP.M1 = with(ps, sum(p1 * N) / sum(N)),
              MRP.M2 = with(ps, sum(p2 * N) / sum(N)),
              certified = e$nat_true)
round(100 * national, 1)

## --- Accuracy against the certified results ------------------------------------------
st$small <- st$n < 20                      # small states ...
st$red   <- st$clinton16 < 0.5             # ... won by Trump
est_cols <- c(raw = "Raw state share", m0 = "Multilevel, no predictors (M0)",
              mrp1 = "MRP, demographics (M1)",
              mrp2 = "MRP, demographics + Obama 2012 (M2)")
perf <- do.call(rbind, lapply(names(est_cols), function(k) {
  err <- st[[k]] - st$clinton16
  data.frame(model = est_cols[k], rmse.points = round(100 * sqrt(mean(err^2)), 1),
             mean.error.small.red = round(100 * mean(err[st$small & st$red]), 1),
             mean.error.all = round(100 * mean(err), 1),
             states.called = sum((st[[k]] > 0.5) == (st$clinton16 > 0.5)),
             row.names = NULL)
}))
perf
## shrinking towards the (pro-Clinton) national mean moves small Republican
## states towards Clinton; MRP limits the damage with a better target
## (demographics + 2012 vote) and a census correction of the sample composition

## --- Laplace vs adaptive Gauss-Hermite quadrature (one scalar random effect) -----
m2_agq <- update(m2, nAGQ = 10)
rbind(Laplace = c(fixef(m2)[c("raceBlack", "z12")], sigma_U = sdU[["M2"]]),
      AGQ10   = c(fixef(m2_agq)[c("raceBlack", "z12")],
                  sigma_U = attr(VarCorr(m2_agq)$state, "stddev")))

save_table(perf, "election2016_mrp_accuracy")
st.out <- st; st.out[, c("raw", "m0", "mrp1", "mrp2")] <- round(st.out[, c("raw", "m0", "mrp1", "mrp2")], 4)
save_table(st.out, "election2016_state_estimates")
save_table(hr_table(m2), "election2016_m2_coefficients")
saveRDS(list(m0 = m0, m1 = m1, m2 = m2, st = st, est_cols = est_cols),
        "output/election2016_models.rds")
