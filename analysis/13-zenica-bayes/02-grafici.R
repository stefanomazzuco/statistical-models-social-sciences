## ===========================================================================
## analysis/13-zenica-bayes/02-grafici.R
## Priors, prior-likelihood-posterior for two players, and comparison of
## MLE, James-Stein and Bayes. Figures in output/figures (prefix zenica_bayes_).
## Requires 01-modelli.R to have been run.
## ===========================================================================

library(ggplot2)
source("R/plot_helpers.R")

res <- readRDS("output/zenica_bayes.rds")
Z <- res$Z; kappa <- res$kappa; mu_level <- res$mu_level

## --- The elicited priors -------------------------------------------------------------
th <- seq(0.3, 1, length.out = 400)
pri <- do.call(rbind, lapply(names(mu_level), function(l)
  data.frame(rating = l, theta = th,
             density = dbeta(th, kappa * mu_level[l], kappa * (1 - mu_level[l])))))
pri$rating <- factor(pri$rating, levels = names(mu_level))
p <- ggplot(pri, aes(theta, density, colour = rating)) + geom_line(linewidth = 1) +
  scale_colour_manual(values = c("#b2182b", "#ef8a62", "#67a9cf", "#2166ac")) +
  labs(x = expression(theta), y = "Prior density", colour = "Training rating") +
  theme_bw()
save_figure("zenica_bayes_priors", p)

## --- Prior, likelihood and posterior: Tonali and Retegui ---------------------------
th <- seq(0.001, 0.999, length.out = 600)
three <- do.call(rbind, lapply(c("Tonali", "Retegui"), function(nm) {
  i <- which(Z$player == nm)
  rbind(data.frame(player = sprintf("%s: %d/%d, training \"%s\"", nm, Z$scored[i],
                                    Z$taken[i], Z$training[i]), theta = th,
                   curve = "prior", density = dbeta(th, kappa * Z$mu[i], kappa * (1 - Z$mu[i]))),
        data.frame(player = sprintf("%s: %d/%d, training \"%s\"", nm, Z$scored[i],
                                    Z$taken[i], Z$training[i]), theta = th,
                   curve = "likelihood (scaled)",
                   density = dbeta(th, Z$scored[i] + 1, Z$missed[i] + 1)),
        data.frame(player = sprintf("%s: %d/%d, training \"%s\"", nm, Z$scored[i],
                                    Z$taken[i], Z$training[i]), theta = th,
                   curve = "posterior", density = dbeta(th, Z$a[i], Z$b[i])))
}))
p <- ggplot(three, aes(theta, density, colour = curve, linetype = curve)) +
  geom_line(linewidth = 0.9) + facet_wrap(~ player, scales = "free_y") +
  scale_colour_manual(values = c(prior = "#d9822b", "likelihood (scaled)" = "grey40",
                                 posterior = "#1f4e9c")) +
  scale_linetype_manual(values = c(prior = 1, "likelihood (scaled)" = 2, posterior = 1)) +
  labs(x = expression(theta), y = "Density", colour = NULL, linetype = NULL) +
  theme_bw() + theme(legend.position = "bottom")
save_figure("zenica_bayes_two_players", p, width = 8, height = 4)

## --- MLE, James-Stein and Bayes for all the players -----------------------------
Z$lab <- sprintf("%s (%d/%d, %s)", Z$player, Z$scored, Z$taken, Z$training)
Z$lab <- factor(Z$lab, levels = Z$lab[order(Z$status != "on the pitch", -Z$post)][16:1])
p <- ggplot(Z, aes(y = lab)) +
  geom_segment(aes(x = lo, xend = hi, yend = lab), linewidth = 3,
               colour = adjustcolor("#1f4e9c", 0.3)) +
  geom_point(aes(x = mu), shape = 124, size = 4, colour = "#d9822b") +
  geom_point(data = subset(Z, has_data), aes(x = mle), shape = 21, colour = "grey40") +
  geom_point(aes(x = js), shape = 4, colour = "grey40") +
  geom_point(aes(x = post), colour = "#1f4e9c", size = 2) +
  labs(x = paste0("Probability of scoring a penalty: open = MLE, x = James-Stein, ",
                  "| = prior mean, dot = posterior mean, bar = 90% interval"),
       y = NULL) +
  coord_cartesian(xlim = c(0, 1)) + theme_bw() +
  theme(axis.title.x = element_text(size = 8))
save_figure("zenica_bayes_comparison", p, height = 5)
