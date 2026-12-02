# US presidential election 2016: codebook

Three files in `data/raw/`, used to estimate the Clinton two-party vote share
in each state from a national survey: multilevel logistic models and
multilevel regression and post-stratification (MRP). Analysis:
`analysis/14-us-election-data` and `analysis/15-us-election-mrp`.

## `anes2016_mrp.csv` – survey respondents

American National Election Studies (ANES) 2016 Time Series Study,
pre-election wave: **2,946 respondents** who intend to vote (or have already
voted) for Hillary Clinton or Donald Trump. Derived from
`anes_timeseries_2016.dta` (https://electionstudies.org) by
`analysis/14-us-election-data/00-prepare-from-ipums-anes.R`.

| Variable | Description | Values | ANES variable |
|---|---|---|---|
| `id` | Respondent identifier | | V160001 |
| `state` | State of residence (postal code) | 50 states + DC | V163001b |
| `clinton` | Two-party vote intention (or early vote) | 1 Clinton, 0 Trump | V161064x |
| `female` | Sex | 1 female, 0 male | V161342 |
| `age` | Age group | 18-29, 30-44, 45-64, 65+ | V161267 |
| `race` | Race/ethnicity | White, Black, Hispanic, Other | V161310x |
| `educ` | Education | HS or less, Some college, BA, Postgrad | V161270 |
| `weight` | Pre-election survey weight | | V160101 |

Respondents with missing values on these variables are excluded. State
samples are tiny: median 45 respondents, 2 for the smallest state; 10 states have fewer than 10.

## `us_pres_2012_2016_state.csv` – certified results

One row per state (51), from the MIT Election Data and Science Lab.

| Variable | Description |
|---|---|
| `state` | State (postal code) |
| `dem16` | Clinton (Democratic) share of all votes, 2016 |
| `rep16` | Trump (Republican) share of all votes, 2016 |
| `clinton16` | Clinton two-party share 2016, `dem16 / (dem16 + rep16)` |
| `obama12` | Obama two-party share 2012 (state-level predictor) |

## `poststrat_acs2016.csv` – post-stratification table

Number of **eligible voters** (adult US citizens) in each cell state × sex
× age × race × education, from the American Community Survey 2016 (1-year
sample, about 3 million person records), distributed by IPUMS USA.
6,273 non-empty cells of the 51 × 2 × 4 × 4 × 4 = 6,528 possible ones;
229 million eligible adults.

| Variable | Description |
|---|---|
| `state`, `female`, `age`, `race`, `educ` | as in `anes2016_mrp.csv`, coded identically |
| `N` | eligible adults in the cell (sum of the person weights `PERWT`) |

**The IPUMS microdata are not in the repository** (they are large and
distributed under the IPUMS conditions of use). To rebuild the table,
register for free at <https://usa.ipums.org> and download an extract of the
2016 ACS with the variables STATEFIP, AGE, SEX, RACE, HISPAN, EDUC, CITIZEN
(PERWT is added automatically) into `data/external/`; the step-by-step
instructions and the code are in
`analysis/14-us-election-data/00-prepare-from-ipums-anes.R`. Coding:
adults (AGE ≥ 18) with CITIZEN 0-2; Hispanic of any race; EDUC ≤ 6 HS or
less, 7-9 some college, 10 BA, 11 postgraduate.

## Processed data

`data/processed/election2016_clean.rds`, created by
`analysis/14-us-election-data/01-import.R` with `build_election2016()`
(`R/clean_data.R`): a list with the three data frames (categories as
factors with the same levels, `z12` = logit of `obama12` added to the survey
and to the post-stratification table) and `nat_true`, the certified national
Clinton two-party share (65,853,514 vs 62,984,828 votes: 51.1%).
