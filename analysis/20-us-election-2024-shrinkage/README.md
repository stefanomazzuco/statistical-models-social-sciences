# US presidential election 2024: James-Stein and multilevel models

Scripts: `01-modelli.R` (estimates, accuracy), `02-grafici.R` (figures).

**Estimators of the Harris two-party share in each state:**

1. **MLE**: the state sample proportion; undefined for Wyoming (no
   respondents), very noisy for the small states.
2. **James-Stein** (`james_stein_prop()` in `R/clean_data.R`): shrinkage
   towards the national sample share (55.5%) with the same factor for every
   state, c = 0.66: each state keeps 66% of its distance from the national
   share, whatever its sample size.
3. **M0**, `glmer(harris ~ 1 + (1 | state))`: state-specific shrinkage that
   depends on n_j, but towards the same national mean.
4. **M1**, + the logit of the Biden 2020 share: each state is shrunk towards
   a regression line on the 2020 vote. With this predictor the estimated
   residual SD of the state effects is 0 (singular fit), so the estimates are
   the regression predictions: the 2020 vote explains all the between-state
   variability that this sample can detect.

**Results** (vs the 2024 results):

| Estimator | RMSE (points) | Mean error, small states won by Trump | States called |
|---|---|---|---|
| MLE (50 states) | 13.2 | +15.5 | 34/50 |
| James-Stein | 12.2 | +17.6 | 33/51 |
| M0 | 12.1 | +18.2 | 33/51 |
| M1 (Biden 2020) | 6.3 | +4.8 | 42/51 |

Shrinkage reduces the overall error, but the target matters: the survey
leans towards Harris (about 8 points on average across states), and
shrinking towards its national share moves the small Republican states
further towards Harris. A target based on the 2020 vote halves the error. As
in 2016, a remaining bias common to all states would require weighting or
post-stratification (a 2024 post-stratification table is not included).

Outputs: `output/tables/election2024_*.csv`, `output/figures/election2024_*.pdf`.
