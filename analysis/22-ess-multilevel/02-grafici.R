## ===========================================================================
## analysis/22-ess-multilevel/02-grafici.R
## Figures in output/figures (prefix ess_). Needs output/ess_models.rds
## (created by 01-modelli.R).
## ===========================================================================

library(lme4)
d <- readRDS("data/processed/ess_attitudes_clean.rds")$d
M <- readRDS("output/ess_models.rds")
rs <- M$reg.stats; sig2 <- M$sig2; tau2 <- M$tau2

## --- shrinkage of the regional means -------------------------------------------
pdf("output/figures/ess_shrinkage.pdf", width = 10, height = 4)
par(mfrow = c(1, 3), mar = c(4, 4, 2, 1))
yl <- range(rs$ybar); small <- rs$n < 30
plot(rs$n, rs$ybar, log = "x", ylim = yl, pch = 20, main = "No pooling",
     xlab = "Respondents in region (log scale)", ylab = "Mean attitude")
abline(h = mean(d$att), lty = 2, col = "red")
plot(rs$n, rs$pp, log = "x", ylim = yl, pch = 20, main = "Partial pooling",
     xlab = "Respondents in region (log scale)", ylab = "Mean attitude")
segments(rs$n[small], rs$ybar[small], rs$n[small], rs$pp[small], col = "grey60")
points(rs$n[small], rs$ybar[small], pch = 1, col = "grey40")
abline(h = mean(d$att), lty = 2, col = "red")
plot(rs$n, rs$B, log = "x", pch = 20, ylim = c(0, 1), main = "Shrinkage",
     xlab = "Respondents in region (log scale)",
     ylab = expression("Shrinkage factor " * B[j]))
curve((sig2 / x) / (sig2 / x + tau2), add = TRUE, col = "blue")
dev.off()

## --- eight regions: complete, no and partial pooling --------------------------------
pdf("output/figures/ess_eight_regions.pdf", width = 10, height = 5.5)
display8 <- c("ES_ES23", "FI_FI200", "HU_HU233", "SI_SI038",
              "IT_ITC", "DE_DE1", "FR_FR10", "PL_PL91")
labs8 <- c("La Rioja (ES)", "Aland (FI)", "Tolna (HU)", "Primorsko-notranjska (SI)",
           "Nord-Ovest (IT)", "Baden-Wurttemberg (DE)", "Ile-de-France (FR)",
           "Warszawski stoleczny (PL)")
cp <- coef(M$pool); cu <- coef(M$unpool)
a.pp <- setNames(coef(M$partpool)$reg[, 1], rownames(coef(M$partpool)$reg))
b.pp <- fixef(M$partpool)["edu_c"]
par(mfrow = c(2, 4), mar = c(4, 4, 3, 1))
for (k in seq_along(display8)) {
  j <- display8[k]; dj <- d[d$reg == j, ]
  plot(jitter(dj$eduyrs), dj$att, pch = 20, col = "grey50", xlim = c(5, 25),
       ylim = c(0, 10), xlab = "Years of education", ylab = "Attitude",
       main = paste0(labs8[k], "\nn = ", nrow(dj)), cex.main = 0.95)
  curve(cp[1] + cp[2] * (x - 13), lty = 2, col = "red", add = TRUE, lwd = 1.5)
  curve(cu[paste0("factor(reg)", j)] + cu["edu_c"] * (x - 13),
        lty = 2, col = "blue", add = TRUE, lwd = 1.5)
  curve(a.pp[j] + b.pp * (x - 13), add = TRUE, lwd = 1.5)
}
dev.off()

## --- regional slopes of education -------------------------------------------------
pdf("output/figures/ess_slopes.pdf", width = 9, height = 3.6)
ns <- M$np.slopes
par(mfrow = c(1, 2), mar = c(4, 4, 2, 1))
yl <- range(ns$b)
for (k in 1:2) {
  plot(ns$n, if (k == 1) ns$b else ns$pp, log = "x", pch = 20, ylim = yl,
       main = c("No pooling", "Partial pooling")[k],
       xlab = "Respondents in region (log scale)", ylab = "Slope of education")
  abline(h = fixef(M$partpool.s)[2], lty = 2, col = "red")
}
dev.off()

## --- the group-level predictor changes the target of shrinkage ------------------------
pdf("output/figures/ess_shrinkage_target.pdf", width = 10, height = 4.5)
unpoolA <- lm(att ~ factor(reg) + edu_c + age10 + female + urban - 1, data = d)
a.np <- coef(unpoolA)[paste0("factor(reg)", rs$reg)]
z    <- 10 * rs$for_share
a.A  <- coef(M$mA)$reg[rs$reg, "(Intercept)"]
a.B  <- coef(M$mB)$reg[rs$reg, "(Intercept)"] + fixef(M$mB)["for10"] * z
small <- rs$n < 30
par(mfrow = c(1, 2), mar = c(4, 4, 2, 1))
for (k in 1:2) {
  a <- if (k == 1) a.A else a.B
  plot(100 * rs$for_share, a.np, type = "n",
       xlab = "Foreign citizens in regional labour force (%)",
       ylab = "Region intercept",
       main = c("Without group-level predictor", "With share of foreign citizens")[k])
  points(100 * rs$for_share[small], a.np[small], pch = 1, col = "grey40")
  segments(100 * rs$for_share[small], a.np[small],
           100 * rs$for_share[small], a[small], col = "grey60")
  points(100 * rs$for_share, a, pch = 20, col = ifelse(small, "black", "grey70"))
  if (k == 1) abline(h = fixef(M$mA)[1], col = "red", lwd = 2)
  else abline(a = fixef(M$mB)[1], b = fixef(M$mB)["for10"] / 10, col = "red", lwd = 2)
}
dev.off()
