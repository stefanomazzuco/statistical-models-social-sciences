## ===========================================================================
## analysis/12-zenica-mixed-model/02-grafici.R
## One shrinkage factor (James-Stein) vs one factor per player (hierarchical
## model). Figures in output/figures (prefix zenica_mm_).
## Requires 01-modelli.R to have been run.
## ===========================================================================

library(ggplot2)
source("R/clean_data.R")
source("R/plot_helpers.R")

res <- readRDS("output/zenica_mm.rds")
D <- res$D
c.js <- attr(james_stein_prop(D$scored, D$taken), "c")

## shrinkage factor against the number of kicks
curve.df <- data.frame(n = seq(1, 30, by = 0.25))
curve.df$c_j <- res$tau2 / (res$tau2 + res$p.team * (1 - res$p.team) / curve.df$n)
p <- ggplot(D, aes(taken, c_j)) +
  geom_line(data = curve.df, aes(n, c_j), colour = "grey50") +
  geom_hline(yintercept = c.js, linetype = 2, colour = "firebrick") +
  geom_point() +
  geom_text(aes(label = player), size = 3, vjust = -0.8, check_overlap = TRUE) +
  annotate("text", x = 25, y = c.js, label = "James-Stein: same c for all",
           vjust = -0.6, size = 3, colour = "firebrick") +
  coord_cartesian(ylim = c(0, 1)) +
  labs(x = "Penalties taken", y = "Weight on the player's own record") +
  theme_bw()
save_figure("zenica_mm_shrinkage_factor", p)

## profile of the deviance of the logistic mixed model
p <- ggplot(res$prof, aes(sd.player, diff.from.min)) +
  geom_line() + geom_point() +
  geom_hline(yintercept = qchisq(0.95, 1), linetype = 3) +
  labs(x = "Between-player SD (logit scale)",
       y = "Deviance increase from the minimum") +
  theme_bw()
save_figure("zenica_mm_deviance_profile", p)
