# US presidential election 2016: multilevel logistic models and MRP

Scripts: `01-modelli.R` (models, post-stratification, accuracy),
`02-grafici.R` (figures), `03-diagnostica.R` (DHARMa residuals).

**Models** (random-intercept logistic models, `glmer`):

- **M0**: states only, `clinton ~ 1 + (1 | state)`: each state is shrunk
  towards the centre of the states, with a weight that depends on its sample
  size.
- **M1**: + sex, age, race, education.
- **M2**: + the logit of the Obama 2012 share, a state-level predictor: the
  states are shrunk towards a regression line on the 2012 vote, not towards
  a common mean. The SD of the state effects falls from 0.54 (M1) to 0.21.

**MRP.** M1 and M2 predict the probability of a Clinton vote in each of the
6,273 cells of the post-stratification table; the state estimate is the
average of the cell predictions weighted by the number of eligible adults.

**Results** (state estimates vs certified results):

| Estimator | RMSE (points) | Mean error, small states won by Trump | States called |
|---|---|---|---|
| Raw state share | 10.5 | +0.3 | 41/51 |
| M0 | 8.9 | +13.8 | 40/51 |
| MRP, M1 | 7.3 | +8.4 | 37/51 |
| MRP, M2 | 5.6 | −2.5 | 40/51 |

Shrinking towards the national mean of a pro-Clinton sample moves small
Republican states towards Clinton (Wyoming, the Dakotas, West Virginia): the
survey bias is exported to the states with the least data of their own. MRP
limits the damage with a better target and a census correction of the sample
composition. Laplace and adaptive Gauss-Hermite quadrature (10 nodes) give
practically the same estimates.

**Diagnostics** (randomized quantile residuals, unconditional simulation):
aggregated by state, the dispersion ratio is 0.79 (p = 0.61); the uniformity
test is significant in 4 of the 51 states (2.6 expected by chance, none after
correction for multiple testing); Levene's test across states p = 0.24.

Outputs: `output/tables/election2016_*.csv`, `output/figures/election2016_*.pdf`.
