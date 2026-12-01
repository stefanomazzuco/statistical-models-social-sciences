## ===========================================================================
## analysis/08-olympics-discrete-time/02-grafici.R
## Predicted discrete-time hazards from the logistic model.
## Figures in output/figures (prefix olympics_dt_).
## Requires 01-modelli.R to have been run.
## ===========================================================================

library(ggplot2)
source("R/plot_helpers.R")

mod <- readRDS("output/olympics_dt_models.rds")

## predicted hazard by appearance, for men and women aged 25, at home or not,
## in alpine skiing (reference sport)
nd <- expand.grid(app = c("1", "2", "3", "4+"), female = 0:1, AtHome = 0:1,
                  age10 = 0, Sport = "Alpine Skiing")
nd$hazard <- predict(mod$dt.logit, newdata = nd, type = "response")
nd$sex  <- factor(nd$female, labels = c("Male", "Female"))
nd$home <- factor(nd$AtHome, labels = c("Away", "At home"))

p <- ggplot(nd, aes(x = app, y = hazard, colour = sex, linetype = home,
                    group = interaction(sex, home))) +
  geom_point() + geom_line() +
  scale_colour_manual(values = c(Male = "blue", Female = "red")) +
  labs(x = "Olympic appearance in the event", y = "Predicted Pr(gold | no gold before)",
       colour = NULL, linetype = NULL,
       title = "Alpine skiing, age 25 (logistic model)") +
  theme_bw()
save_figure("olympics_dt_predicted_hazard", p)
