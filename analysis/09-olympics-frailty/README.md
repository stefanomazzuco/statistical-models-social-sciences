# Winter Olympics 3: discrete-time frailty model

Scripts: `01-modelli.R` (models and tables), `02-grafici.R` (figures).

**Model.** A discrete-time frailty model is a logistic model with a random
intercept on the person-period data. Athletes of the same nation share
unobserved factors (training facilities, coaches, funding, sporting
tradition), so we introduce a **shared frailty at the nation level**:

logit h(k; x) = α(k) + x′β + u_NOC,   u_NOC ~ N(0, σ²),

estimated with `lme4::glmer()`. Here a high frailty means a high propensity
to win.

**What the script does.**

1. Fits the model with and without the nation frailty and tests σ² = 0 (the
   p-value of the likelihood ratio test is halved, because σ² = 0 is on the
   boundary of the parameter space).
2. Compares the duration dependence (coefficients of `app`) in the two models.
3. Ranks the nations by their predicted frailty (`ranef()`), with standard
   errors, and plots them.

**Results.** The frailty standard deviation is about 1.7 on the logit scale:
the odds of winning for an athlete of a nation at the third quartile of the
frailty distribution are about 10 times those of an athlete of a nation at
the first quartile. Once the frailty is included, the effect of experience is
larger and keeps increasing up to the third appearance. This is the selection
effect described by Vaupel, Manton and Stallard (1979): athletes from strong
nations win early and leave the risk set, so at later appearances the risk
set is increasingly made of athletes from weaker nations. Without frailty this
selection is confounded with the effect of experience. The home advantage is
robust (OR ≈ 1.75 without and 1.8 with the frailty).

**Athlete-level frailty.** A frailty for each athlete nested within the
nation, `(1 | NOC/ID)`, does not converge (the code is commented out): most
athletes have one or two short spells and the event is rare, so the data
cannot separate the athlete frailty from the baseline hazard.

Outputs: `output/tables/olympics_frailty_*.csv`,
`output/figures/olympics_frailty_nations.pdf`,
`output/figures/olympics_frailty_duration_dependence.pdf`.
