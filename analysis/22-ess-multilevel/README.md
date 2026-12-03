# ESS Round 11: linear hierarchical models

Code of Lab 4 (`manuscript/Lab4-ESS-immigration-knitr.pdf`, where the
models are explained). Needs `data/processed/ess_attitudes_clean.rds`
(run `analysis/21-ess-data/01-import.R` first, after downloading the ESS
data).

**Scripts.**

- `01-modelli.R`: all the models, in the order of the lab. Tables in
  `output/tables/ess_*.csv`, fitted models in `output/ess_models.rds`.
- `02-grafici.R`: figures `output/figures/ess_*.pdf` (shrinkage of the
  regional means, three fits in eight regions, regional slopes, shrinkage
  target with and without the group-level predictor).

**Steps and results.**

1. **Null model** (`lmer(att ~ 1 + (1 | reg))`): ICC = 0.21, a fifth of the
   variability lies between regions.
2. **Shrinkage of the regional means.** Empirical Bayes estimates (variance
   components by the method of moments) and the predicted intercepts of the
   null model coincide (correlation 1.000). A region keeps 57% of its
   distance from the overall mean with 5 respondents, 84% with 20, 98% with
   200; Melilla (one respondent, score 9.3) is estimated at 6.0.
3. **Education: complete, no and partial pooling.** The slope is 0.152
   ignoring regions, 0.118 within regions. LRT prefers no pooling to
   partial pooling, BIC the opposite (293 parameters against 4).
4. **Random slope of education.** SD of the slopes 0.055, average 0.121:
   95% of the regions between 0.01 and 0.23. Separate regressions give
   slopes from -0.53 to 0.39, partial pooling from 0.02 to 0.25.
5. **Group-level predictor** (share of foreign citizens, `for10`, with age,
   gender and urban/rural controls): +0.44 points per 10 pp, explaining 11%
   of the intercept variance; with country fixed effects 59% is explained
   and the effect falls to 0.21. Each region is shrunk towards its own
   predicted value instead of the European mean.
6. **Cross-level interaction** `edu_c:for10` = 0.020 (p = 0.001): the
   education gradient is steeper where foreigners are more numerous, as
   labour-market competition predicts, but the SD of the slopes barely
   changes (0.055 to 0.053).
