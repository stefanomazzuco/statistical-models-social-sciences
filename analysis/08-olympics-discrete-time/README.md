# Winter Olympics 2: discrete-time regression

Scripts: `01-modelli.R` (models and tables), `02-grafici.R` (predicted hazards).

**Model.** The likelihood of a discrete-time duration model is the
likelihood of a binary regression for the person-period indicator `gold`
(Allison, 1982). With the logit link we get a *proportional odds* model,

logit h(k; x) = α(k) + x′β,

where α(k) is the baseline hazard, here a step function of the appearance
(`app` = 1, 2, 3, 4+). The covariates are sex, age (with a quadratic term),
competing at home (`AtHome`) and the sport, which captures the number of
competitors and whether the event is individual or a team event.
`exp(β)` are odds ratios of winning at a given appearance, given that the
athlete has not won before.

**What the script does.**

1. Fits the logistic model on the person-period data (`glm(..., binomial)`).
2. Tests the duration dependence with a likelihood ratio test (model with and
   without `app`).
3. Refits the model with the complementary log-log link, which gives the
   grouped-time version of the proportional hazards model: `exp(β)` are then
   hazard ratios of the underlying continuous-time model. Since the event is
   rare (h ≈ 3%), odds ratios and hazard ratios are almost identical.
4. Tests whether the home advantage differs between men and women
   (`AtHome:female`).

**Results.** The odds of winning increase at the second appearance (OR ≈ 1.25)
and then decline slowly. Competing at home increases the odds of winning by
about 75%. The interaction with sex is significant (p < 0.001), and the home
advantage turns out to concern men only: competing at home multiplies the odds
of winning by about 2.3 for men, while for women the odds ratio is about 0.9.

Outputs: `output/tables/olympics_dt_*.csv`,
`output/figures/olympics_dt_predicted_hazard.pdf`.
