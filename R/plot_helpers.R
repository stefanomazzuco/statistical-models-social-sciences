## ===========================================================================
## R/plot_helpers.R
## Shared plotting functions.
## ===========================================================================

library(ggplot2)

## save the current base-graphics plot / a ggplot in output/figures
save_figure <- function(name, plot = NULL, width = 7, height = 4.5,
                        dir = "output/figures") {
  dir.create(dir, showWarnings = FALSE, recursive = TRUE)
  file <- file.path(dir, paste0(name, ".pdf"))
  if (inherits(plot, "ggplot")) {
    ggsave(file, plot, width = width, height = height)
  } else {
    grDevices::dev.copy(pdf, file, width = width, height = height)
    grDevices::dev.off()
  }
  invisible(file)
}

## martingale residuals against a continuous covariate, with smoother
plot_martingale <- function(data, x, resid = "resid_mart", title = x,
                            xlab = x, zero.point = FALSE) {
  d <- data.frame(x = data[[x]], r = data[[resid]])
  p <- ggplot(d, aes(x = x, y = r)) + geom_point(alpha = 0.3)
  if (zero.point) {    # smooth only x > 0 and show the mean residual at x = 0
    p <- p + geom_smooth(data = subset(d, x > 0)) +
      stat_summary(data = subset(d, x == 0), fun = mean, geom = "point",
                   colour = "red", size = 4)
  } else p <- p + geom_smooth()
  p + labs(title = title, x = xlab, y = "Martingale residuals") + theme_bw()
}

## stacked cumulative incidence functions from a multi-state survfit object
## (first state = "still at risk"); one band per destination
plot_stacked_cif <- function(aj, labels, times, cols = NULL,
                             xlab = "Age", ylab = "Probability") {
  P <- summary(aj, times = times)
  K <- length(labels)
  if (is.null(cols)) cols <- hcl.colors(K, "Dark 3")
  cum <- t(apply(P$pstate[, (K + 1):2, drop = FALSE], 1, cumsum))
  plot(NA, xlim = range(times), ylim = c(0, 1), xlab = xlab, ylab = ylab)
  for (j in K:1)
    polygon(c(P$time, rev(P$time)), c(cum[, j], rep(0, length(P$time))),
            col = cols[j], border = NA)
  legend("topleft", legend = labels, fill = rev(cols), bty = "n")
}

## CIFs by group from a cmprsk::cuminc object, one panel per destination
plot_cif_groups <- function(ci, groups, labels, xlim, ylim = c(0, 0.4),
                            cols = seq_along(groups), xlab = "Age") {
  for (k in seq_along(labels)) {
    plot(NA, xlim = xlim, ylim = ylim, xlab = xlab, ylab = "CIF",
         main = labels[k])
    for (g in seq_along(groups)) {
      cur <- ci[[paste(groups[g], k)]]
      lines(cur$time, cur$est, type = "s", col = cols[g])
    }
  }
  plot.new()
  legend("center", groups, col = cols, lty = 1, bty = "n")
}
