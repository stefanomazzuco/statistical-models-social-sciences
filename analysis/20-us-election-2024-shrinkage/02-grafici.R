## ===========================================================================
## analysis/20-us-election-2024-shrinkage/02-grafici.R
## MLE vs James-Stein state estimates, and all estimators vs the results.
## Figures in output/figures (prefix election2024_).
## Requires 01-modelli.R to have been run.
## ===========================================================================

library(ggplot2)
source("R/plot_helpers.R")

mod <- readRDS("output/election2024_models.rds")
st <- mod$st; est_cols <- mod$est_cols

## --- MLE -> James-Stein, states ordered by sample size ---------------------------
p <- ggplot(st, aes(y = reorder(state, n))) +
  geom_vline(xintercept = 0.5, colour = "grey60") +
  geom_vline(xintercept = mod$target, linetype = 2, colour = "grey40") +
  geom_segment(data = subset(st, n > 0),
               aes(x = raw, xend = js, yend = reorder(state, n),
                   colour = ifelse(red, "Trump won", "Harris won")),
               arrow = arrow(length = unit(.1, "cm"))) +
  geom_point(aes(x = harris24), shape = 4, size = 1.6) +
  geom_text(aes(x = 0.02, label = n), size = 2, hjust = 0) +
  scale_colour_manual(values = c("Trump won" = "firebrick", "Harris won" = "steelblue")) +
  coord_cartesian(xlim = c(0, 1)) +
  labs(x = sprintf("Harris two-party share (arrow: MLE -> James-Stein, c = %.2f; x: result; left: n)",
                   mod$c.js), y = NULL, colour = NULL) +
  theme_bw() + theme(axis.text.y = element_text(size = 5), legend.position = "bottom",
                     axis.title.x = element_text(size = 8))
save_figure("election2024_james_stein", p, width = 6, height = 7)

## --- Estimates against the results ------------------------------------------------
long <- do.call(rbind, lapply(names(est_cols), function(k)
  data.frame(state = st$state, n = st$n, actual = st$harris24,
             est = st[[k]], model = est_cols[k])))
long <- subset(long, !is.na(est))
long$model <- factor(long$model, levels = est_cols)
p <- ggplot(long, aes(actual, est)) +
  geom_abline(colour = "grey50") +
  geom_hline(yintercept = 0.5, colour = "grey85") +
  geom_vline(xintercept = 0.5, colour = "grey85") +
  geom_text(aes(label = state, size = n), alpha = .8) +
  scale_size(range = c(1.6, 3.4), guide = "none") +
  facet_wrap(~ model, nrow = 1, labeller = label_wrap_gen(22)) +
  coord_equal(xlim = c(0.2, 1), ylim = c(0, 1)) +
  labs(x = "Harris two-party share (result)", y = "Estimate") +
  theme_bw()
save_figure("election2024_estimates_vs_results", p, width = 10, height = 3.6)
