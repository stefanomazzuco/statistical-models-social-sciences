## ===========================================================================
## analysis/15-us-election-mrp/02-grafici.R
## Shrinkage of the state estimates and comparison with the certified results.
## Figures in output/figures (prefix election2016_).
## Requires 01-modelli.R to have been run.
## ===========================================================================

library(ggplot2)
library(lme4)
source("R/plot_helpers.R")

mod <- readRDS("output/election2016_models.rds")
st <- mod$st; est_cols <- mod$est_cols

## --- Small red states are shrunk towards Clinton (M0) ------------------------------
p <- ggplot(st, aes(y = reorder(state, n))) +
  geom_vline(xintercept = 0.5, colour = "grey60") +
  geom_vline(xintercept = plogis(fixef(mod$m0)[1]), linetype = 2, colour = "grey40") +
  geom_segment(aes(x = raw, xend = m0, yend = reorder(state, n),
                   colour = ifelse(red, "Trump won", "Clinton won")),
               arrow = arrow(length = unit(.1, "cm"))) +
  geom_point(aes(x = clinton16), shape = 4, size = 1.6) +
  geom_text(aes(x = 0.02, label = n), size = 2, hjust = 0) +
  scale_colour_manual(values = c("Trump won" = "firebrick", "Clinton won" = "steelblue")) +
  coord_cartesian(xlim = c(0, 1)) +
  labs(x = "Clinton two-party share (arrow: raw -> M0; x: certified result; left: n)",
       y = NULL, colour = NULL) +
  theme_bw() + theme(axis.text.y = element_text(size = 5), legend.position = "bottom")
save_figure("election2016_m0_shrinkage", p, width = 6, height = 7)

## --- Estimates against the certified results ---------------------------------------
long <- do.call(rbind, lapply(names(est_cols), function(k)
  data.frame(state = st$state, n = st$n, actual = st$clinton16,
             est = st[[k]], model = est_cols[k])))
long$model <- factor(long$model, levels = est_cols)
p <- ggplot(long, aes(actual, est)) +
  geom_abline(colour = "grey50") +
  geom_hline(yintercept = 0.5, colour = "grey85") +
  geom_vline(xintercept = 0.5, colour = "grey85") +
  geom_text(aes(label = state, size = n), alpha = .8) +
  scale_size(range = c(1.6, 3.4), guide = "none") +
  facet_wrap(~ model, nrow = 1, labeller = label_wrap_gen(22)) +
  coord_equal(xlim = c(0.2, 1), ylim = c(0, 1)) +
  labs(x = "Certified Clinton two-party share", y = "Estimate") +
  theme_bw()
save_figure("election2016_estimates_vs_results", p, width = 10, height = 3.6)
