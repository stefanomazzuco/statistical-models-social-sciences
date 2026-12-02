## ===========================================================================
## analysis/20-us-election-2024-shrinkage/01-modelli.R
## State estimates of the Harris two-party share from the ANES 2024 survey:
## sample proportions (MLE), James-Stein, multilevel logistic models.
## Tables in output/tables (prefix election2024_).
## ===========================================================================

source("R/clean_data.R")          # james_stein_prop()
source("R/model_helpers.R")
library(lme4)

e <- readRDS("data/processed/election2024_clean.rds")
anes <- e$anes; res <- e$res
ctrl <- glmerControl(optimizer = "bobyqa")

st <- res[, c("state", "harris24", "biden20", "z20")]
st$n <- as.vector(table(anes$state)[st$state])
st$y <- as.vector(tapply(anes$harris, anes$state, sum)[st$state])
st$y[is.na(st$y)] <- 0

## --- 1. MLE: the state sample proportion ----------------------------------------
st$raw <- ifelse(st$n > 0, st$y / st$n, NA)          # undefined for Wyoming

## --- 2. James-Stein: shrinkage towards the national sample share ------------------
## Normal approximation with unequal n (standardised scale), the same shrinkage
## factor c for every state; states without respondents get the target.
st$js <- as.numeric(js <- james_stein_prop(st$y, st$n))
c(target = attr(js, "p.team"), S = attr(js, "S"), c = attr(js, "c"),
  states = sum(st$n > 0))
## each state keeps a share c of its distance from the national share: a state
## with 2 respondents is shrunk in the same proportion as California

## --- 3. Multilevel logistic models: state-specific shrinkage ------------------------
## M0: logit(pi_j) = gamma_0 + U_j: the weight of the state's own data depends
##     on n_j, but the target is still the national mean of the survey
m0 <- glmer(harris ~ 1 + (1 | state), data = anes, family = binomial, control = ctrl)
## M1: + the logit of the Biden 2020 share: each state is shrunk towards a
##     regression line on the 2020 vote ("states that voted like it in 2020")
m1 <- glmer(harris ~ z20 + (1 | state), data = anes, family = binomial, control = ctrl)
sdU <- sapply(list(M0 = m0, M1 = m1), function(m) unname(attr(VarCorr(m)$state, "stddev")))
sdU
re0 <- ranef(m0)$state; re1 <- ranef(m1)$state
st$m0 <- plogis(fixef(m0)[1] + ifelse(st$state %in% rownames(re0),
                                      re0[as.character(st$state), 1], 0))
st$m1 <- plogis(fixef(m1)[1] + fixef(m1)["z20"] * st$z20 +
                  ifelse(st$state %in% rownames(re1), re1[as.character(st$state), 1], 0))
## Wyoming, without respondents, gets the national survey mean from James-Stein
## and M0, and the prediction from its 2020 vote from M1
st[st$state == "WY", c("n", "js", "m0", "m1", "harris24")]

## --- Accuracy against the results ------------------------------------------------
st$small <- st$n < 20
st$red   <- st$harris24 < 0.5
est_cols <- c(raw = "MLE (state sample share)", js = "James-Stein",
              m0 = "Multilevel, no predictors (M0)",
              m1 = "Multilevel + Biden 2020 (M1)")
perf <- do.call(rbind, lapply(names(est_cols), function(k) {
  ok <- !is.na(st[[k]])
  err <- st[[k]][ok] - st$harris24[ok]
  data.frame(model = est_cols[k], states = sum(ok),
             rmse.points = round(100 * sqrt(mean(err^2)), 1),
             mean.error.small.red = round(100 * mean(err[(st$small & st$red)[ok]]), 1),
             mean.error.all = round(100 * mean(err), 1),
             states.called = sum((st[[k]][ok] > 0.5) == (st$harris24[ok] > 0.5)),
             row.names = NULL)
}))
perf
## The survey leans towards Harris: shrinking towards its national share
## moves the small Republican states towards Harris; the 2020 vote gives a
## much better target.

out <- st; num <- c("raw", "js", "m0", "m1"); out[, num] <- round(out[, num], 4)
save_table(out[, c("state", "n", "y", num, "harris24", "biden20")], "election2024_state_estimates")
save_table(perf, "election2024_accuracy")
saveRDS(list(st = st, m0 = m0, m1 = m1, est_cols = est_cols, c.js = attr(js, "c"),
             target = attr(js, "p.team")), "output/election2024_models.rds")
