## ===========================================================================
## analysis/03-idea-leaving-home/02-grafici.R
## Leaving the parental home: figures (Lab 3).
## Figures are saved in output/figures (prefix idea_home_).
## Requires 01-modelli.R to have been run.
## ===========================================================================

source("R/model_helpers.R")
source("R/plot_helpers.R")

mod <- readRDS("output/idea_home_models.rds")
dest.lab <- mod$dest.lab

## --- Stacked CIFs ----------------------------------------------------------------
pdf("output/figures/idea_home_stacked_cif.pdf", width = 7, height = 4.5)
plot_stacked_cif(mod$aj, dest.lab, times = seq(14, 28, by = 0.25),
                 cols = c("grey70", "orange", "darkgreen", "steelblue", "firebrick"))
dev.off()

## --- CIFs by cohort ---------------------------------------------------------------
pdf("output/figures/idea_home_cif_by_cohort.pdf", width = 9, height = 6)
par(mfrow = c(2, 3))
plot_cif_groups(mod$ci, c("1966-70", "1976-80"), dest.lab, xlim = c(14, 28),
                cols = c("black", "red"))
dev.off()

## --- Predicted CIFs from the Fine and Gray models -----------------------------------
nd <- data.frame(female = 1, cohort = c("1966-70", "1976-80"), area = "North",
                 medu = "low", nsib = 1)
pdf("output/figures/idea_home_fg_predicted.pdf", width = 9, height = 4.2)
par(mfrow = c(1, 2))
for (m in c("fg.coh", "fg.mar")) {
  plot(survfit(mod[[m]], newdata = nd), fun = "event", col = c("black", "red"),
       xlim = c(14, 28), ylim = c(0, 0.6), xlab = "Age", ylab = "CIF",
       main = c(fg.coh = "Cohabitation", fg.mar = "Marriage")[m])
  legend("topleft", c("1966-70", "1976-80"), col = c("black", "red"), lty = 1,
         bty = "n")
}
dev.off()

## --- Non-proportional cohort effect in the Fine and Gray model for marriage ------------
pdf("output/figures/idea_home_zph_marriage_cohort.pdf", width = 7, height = 4.5)
plot(cox.zph(mod$fg.mar)[2], resid = FALSE, xlab = "Age")
abline(h = coef(mod$fg.mar)["cohort1976-80"], lty = 2, col = "red")
abline(h = 0, lty = 3)
dev.off()
