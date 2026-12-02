# Veneto municipalities: Poisson and negative binomial GLMMs

Scripts: `01-modelli.R` (models), `02-grafici.R` (figures),
`03-diagnostica.R` (DHARMa residuals).

**Model.** Deaths by municipality i and age class x:

Y_ix | b_i ~ Poisson(μ_ix),  log μ_ix = log P_ix + α_x + b_i,

with the population as offset, a common age profile α_x and exp(b_i) the
relative risk of the municipality (as the SMR of indirect standardisation).
Complete pooling (b_i = 0), no pooling (fixed effects, the raw SMR) and
partial pooling (b_i ~ N(0, σ²), `glmer`) are compared, and a negative
binomial GLMM (`glmer.nb`) allows for overdispersion.

**Results.** σ_b = 0.117: net of age, 95% of the municipalities have a
relative risk between 0.80 and 1.26. Shrinkage depends on the number of
deaths: a municipality with 10 deaths keeps about 12% of its own
log-residual, one with 100 deaths 58%. The raw SMRs range from 0.23 to 2.38,
the GLMM estimates from 0.83 to 1.68. The negative binomial model has a
slightly lower AIC (θ = 162) and almost the same σ_b.

A simpler model on municipal totals with the share of elderly people, as in
the slides, is also fitted with the share aged 65+ (`share65`) and 70+
(`share70`, the definition used in the slides).

**Diagnostics** (conditional simulation): dispersion ratio 1.13 (p = 0.18)
for the Poisson and 0.90 (p = 0.61) for the negative binomial GLMM; slightly
fewer zeros than expected (ratio 0.96); no difference in the residual
variance across the CV classes (Levene p = 0.56 and 0.82).

The GLMM random effects are exchangeable: every municipality borrows from all
the others in the same way, whatever its location. Borrowing from the
neighbours is the subject of `18-veneto-bym`.

Outputs: `output/tables/veneto_glmm_*.csv`, `veneto_dharma_tests.csv`,
`output/figures/veneto_glmm_*.pdf`, `veneto_dharma_*.pdf`.
