# US presidential election 2024: codebook

Two files in `data/raw/`, used to estimate the Harris two-party vote share in
each state from a national survey: James-Stein estimator and multilevel
logistic models (`analysis/19-us-election-2024-data`,
`analysis/20-us-election-2024-shrinkage`).

## `anes2024_state.csv` – survey respondents

ANES 2024 Time Series Study, **preliminary release of the pre-election data**
(19 February 2025): **2,490 respondents** of the fresh face-to-face and web
samples who had already voted (early vote) or intended to vote for Kamala
Harris or Donald Trump, in 50 states (no respondent in Wyoming; 2 in Vermont,
3 in Alaska; median 47). Derived from `anes_timeseries_2024_csv_20250219.csv`
(<https://electionstudies.org>, free registration; not in the repository) by
`analysis/19-us-election-2024-data/00-prepare-anes2024-results.R`.

| Variable | Description | Values | ANES variable |
|---|---|---|---|
| `id` | Respondent identifier | | V240001 |
| `state` | Sample location state (postal code) | 49 states + DC | V243001 |
| `harris` | Two-party vote: early vote if already voted, otherwise intention | 1 Harris, 0 Trump | V241039, V241043 |
| `early` | Had already voted (early vote) | 1 yes, 0 no | V241039 |
| `female` | Sex | 1 female, 0 male; NA (17) | V241550 |
| `age` | Age group | 18-29, 30-44, 45-64, 65+; NA (110) | V241458x |
| `race` | Race/ethnicity | White (non-Hispanic), Black (non-Hispanic), Hispanic, Other; NA (25) | V241501x |
| `educ` | Education | HS or less, Some college, BA, Postgrad; NA (33) | V241465x |
| `weight` | Preliminary pre-election weight, face-to-face + web samples | | V240103a |

Caveats: the weights of the preliminary release are provisional; the 244
respondents who answered the paper questionnaire have no state and are
excluded; respondents who preferred other candidates or did not answer are
excluded. The demographic variables are coded as in the 2016 file, for
multilevel regression and post-stratification (a 2024 post-stratification
table is not included).

## `us_pres_2020_2024_state.csv` – results

One row per state (51), from the county-level results compiled by
T. McGovern (<https://github.com/tonmcg/US_County_Level_Election_Results_08-24>;
the 2024 data were scraped from Fox News). The national totals (Harris
75,006,739, Trump 77,294,799) differ from the certified ones by about 0.01%.

| Variable | Description |
|---|---|
| `state` | State (postal code) |
| `dem24`, `rep24` | Votes for Harris and Trump, 2024 |
| `total24` | Total votes, 2024 |
| `harris24` | Harris two-party share, `dem24 / (dem24 + rep24)` |
| `biden20` | Biden two-party share 2020 (state-level predictor) |

## Processed data

`data/processed/election2024_clean.rds`, created by
`analysis/19-us-election-2024-data/01-import.R` with `build_election2024()`
(`R/clean_data.R`): a list with the survey (with `z20` = logit of
`biden20`), the results and `nat_true`, the national Harris two-party share
(49.2%).
