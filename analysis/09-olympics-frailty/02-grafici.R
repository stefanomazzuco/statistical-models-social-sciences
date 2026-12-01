## ===========================================================================
## analysis/09-olympics-frailty/02-grafici.R
## Nation frailties and duration dependence with/without frailty.
## Figures in output/figures (prefix olympics_frailty_).
## Requires 01-modelli.R to have been run.
## ===========================================================================

library(ggplot2)
library(lme4)
source("R/plot_helpers.R")

mod <- readRDS("output/olympics_frailty_models.rds")

## --- Caterpillar plot of the nation frailties (nations with >= 1 gold) ---------------
nat <- subset(mod$nations, golds > 0)
nat$NOC <- factor(nat$NOC, levels = rev(nat$NOC))
p <- ggplot(nat, aes(x = frailty, y = NOC)) +
  geom_vline(xintercept = 0, linetype = 3) +
  geom_errorbarh(aes(xmin = frailty - 1.96 * se, xmax = frailty + 1.96 * se),
                 height = 0, colour = "grey50") +
  geom_point() +
  labs(x = "Predicted nation frailty (logit scale), 95% interval", y = NULL,
       title = "Nations with at least one gold medal") +
  theme_bw() + theme(axis.text.y = element_text(size = 6))
save_figure("olympics_frailty_nations", p, height = 7)

## --- Duration dependence: odds ratios of appearances 2, 3, 4+ vs 1 ----------------------
b0 <- coef(mod$fit0)[2:4]
b1 <- fixef(mod$fit.noc)[2:4]
dd <- data.frame(app = rep(c("1", "2", "3", "4+"), 2),
                 OR = exp(c(0, b0, 0, b1)),
                 model = rep(c("No frailty", "Nation frailty"), each = 4))
p <- ggplot(dd, aes(x = app, y = OR, colour = model, group = model)) +
  geom_point() + geom_line() + geom_hline(yintercept = 1, linetype = 3) +
  labs(x = "Olympic appearance in the event", y = "Odds ratio vs first appearance",
       colour = NULL) +
  theme_bw()
save_figure("olympics_frailty_duration_dependence", p)
