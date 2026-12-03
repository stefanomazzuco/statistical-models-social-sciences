## ===========================================================================
## analysis/24-vaers-km/02-grafici.R
## Figures output/figures/vaers_km.pdf and vaers_cloglog.pdf
## ===========================================================================

library(survival)
v <- readRDS("data/processed/vaers_clean.rds")
fit <- survfit(Surv(time, Event) ~ manu, data = v)
lab <- levels(v$manu)

pdf("output/figures/vaers_km.pdf", width = 7, height = 4.5)
par(mar = c(4, 4, 1, 1))
plot(fit, ylim = c(0.8, 1), col = 1:4, lwd = 2,
     xlab = "Days from vaccination", ylab = "Survival function")
legend("bottomleft", lab, col = 1:4, lty = 1, lwd = 2)
dev.off()

## log cumulative hazards against log time: parallel if hazards are proportional
pdf("output/figures/vaers_cloglog.pdf", width = 7, height = 4.5)
par(mar = c(4, 4, 1, 1))
plot(fit, fun = "cloglog", col = 1:4, lwd = 2,
     xlab = "Days from vaccination (log scale)", ylab = "log cumulative hazard")
legend("topleft", lab, col = 1:4, lty = 1, lwd = 2)
dev.off()
