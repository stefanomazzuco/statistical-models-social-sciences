## ===========================================================================
## analysis/11-zenica-james-stein/02-grafici.R
## MLE vs James-Stein estimates, and the bias-variance decomposition of the
## simulation. Figures in output/figures (prefix zenica_js_).
## Requires 01-modelli.R to have been run.
## ===========================================================================

library(ggplot2)
source("R/plot_helpers.R")

res <- readRDS("output/zenica_js.rds")
Z <- res$Z
p.team <- attr(Z$js, "p.team")
Z$js <- as.numeric(Z$js)

## --- Before and after James-Stein ---------------------------------------------------
Z$lab <- sprintf("%s (%d/%d)", Z$player, Z$scored, Z$taken)
Z$lab <- factor(Z$lab, levels = Z$lab[order(Z$status != "on the pitch", -Z$js)][16:1])
p <- ggplot(Z, aes(y = lab)) +
  geom_vline(xintercept = p.team, linetype = 3) +
  geom_segment(data = subset(Z, has_data),
               aes(x = mle, xend = js, yend = lab), colour = "grey50",
               arrow = arrow(length = unit(0.12, "cm"))) +
  geom_point(data = subset(Z, has_data), aes(x = mle, size = taken), shape = 21) +
  geom_point(aes(x = js, colour = status), size = 2) +
  scale_size_area(max_size = 5, name = "penalties") +
  scale_y_discrete(drop = FALSE) +
  labs(x = "Probability of scoring a penalty (open: MLE; filled: James-Stein)",
       y = NULL, colour = "at the shoot-out") +
  coord_cartesian(xlim = c(0, 1)) + theme_bw()
save_figure("zenica_js_estimates", p, height = 5)

## --- Simulation: MSE = bias^2 + variance, by player ------------------------------
long <- do.call(rbind, lapply(names(res$sim), function(s) {
  r <- res$sim[[s]]
  rbind(data.frame(scenario = s, player = r$player, estimator = "MLE",
                   component = c(rep("variance", nrow(r)), rep("bias^2", nrow(r))),
                   value = c(r$var.mle, r$bias2.mle)),
        data.frame(scenario = s, player = r$player, estimator = "James-Stein",
                   component = c(rep("variance", nrow(r)), rep("bias^2", nrow(r))),
                   value = c(r$var.js, r$bias2.js)))
}))
long$player <- factor(long$player, levels = res$sim[[1]]$player)
p <- ggplot(long, aes(x = estimator, y = value, fill = component)) +
  geom_col() + facet_grid(scenario ~ player) +
  scale_fill_manual(values = c(variance = "grey60", "bias^2" = "firebrick")) +
  coord_cartesian(ylim = c(0, 0.05)) +
  labs(x = NULL, y = "MSE (bars cut at 0.05)", fill = NULL) +
  theme_bw() + theme(axis.text.x = element_text(angle = 90, size = 6),
                     strip.text = element_text(size = 6))
save_figure("zenica_js_simulation", p, width = 10, height = 5)
