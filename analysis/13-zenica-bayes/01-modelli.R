## ===========================================================================
## analysis/13-zenica-bayes/01-modelli.R
## Bayesian Beta-binomial model with a prior elicited from (invented)
## training-ground ratings. Tables in output/tables (prefix zenica_bayes_).
## ===========================================================================

source("R/clean_data.R")
source("R/model_helpers.R")

Z <- readRDS("data/processed/zenica_penalties_clean.rds")
Z$js <- as.numeric(james_stein_prop(Z$scored, Z$taken))

## --- External information: training ratings (INVENTED for teaching) ------------------
## Before the match the staff rates how each player takes penalties in
## training. This information is external to the match data and available
## before the shoot-out; it distinguishes players with identical records
## (Spinazzola vs Palestra, both 0/0) and may disagree with the data
## (Mancini 3/3 is only "fair", Tonali 0/1 is "good").
levels_tr <- c("poor", "fair", "good", "excellent")
training <- c(Retegui = "excellent", Esposito = "good", Mancini = "fair",
              Frattesi = "good", Tonali = "good", Cristante = "fair",
              Spinazzola = "fair", Calafiori = "fair", Palestra = "poor",
              Donnarumma = "poor", Locatelli = "excellent", Kean = "good",
              Barella = "good", Dimarco = "good", Politano = "fair",
              Bastoni = "fair")
Z$training <- factor(training[Z$player], levels = levels_tr)

## --- Eliciting the prior: theta_i ~ Beta(kappa * mu_i, kappa * (1 - mu_i)) ---------
## Step 1, centre: expected scoring probability for each rating, anchored to
## the Serie A average (about 78%)
mu_level <- c(poor = 0.65, fair = 0.75, good = 0.82, excellent = 0.88)
## Step 2, strength: kappa = prior sample size, "how many real penalties
## would it take to change your mind?"
kappa <- 20
## Step 3, check: implied 90% prior intervals, to be shown to the staff
prior.int <- t(sapply(mu_level, function(m)
  qbeta(c(0.05, 0.95), kappa * m, kappa * (1 - m))))
round(prior.int, 2)

## --- Posterior: conjugate updating ---------------------------------------------------
## theta_i | y_i ~ Beta(a_i + y_i, b_i + n_i - y_i): add goals to a_i and misses
## to b_i. The posterior mean is a weighted average of the MLE and the prior
## mean, with weight w_i = n_i / (n_i + kappa) on the data.
update_beta <- function(Z, kappa) {
  mu <- unname(mu_level[as.character(Z$training)])
  a  <- kappa * mu + Z$scored
  b  <- kappa * (1 - mu) + Z$missed
  data.frame(mu = mu, a = a, b = b, post = a / (a + b),
             lo = qbeta(0.05, a, b), hi = qbeta(0.95, a, b),
             w = Z$taken / (Z$taken + kappa))
}
Z <- cbind(Z, update_beta(Z, kappa))

tab <- Z[order(Z$status != "on the pitch", -Z$post, -Z$taken),
         c("player", "status", "scored", "taken", "training", "mu", "mle", "js",
           "w", "post", "lo", "hi")]
tab[, c("mle", "js", "w", "post", "lo", "hi")] <-
  round(tab[, c("mle", "js", "w", "post", "lo", "hi")], 3)
tab
save_table(tab, "zenica_bayes_estimates")

## --- Sensitivity to the weight of the staff's judgement ------------------------------
## players with many kicks hardly move; players with few kicks depend on
## kappa; players with no kicks: the posterior is the prior whatever kappa
kap <- c(5, 20, 50)
sens <- data.frame(player = Z$player, scored = Z$scored, taken = Z$taken,
                   sapply(kap, function(kk) round(update_beta(Z, kk)$post, 3)))
names(sens)[4:6] <- paste0("kappa.", kap)
sens <- sens[order(-sens$taken, sens$player), ]
sens
save_table(sens, "zenica_bayes_sensitivity")

saveRDS(list(Z = Z, kappa = kappa, mu_level = mu_level), "output/zenica_bayes.rds")
