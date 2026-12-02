## ===========================================================================
## analysis/17-veneto-glmm/02-grafici.R
## Crude rates (a funnel) and shrinkage of the municipal relative risks.
## Figures in output/figures (prefix veneto_glmm_).
## Requires 01-modelli.R to have been run.
## ===========================================================================

library(ggplot2)
source("R/plot_helpers.R")

mun <- readRDS("data/processed/veneto_municipalities_clean.rds")
mod <- readRDS("output/veneto_glmm_models.rds")
rr <- mod$rr

## --- Crude rates: the smaller the municipality, the more extreme its rate -----------
p <- ggplot(mun, aes(PY, 1000 * rate, colour = cv_class)) +
  geom_point(alpha = .7) + scale_x_log10() +
  scale_colour_manual(values = c(Acceptable = "forestgreen", Marginal = "goldenrod2",
                                 Unacceptable = "firebrick"), name = "CV class") +
  labs(x = "Population (log scale)", y = "Crude death rate (per 1,000)") + theme_bw()
save_figure("veneto_glmm_funnel", p)

## --- No pooling (raw SMR) vs partial pooling ----------------------------------------
cols <- c(Acceptable = "forestgreen", Marginal = "goldenrod2", Unacceptable = "firebrick")
cl <- cols[as.character(rr$cv_class)]
pdf("output/figures/veneto_glmm_shrinkage.pdf", width = 9.5, height = 4.3)
par(mfrow = c(1, 2), mar = c(4, 4, 1, 1), mgp = c(2.3, 0.7, 0), las = 1)
plot(rr$E, rr$np, log = "x", type = "n", ylim = range(rr$np, rr$pp),
     xlab = "Expected deaths (log scale)", ylab = "Relative risk")
abline(h = 1, lty = 2)
segments(rr$E, rr$np, rr$E, rr$pp, col = "grey85")
points(rr$E, rr$np, pch = 1, col = cl, cex = 0.7)        # no pooling
points(rr$E, rr$pp, pch = 19, col = cl, cex = 0.6)       # partial pooling
legend("topright", bty = "n", cex = 0.8, pch = 19, col = cols, legend = names(cols))
plot(rr$np, rr$pp, type = "n", xlab = "No pooling (raw SMR)",
     ylab = "Partial pooling", ylim = range(rr$pp, rr$nb))
abline(0, 1, col = "grey60"); abline(h = 1, lty = 2)
points(rr$np, rr$pp, pch = 1, col = cl, cex = 0.7)
points(rr$np, rr$nb, pch = 4, col = cl, cex = 0.5)
legend("topleft", bty = "n", cex = 0.8, pch = c(1, 4),
       legend = c("Poisson GLMM", "Negative binomial GLMM"))
dev.off()
