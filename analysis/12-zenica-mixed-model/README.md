# Zenica penalties 2: the hierarchical (mixed) model

Scripts: `01-modelli.R` (estimates), `02-grafici.R` (figures).

**One shrinkage factor per player.** In a hierarchical model the players'
probabilities are drawn from a common distribution, θ_j ~ N(p̄, τ²), and the
best prediction of θ_j is

c_j p_j + (1 − c_j) p̄,  c_j = τ² / (τ² + σ_j²),  σ_j² = p̄(1 − p̄)/n_j.

Unlike James-Stein, c_j depends on the number of kicks n_j: players with few
kicks borrow more. With the method-of-moments estimate τ² = 0.081, Retegui
(28 kicks) keeps 93% of his own information and Tonali (1 kick) 34%
(James-Stein: 48% for everybody).

Caveat: τ² is inflated by the 0/1 and 0/2 records, for which the normal
approximation is poor.

**Logistic mixed model.** Without the normal approximation:

y_j ~ Binomial(n_j, θ_j), logit θ_j = β_0 + u_j, u_j ~ N(0, s²),

fitted with `glmer(cbind(scored, missed) ~ 1 + (1 | player), family = binomial)`.
The maximum likelihood estimate of s is **0** (a "singular" fit): with so few
kicks the data cannot detect any difference between the players, and the model
shrinks everybody to the team average, 0.80. The deviance profile shows that
the likelihood is very flat: standard deviations up to about 0.95 on the
logit scale cannot be rejected (with s = 0.95, players would range from about
38% to 96%). The zero estimate means "no evidence of differences", not "no
differences". This is a typical problem of variance components estimated
from few, small groups, and a reason to bring in external information
through a prior (`13-zenica-bayes`).

Outputs: `output/tables/zenica_mm_*.csv`, `output/figures/zenica_mm_*.pdf`.
