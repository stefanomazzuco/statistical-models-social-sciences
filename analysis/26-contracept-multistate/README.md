# Contraceptive use dynamics: multilevel multistate competing risks model

Code of Lab 5 (`manuscript/Lab5-contraception-multistate-knitr.pdf`, where
the model is explained), following Steele, Goldstein and Browne (2004).
Needs `data/processed/contracept_clean.rds` (run
`analysis/25-contracept-data/01-import.R` first, after saving the DHS
sub-sample in `data/external/`) and the package `rstan`.

**Scripts.**

- `01-modelli.R`: competing risks without frailty for the episodes of use:
  multinomial logit on the monthly counts (`mclogit::mblogit`), and the
  individualised binary logits that approximate it (IIA). Table
  `output/tables/contracept_mlogit_vs_individualised.csv`.
- `mscr.stan`: the Stan program. Use episodes: multinomial logit
  (discontinuation, switch vs no event); non-use episodes: logit for the
  start of use; three correlated woman-level frailties, non-centred
  parameterisation, half-normal(0, 2) priors on their SDs and LKJ(2) on
  their correlations; exposure handled as `atrisk` months with constant
  monthly hazards.
- `02-stan.R`: fits `ms0` (duration terms only) and `ms1` (+ covariates),
  4 chains x 3000 iterations (1000 warm-up), about 15-20 minutes per model
  on 4 cores. Fits in `output/contracept_ms0.rds`, `contracept_ms1.rds` (not
  in git; if they exist they are read instead of refitted), summaries in
  `output/tables/contracept_ms0.csv`, `contracept_ms1.csv`.
- `03-diagnostica.R`: divergences, tree depth, E-BFMI, slowest parameters,
  trace plots (`output/figures/contracept_traceplots.pdf`), posterior of the
  frailty correlations (`contracept_correlations.pdf`,
  `output/tables/contracept_frailty_correlations.csv`), fixed effects with
  and without frailty (`contracept_cr0_vs_ms1.csv`).

**Results.**

- *Without frailty* the multinomial logit and the individualised regressions
  give practically the same coefficients.
- *ms0*: correlation between the frailties of discontinuation and start of
  use -0.81 (95% interval -0.95 to -0.66): women who stop quickly resume
  slowly (Steele et al. find -0.71).
- *ms1*: with the post-birth indicator and the covariates the correlation
  vanishes (-0.03, interval -0.23 to 0.24; Steele et al. report 0.28): it was
  due to post-partum behaviour, an omitted covariate common to the two
  transitions. Frailty SDs: 0.53 (discontinuation), 0.75 (switch), 1.12
  (start). A non-use episode after a birth multiplies the odds of starting
  use by 15.
- The decline of the switching hazard with duration is weaker with frailty
  (36+ months: -0.71 against -0.97 without frailty): part of it is selection.
- *Diagnostics*: no divergences, E-BFMI 0.54-0.65; the regression
  coefficients mix well, but the discontinuation frailty and its
  correlations mix slowly (worst: correlation discontinuation-start,
  R-hat 1.044, effective sample size 93). Longer chains are advisable for
  publication.
