## ===========================================================================
## analysis/09-olympics-frailty/01-modelli.R
## Time to the first gold medal: discrete-time model with a shared frailty at
## the nation level (random-intercept logistic model).
## Tables in output/tables (prefix olympics_frailty_).
## ===========================================================================

source("R/model_helpers.R")
library(lme4)

pp <- readRDS("data/processed/olympics_first_gold_clean.rds")
pp <- subset(pp, !is.na(Age))

f <- gold ~ app + female + age10 + I(age10^2) + AtHome + Sport

## --- Without frailty (same as analysis/08) ------------------------------------------------
fit0 <- glm(f, family = binomial, data = pp)

## --- Shared frailty at the nation level --------------------------------------------------
## Athletes of the same nation (NOC) share training facilities, coaches,
## funding and sporting tradition: a random intercept alpha_NOC ~ N(0, sigma^2)
## is shared by all the person-periods of the athletes of that nation.
## Here a high "frailty" means a high propensity to win.
fit.noc <- glmer(update(f, . ~ . + (1 | NOC)), family = binomial, data = pp,
                 control = glmerControl(optimizer = "bobyqa"))
summary(fit.noc)

sigma <- attr(VarCorr(fit.noc)$NOC, "stddev")
c(sd.frailty = sigma,
  ## odds ratio between a nation at the 3rd and one at the 1st quartile of
  ## the frailty distribution
  OR.Q3.vs.Q1 = exp(2 * qnorm(0.75) * sigma))

## Likelihood ratio test of sigma = 0 (boundary: halve the p-value)
lr <- as.numeric(2 * (logLik(fit.noc) - logLik(fit0)))
c(LR = lr, p = 0.5 * pchisq(lr, 1, lower.tail = FALSE))

## --- Duration dependence with and without frailty --------------------------------------
## Without frailty the effect of experience is underestimated: athletes of
## strong nations win early and leave the risk set, so later appearances are
## increasingly made of athletes of weaker nations (Vaupel et al., 1979).
comp <- data.frame(term = names(coef(fit0))[1:8],
                   no.frailty = coef(fit0)[1:8],
                   nation.frailty = fixef(fit.noc)[1:8],
                   se.nation.frailty = sqrt(diag(vcov(fit.noc)))[1:8],
                   row.names = NULL)
comp[, -1] <- round(comp[, -1], 3)
comp
save_table(comp, "olympics_frailty_vs_glm")

## --- Predicted nation frailties --------------------------------------------------------
re <- ranef(fit.noc, condVar = TRUE)$NOC
nat <- data.frame(NOC = rownames(re), frailty = re[, 1],
                  se = sqrt(attr(re, "postVar")[1, 1, ]),
                  records = as.vector(table(pp$NOC)[rownames(re)]),
                  golds = as.vector(tapply(pp$gold, pp$NOC, sum)[rownames(re)]))
nat <- nat[order(-nat$frailty), ]
nat[, 2:3] <- round(nat[, 2:3], 3)
head(nat, 10)
save_table(nat, "olympics_frailty_nations")

## --- Athlete-level frailty (not run) --------------------------------------------------
## A frailty for each athlete nested in the nation, (1 | NOC/ID), does not
## converge: most athletes have one or two short spells and the event is rare,
## so the athlete frailty is not identified separately from the baseline.
## fit.ath <- glmer(update(f, . ~ . + (1 | NOC/ID)), family = binomial, data = pp,
##                  control = glmerControl(optimizer = "bobyqa"))

saveRDS(list(fit0 = fit0, fit.noc = fit.noc, nations = nat),
        "output/olympics_frailty_models.rds")
