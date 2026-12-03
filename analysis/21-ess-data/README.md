# ESS Round 11: data

**Question.** Why are the more educated more favourable to immigrants, and
does the regional context (the share of immigrants) matter? Lab 4
(`manuscript/Lab4-ESS-immigration-knitr.pdf`) uses these data to introduce
linear hierarchical models.

**The ESS data are not in the repository.** Download *ESS11 - integrated
file, edition 4.2* from the ESS Data Portal
(<https://ess.sikt.no/en/datafile/242aaa39-3bbb-40f5-98bf-bfb1ce53d8ef>,
free registration) as explained in `00-prepare-ess-subset.R` and in
[`data/external/README.md`](../../data/external/README.md), and save it as
`data/external/ESS11e04_2-subset.csv`. The codebook is in the repository:
[`ess11_codebook.md`](../../data/codebooks/ess11_codebook.md) (variables used,
derived variables, Eurostat data) and the full
[`ESS11e04_2-subset_codebook.html`](../../data/codebooks/ESS11e04_2-subset_codebook.html).

**Scripts.**

- `00-prepare-ess-subset.R`: list of the 35 variables of the subset; keeps
  them if you downloaded the whole ESS file. Not needed if you downloaded the
  subset.
- `01-import.R`: builds the analysis file with `build_ess_attitudes()`:
  native-born respondents aged 18+, attitude score (mean of three 0-10
  items), years of education, controls, region and the share of foreign
  citizens in the regional labour force (Eurostat LFS 2023,
  `data/raw/eurostat_foreigners.csv`). Saves
  `data/processed/ess_attitudes_clean.rds`, which is **not** committed
  because it contains ESS microdata, and `output/tables/ess_regions.csv`
  (region, respondents, share, how it was matched).
- `02-descrittive.R`: Cronbach's alpha, education gradient, respondents per
  region (`output/figures/ess_descriptive.pdf`).

**Key numbers.** 36,957 respondents in 291 regions of 26 countries (the
United Kingdom, Israel, Montenegro and Ukraine have no Eurostat data).
Cronbach's alpha of the three items 0.88. The median region has 87
respondents, 13 regions have fewer than 20 and Melilla only one. The share
of foreign citizens ranges from almost 0 (Bulgaria) to 40%
(Brussels).
