## ===========================================================================
## analysis/07-olympics-km/02-grafici.R
## Time to the first gold medal: survival functions and discrete-time hazards
## by sex. Figures in output/figures (prefix olympics_km_).
## Requires 01-descrittive.R to have been run.
## ===========================================================================

library(survival)
library(ggplot2)
source("R/plot_helpers.R")

mod <- readRDS("output/olympics_km_models.rds")

## --- Kaplan-Meier by sex -----------------------------------------------------------
pdf("output/figures/olympics_km_survival_by_sex.pdf", width = 7, height = 4.5)
plot(mod$km, col = c("red", "blue"), lwd = 2, xlab = "Olympic appearance in the event",
     ylab = "Pr(no gold medal yet)", ylim = c(0.8, 1), xaxt = "n")
axis(1, at = 0:6)
lines(mod$km.naive, col = c("red", "blue"), lty = 2)
legend("bottomleft", c("Female", "Male", "ignoring left truncation"),
       col = c("red", "blue", "grey40"), lty = c(1, 1, 2), lwd = c(2, 2, 1), bty = "n")
dev.off()

## --- Discrete-time hazard by sex ------------------------------------------------------
p <- ggplot(subset(mod$haz, period <= 5),
            aes(x = period, y = hazard, colour = Sex)) +
  geom_point(aes(size = at.risk)) + geom_line() +
  scale_colour_manual(values = c(F = "red", M = "blue"),
                      labels = c("Female", "Male")) +
  scale_size_area(name = "records") +
  labs(x = "Olympic appearance in the event", y = "h(k) = Pr(gold | no gold before)") +
  theme_bw()
save_figure("olympics_km_hazard_by_sex", p)
