## ===========================================================================
## analysis/11-zenica-james-stein/01-modelli.R
## James-Stein estimates of the players' scoring probabilities, and a
## simulation of their mean squared error. Tables in output/tables (zenica_js_).
## ===========================================================================

source("R/clean_data.R")       # james_stein_prop()
source("R/model_helpers.R")

Z <- readRDS("data/processed/zenica_penalties_clean.rds")

## --- James-Stein estimate ------------------------------------------------------------
## Normal approximation: p_i ~ N(theta_i, sigma_i^2), sigma_i^2 = p(1-p)/n_i.
## theta_i^JS = p_team + c (p_i - p_team),  c = max(0, 1 - (k-3)/S),
## S = sum (p_i - p_team)^2 / sigma_i^2 compares the observed spread of the
## players with the spread expected by chance (about k - 1).
Z$js <- james_stein_prop(Z$scored, Z$taken)
p.team <- attr(Z$js, "p.team"); S <- attr(Z$js, "S"); c.js <- attr(Z$js, "c")
k <- sum(Z$has_data)
c(k = k, p.team = p.team, S = S, expected.S = k - 1, c = c.js)
## each player keeps a share c of his distance from the team average; the
## players without kicks receive the team average (they borrow everything)

tab <- Z[order(Z$status != "on the pitch", -Z$js, -Z$taken),
         c("player", "status", "scored", "taken", "mle", "js",
           "shootout_order", "shootout_scored")]
tab$mle <- round(tab$mle, 3); tab$js <- round(as.numeric(tab$js), 3)
tab
save_table(tab, "zenica_js_estimates")

## --- Does it pay off? A simulation ---------------------------------------------
## The true theta_i are unknown, so we invent them and replay the careers
## many times (same n_i), computing bias^2, variance and MSE of the MLE and
## of James-Stein for each player.
n.i <- Z$taken[Z$has_data]
players <- Z$player[Z$has_data]
scenarios <- list(
  A.similar = c(0.85, 0.82, 0.80, 0.80, 0.78, 0.70, 0.85, 0.80, 0.80, 0.75, 0.72),
  B.specialist.and.poor.taker =
              c(0.90, 0.85, 0.80, 0.80, 0.78, 0.70, 0.88, 0.80, 0.80, 0.70, 0.55))
simulate <- function(theta, R = 20000) {
  sim <- replicate(R, { y <- rbinom(length(n.i), n.i, theta)
                        rbind(mle = y / n.i, js = as.numeric(james_stein_prop(y, n.i))) })
  dec <- function(est) data.frame(bias2 = (rowMeans(est) - theta)^2,
                                  var = apply(est, 1, var))
  m <- dec(sim["mle", , ]); j <- dec(sim["js", , ])
  data.frame(player = players, n = n.i, theta = theta,
             bias2.mle = m$bias2, var.mle = m$var, mse.mle = m$bias2 + m$var,
             bias2.js = j$bias2, var.js = j$var, mse.js = j$bias2 + j$var)
}
set.seed(2026)
sim <- lapply(scenarios, simulate)
sim.tab <- do.call(rbind, Map(function(r, nm) cbind(scenario = nm, r), sim, names(sim)))
sim.tab[, -(1:4)] <- round(sim.tab[, -(1:4)], 5)
save_table(sim.tab, "zenica_js_simulation")

## total MSE: James-Stein wins in both scenarios ...
sapply(sim, function(r) c(mle = sum(r$mse.mle), js = sum(r$mse.js)))
## ... but not for every player: in scenario B the players who really differ
## from the others and have many kicks pay with a large squared bias
lapply(sim, function(r) r$player[r$mse.js > r$mse.mle])

saveRDS(list(Z = Z, sim = sim), "output/zenica_js.rds")
