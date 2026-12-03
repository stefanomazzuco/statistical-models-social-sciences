## ===========================================================================
## analysis/26-contracept-multistate/03-diagnostica.R
## MCMC diagnostics of the Stan fits, posterior of the frailty correlations,
## comparison with the model without frailty. Needs output/contracept_ms0.rds,
## output/contracept_ms1.rds (02-stan.R) and output/contracept_cr0.rds
## (01-modelli.R). Figures and tables with prefix contracept_.
## ===========================================================================

source("R/model_helpers.R")
library(rstan)
ms0 <- readRDS("output/contracept_ms0.rds")
ms1 <- readRDS("output/contracept_ms1.rds")
cr0 <- readRDS("output/contracept_cr0.rds")

## --- HMC diagnostics: divergences, tree depth, E-BFMI ---------------------------
for (m in list(ms0 = ms0, ms1 = ms1)) {
  print(c(divergent = get_num_divergent(m), max.treedepth = get_num_max_treedepth(m)))
  print(get_bfmi(m))                       # problematic if < 0.3
}
## slowest parameters (largest Rhat, smallest effective sample size)
s1 <- summary(ms1)$summary
head(s1[order(-s1[, "Rhat"]), c("mean", "n_eff", "Rhat")], 6)

pdf("output/figures/contracept_traceplots.pdf", width = 9, height = 5)
print(traceplot(ms1, pars = c("tau", "Omega[2,1]", "Omega[3,1]", "Omega[3,2]"),
                ncol = 3))
dev.off()

## --- posterior of the correlations between frailties, ms0 vs ms1 ----------------
p0 <- extract(ms0); p1 <- extract(ms1)
cors <- list("disc, switch" = c(1, 2), "disc, start" = c(1, 3),
             "switch, start" = c(2, 3))
pdf("output/figures/contracept_correlations.pdf", width = 9, height = 3.5)
par(mfrow = c(1, 3), mar = c(4, 4, 2, 1))
for (k in names(cors)) {
  i <- cors[[k]]
  d0 <- density(p0$Omega[, i[1], i[2]]); d1 <- density(p1$Omega[, i[1], i[2]])
  plot(d0, xlim = c(-1, 1), ylim = c(0, max(d0$y, d1$y)), main = k,
       xlab = "Correlation between frailties", lty = 2)
  lines(d1)
  abline(v = 0, col = "grey")
}
legend("topleft", c("ms0: duration only", "ms1: + covariates"), lty = c(2, 1),
       bty = "n", cex = 0.9)
dev.off()

post <- function(x) c(mean = mean(x), quantile(x, c(.025, .975)), Pr_neg = mean(x < 0))
tab <- rbind(do.call(rbind, lapply(cors, function(i) post(p0$Omega[, i[1], i[2]]))),
             do.call(rbind, lapply(cors, function(i) post(p1$Omega[, i[1], i[2]]))))
tab <- data.frame(model = rep(c("ms0", "ms1"), each = 3), correlation = rownames(tab),
                  round(tab, 3), row.names = NULL)
tab
save_table(tab, "contracept_frailty_correlations")

## --- fixed effects: without frailty (cr0) vs posterior means of ms1 ------------
b0 <- coef(cr0)
cmp <- data.frame(term = colnames(model.matrix(cr0))[seq_len(length(b0) / 2)])
cmp$disc_cr0    <- b0[grep("^disc~", names(b0))]
cmp$disc_ms1    <- colMeans(p1$b_disc)
cmp$switch_cr0  <- b0[grep("^switch~", names(b0))]
cmp$switch_ms1  <- colMeans(p1$b_switch)
print(cmp, digits = 3)
save_table(cmp, "contracept_cr0_vs_ms1")
