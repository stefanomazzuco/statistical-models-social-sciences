## ===========================================================================
## analysis/12-zenica-mixed-model/01-modelli.R
## Player-specific shrinkage: the hierarchical (mixed) model.
## Tables in output/tables (prefix zenica_mm_).
## ===========================================================================

source("R/clean_data.R")
source("R/model_helpers.R")
library(lme4)

Z <- readRDS("data/processed/zenica_penalties_clean.rds")
Z$js <- as.numeric(james_stein_prop(Z$scored, Z$taken))
D <- subset(Z, has_data)
p.team <- sum(D$scored) / sum(D$taken)
sigma2 <- p.team * (1 - p.team) / D$taken     # sampling variance of each MLE

## --- 1. Normal approximation: shrinkage factor c_j for each player ------------------
## In the hierarchical model theta_j ~ N(p_team, tau^2), and the best
## prediction is  c_j * p_j + (1 - c_j) * p_team  with
## c_j = tau^2 / (tau^2 + sigma_j^2): it depends on the number of kicks n_j,
## unlike the single James-Stein factor c.
## Method-of-moments estimate of the between-player variance tau^2:
tau2 <- max(0, mean((D$mle - p.team)^2 - sigma2))
D$c_j <- tau2 / (tau2 + sigma2)
D$hm  <- p.team + D$c_j * (D$mle - p.team)
c(tau2 = tau2, c.js = attr(james_stein_prop(Z$scored, Z$taken), "c"))
D[order(-D$taken), c("player", "scored", "taken", "mle", "js", "c_j", "hm")]
## Retegui (28 kicks) keeps most of his own information, Tonali (1 kick)
## almost none. Caveat: tau2 is inflated by the 0/1 and 0/2 records, for
## which the normal approximation is poor.

## --- 2. Logistic mixed model (no normal approximation) ------------------------------
## y_j ~ Binomial(n_j, theta_j), logit(theta_j) = beta_0 + u_j, u_j ~ N(0, s^2)
mm <- glmer(cbind(scored, missed) ~ 1 + (1 | player), family = binomial, data = D)
summary(mm)
isSingular(mm)
## The maximum likelihood estimate of the between-player standard deviation
## is 0 (boundary, "singular" fit): with so few kicks the data cannot detect
## any difference between the players, so the mixed model shrinks everybody
## to the team average, plogis(beta_0):
plogis(fixef(mm))
## The likelihood is very flat in s: deviance profile on a grid of values
s.grid <- c(0, 0.25, 0.5, 0.75, 1, 1.5)
devfun <- glmer(cbind(scored, missed) ~ 1 + (1 | player), family = binomial,
                data = D, devFunOnly = TRUE)       # function of c(sd, beta_0)
prof <- sapply(s.grid, function(s)
  optimize(function(b) devfun(c(s, b)), c(-2, 5))$objective)
prof <- data.frame(sd.player = s.grid, deviance = round(prof, 3),
                   diff.from.min = round(prof - min(prof), 3))
prof
## a between-player SD up to about 0.95 on the logit scale is compatible with
## the data (deviance increase < 3.84): with SD = 0.95, 95% of the players
## would score between about 38% and 96% of their penalties. The zero
## estimate means "no evidence of differences", not "no differences".

tab <- D[order(-D$taken), c("player", "scored", "taken", "mle", "js", "c_j", "hm")]
tab$glmm <- plogis(coef(mm)$player[tab$player, 1])
tab[, -(1:3)] <- round(tab[, -(1:3)], 3)
save_table(tab, "zenica_mm_estimates")
save_table(prof, "zenica_mm_profile")

saveRDS(list(D = D, tab = tab, prof = prof, p.team = p.team, tau2 = tau2),
        "output/zenica_mm.rds")
