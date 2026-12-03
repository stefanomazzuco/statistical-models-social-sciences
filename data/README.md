# Data

```
data/
├── raw/          original files, never modified
├── processed/    clean data sets, created by analysis/*/01-import.R
├── codebooks/    descriptions of the variables
└── external/     large or non-redistributable files downloaded by the user
                  (IPUMS USA, ANES, ISTAT boundaries, ESS, VAERS, DHS):
                  see external/README.md
```

| Data set | Raw file | Codebook | Processed files |
|----------|----------|----------|-----------------|
| NLSY79 marriage durations | `raw/divorce_NLSY.csv` | [`codebooks/NLSY_divorce_codebook.md`](codebooks/NLSY_divorce_codebook.md) (also [`.csv`](codebooks/NLSY_divorce_codebook.csv)) | `processed/nlsy_divorce_clean.rds` |
| Winter Olympics 1968-2014 | `raw/WinterOlympics.csv` | [`codebooks/WinterOlympics_codebook.md`](codebooks/WinterOlympics_codebook.md) (also [`.csv`](codebooks/WinterOlympics_codebook.csv)) | `processed/olympics_first_gold_clean.rds`, `processed/olympics_spells_clean.rds` |
| Zenica penalty takers (2026) | `raw/zenica_penalties.csv` | [`codebooks/zenica_penalties_codebook.md`](codebooks/zenica_penalties_codebook.md) | `processed/zenica_penalties_clean.rds` |
| US presidential election 2016 | `raw/anes2016_mrp.csv`, `raw/us_pres_2012_2016_state.csv`, `raw/poststrat_acs2016.csv` | [`codebooks/us_election_2016_codebook.md`](codebooks/us_election_2016_codebook.md) | `processed/election2016_clean.rds` |
| US presidential election 2024 | `raw/anes2024_state.csv`, `raw/us_pres_2020_2024_state.csv` | [`codebooks/us_election_2024_codebook.md`](codebooks/us_election_2024_codebook.md) | `processed/election2024_clean.rds` |
| Veneto municipalities, mortality 2018 | `raw/Mortality_mun_Veneto_2018.csv` | [`codebooks/veneto_mortality_codebook.md`](codebooks/veneto_mortality_codebook.md) | `processed/veneto_mortality_clean.rds`, `processed/veneto_municipalities_clean.rds` |
| ESS Round 11, attitudes towards immigrants | `external/ESS11e04_2-subset.csv` (**not in the repository**), `raw/eurostat_foreigners.csv` | [`codebooks/ess11_codebook.md`](codebooks/ess11_codebook.md), [`codebooks/ESS11e04_2-subset_codebook.html`](codebooks/ESS11e04_2-subset_codebook.html), [`codebooks/ess11_region_names.csv`](codebooks/ess11_region_names.csv) | `processed/ess_attitudes_clean.rds` (not in git) |
| VAERS 2021, adverse events after COVID-19 vaccination | `external/VAERS_SUBSET.csv` (**not in the repository**) | [`codebooks/vaers_codebook.md`](codebooks/vaers_codebook.md) | `processed/vaers_clean.rds` (not in git) |
| Contraceptive histories, Indonesia DHS 1997 | `external/contracept.csv` (**not in the repository**) | [`codebooks/contracept_codebook.md`](codebooks/contracept_codebook.md) | `processed/contracept_clean.rds` (not in git) |
| IDEA Giovani (2004) | `raw/IDEA_TOT.csv` | [`codebooks/IDEA_TOT_codebook.md`](codebooks/IDEA_TOT_codebook.md) (also [`.csv`](codebooks/IDEA_TOT_codebook.csv)) | `processed/idea_jobs_clean.rds`, `processed/idea_leaving_home_clean.rds` |

---

## NLSY79: marriage durations

One row per marriage (3,375 marriages of 3,200 individuals born in 1957-64)
from the US National Longitudinal Survey of Youth 1979, with marriage
duration, censoring indicator, characteristics of the individual and of the
marriage, and the timing of the first two children. Used in Lab 1.

- **Raw data:** `raw/divorce_NLSY.csv`, 35 variables; see the
  [codebook](codebooks/NLSY_divorce_codebook.md), which also lists the known
  data problems (impossible ages at marriage, children's timing extending
  beyond the end of the marriage).
- **Processed data:** `processed/nlsy_divorce_clean.rds`, created by
  `analysis/01-nlsy-data/01-import.R` with `build_nlsy_divorce()`: raw
  variables plus `event`, `BIRTY2`, `tchild1`, `tchild2`, `nkids`, with −99
  and impossible values set to `NA` (details in the codebook).

---

## IDEA Giovani survey (2004)

CATI survey carried out in the first half of 2004 on a national sample of
3,083 young Italians born in 1966-70 and 1976-80, on the transition to
adulthood: education and work, leaving the parental home, unions, children,
intentions and attitudes, family of origin (Mazzuco, Mencarini and
Rettaroli, 2006, *Demographic Research* 15(5),
[link](https://www.demographic-research.org/articles/volume/15/5)).

- **Raw data:** `raw/IDEA_TOT.csv`, one row per respondent, 523 variables,
  with the original (Italian) variable names. See the
  [codebook](codebooks/IDEA_TOT_codebook.md).
- **Processed data:** created by `analysis/03-idea-data/01-import.R` with the
  functions in `R/clean_data.R`. Dates are in century months (months since
  January 1900); a missing month is set to June and, when only the age at the
  event is known, the date is birth + age + 6 months. The reference date of
  the interview is February 2004.

### `processed/idea_jobs_clean.rds` – job episodes (Lab 2)

One row per job episode: 3,316 episodes of 2,376 respondents (1,329 ended).
At most two episodes per person: the first job and the current (or most
recent) job. Built by `build_idea_jobs()`.

| Variable | Description | Source |
|----------|-------------|--------|
| `id` | respondent identifier (row number in `IDEA_TOT.csv`) | |
| `NOJ` | episode number: 1 first job, 2 current/last job | |
| `TSTART` | start of the episode (century months) | `attanno`/`attmese`/`atteta`, `inizann0`..., `inizann1`..., `annoiniz`... |
| `TFIN` | end of the episode, or interview date if ongoing (century months) | `fineann0`..., `fineann1`..., `annofin`... |
| `DUR` | duration in months (`TFIN - TSTART + 1`) | |
| `EVENT` | 1 episode ended, 0 censored at the interview | |
| `female` | 1 female, 0 male | `sesso` |
| `EDU` | years of schooling (19, 18, 16, 13, 11, 8, 5) | `livistr` |
| `cohort` | birth cohort: 1966-70, 1976-80 | `cleta` |
| `area` | area of residence: North, Centre, South (incl. islands) | `rip_geo` |
| `lfx` | labour-market experience at the start of the episode (months since the start of the first job) | |
| `age0` | age at the start of the episode (years) | |
| `contract` | permanent; atypical (fixed-term, training, co.co.co., other atypical); selfemp/none (self-employed or no contract) | `contrat0`, `contrpa0`, `contrpa1`, `contrat1`, job type |

Episodes are dropped if dates are missing or inconsistent (end before start,
second job before the first), if the first job started before age 14, or if
education or contract type is missing.

### `processed/idea_leaving_home_clean.rds` – leaving the parental home (Lab 3)

One row per respondent: 2,916 respondents. Built by
`build_idea_leaving_home()`.

| Variable | Description | Source |
|----------|-------------|--------|
| `id` | respondent identifier (row number in `IDEA_TOT.csv`) | |
| `age` | age (years) at first leaving the parental home, or at censoring (interview or age 28) | `annolasc`, `meselasc`, `etalasc` |
| `cause` | 0 censored, 1 marriage, 2 cohabitation, 3 work, 4 study, 5 to be independent, 6 other | `motlasc2` |
| `reason` | same as `cause`, as a factor with labels | |
| `female` | 1 female, 0 male | `sesso` |
| `cohort` | birth cohort: 1966-70, 1976-80 | `cleta` |
| `area` | area of residence at the interview: North, Centre, South (incl. islands) | `rip_geo` |
| `medu` | mother's education: high (university, codes 1-3), medium (upper secondary, 4-5), low (lower secondary or less, 6-9) | `titmadre` |
| `nsib` | number of living siblings, top-coded at 4 | `fratsore`, `quanfrat` |

Sample selection: of the 3,083 respondents, 15 are dropped for a missing
reason or date of leaving or a date not before the interview, 34 because
they left home before age 14, and 118 for missing mother's education or
number of siblings. Observation stops at age 28 (administrative censoring:
382 who left after 28 and 161 still at home at 28 are censored at 28).

---

## Winter Olympics 1968-2014

Athletes' participations in the events of the 13 Winter Games from Grenoble
1968 to Sochi 2014 (39,809 records, 14,680 athletes), derived from the
"120 years of Olympic history" data scraped from www.sports-reference.com.
Used for the time to the first gold medal in an event: descriptive analysis,
discrete-time regression and frailty models.

- **Raw data:** `raw/WinterOlympics.csv`, one row per athlete x event x
  Games (person-period format); see the
  [codebook](codebooks/WinterOlympics_codebook.md), which also lists the
  known problems (empty rows, host nation of Sarajevo 1984, namesakes, left
  truncation).
- **Processed data:** created by `analysis/06-olympics-data/01-import.R` with
  `build_olympics_first_gold()`: `processed/olympics_first_gold_clean.rds`
  (person-period data up to the first gold medal) and
  `processed/olympics_spells_clean.rds` (one row per athlete-event spell).

---

## Zenica penalty takers (2026)

Career penalty records, before the match, of the 16 Italian players involved
in the World Cup play-off final lost on penalties to Bosnia and Herzegovina
(Zenica, 31 March 2026), collected from several sources (Transfermarkt,
FBref, FootyStats, Goal.com, Datasport, 7M Sports). Used for a multiple
estimation problem: the probability that each player scores a penalty,
estimated with the James-Stein estimator, a hierarchical model and a
Bayesian Beta-binomial model.

- **Raw data:** `raw/zenica_penalties.csv`, one row per player; see the
  [codebook](codebooks/zenica_penalties_codebook.md) for the sources and the
  caveats (senior and youth records mixed, players without data).
- **Processed data:** `processed/zenica_penalties_clean.rds`, created by
  `analysis/10-zenica-data/01-import.R` with `build_zenica()`.

---

## US presidential election 2016

ANES 2016 pre-election survey (2,946 respondents with a two-party vote
intention), certified state results 2012-2016, and a post-stratification
table of eligible adults by state, sex, age, race and education from the
2016 American Community Survey. Used for multilevel logistic models and
multilevel regression and post-stratification (MRP).

- **Raw data:** `raw/anes2016_mrp.csv`, `raw/us_pres_2012_2016_state.csv`,
  `raw/poststrat_acs2016.csv`; see the
  [codebook](codebooks/us_election_2016_codebook.md).
- **The IPUMS USA microdata used to build the post-stratification table are
  not in the repository**: to rebuild it, download the 2016 ACS extract from
  <https://usa.ipums.org> (free registration) into `external/` and follow
  `analysis/14-us-election-data/00-prepare-from-ipums-anes.R`.
- **Processed data:** `processed/election2016_clean.rds`, created by
  `analysis/14-us-election-data/01-import.R`.

---

## US presidential election 2024

ANES 2024 pre-election survey (preliminary release: 2,490 respondents with a
two-party vote) and state results 2020-2024. Used for James-Stein and
multilevel estimates of the Harris share by state.

- **Raw data:** `raw/anes2024_state.csv` (an extract of the ANES file, which
  is not in the repository) and `raw/us_pres_2020_2024_state.csv`; see the
  [codebook](codebooks/us_election_2024_codebook.md).
- **Processed data:** `processed/election2024_clean.rds`, created by
  `analysis/19-us-election-2024-data/01-import.R`.

---

## Veneto municipalities, mortality 2018

Deaths and population by municipality (563) and age class, Veneto 2018. Used
for small area estimation of mortality: Poisson and negative binomial GLMMs
and the spatial BYM2 model.

- **Raw data:** `raw/Mortality_mun_Veneto_2018.csv` (latin-1); see the
  [codebook](codebooks/veneto_mortality_codebook.md). **The population
  counts are not consistent with the resident population** (see "Known
  problems" in the codebook).
- **Processed data:** `processed/veneto_mortality_clean.rds` and
  `processed/veneto_municipalities_clean.rds`, created by
  `analysis/16-veneto-data/01-import.R`.
- **External:** the spatial model needs the ISTAT municipal boundaries at
  1 January 2018 (<https://www.istat.it/it/archivio/222527>), to be saved in
  `external/`.

---

## ESS Round 11: attitudes towards immigrants in European regions

European Social Survey, Round 11 (2023/24): 36,957 native-born respondents
aged 18+ in 291 regions of 26 countries, with the share of foreign citizens
in the regional labour force (Eurostat). Used in Lab 4 for linear
hierarchical models: shrinkage, random slopes, group-level predictors and
cross-level interactions.

- **ESS data: not in the repository.** Download *ESS11 - integrated file,
  edition 4.2* (doi:10.21338/ess11e04_2) from the ESS Data Portal,
  <https://ess.sikt.no/en/datafile/242aaa39-3bbb-40f5-98bf-bfb1ce53d8ef>
  (free registration), and save the 35-variable subset as
  `external/ESS11e04_2-subset.csv` (see [`external/README.md`](external/README.md)
  and `analysis/21-ess-data/00-prepare-ess-subset.R`).
- **Raw data in the repository:** `raw/eurostat_foreigners.csv`, Eurostat
  LFS 2023 (table `lfst_r_lfsd2pwn`), labour force 15-74 by citizenship and
  NUTS region.
- **Codebooks:** [`codebooks/ess11_codebook.md`](codebooks/ess11_codebook.md)
  (variables used, derived variables, Eurostat file and matching of the
  regions), the full ESS codebook of the subset
  [`codebooks/ESS11e04_2-subset_codebook.html`](codebooks/ESS11e04_2-subset_codebook.html)
  and the region names [`codebooks/ess11_region_names.csv`](codebooks/ess11_region_names.csv).
- **Processed data:** `processed/ess_attitudes_clean.rds` (list: `d`,
  respondents; `regions`, one row per region), created by
  `analysis/21-ess-data/01-import.R`. It is ignored by git, because it
  contains ESS microdata.

---

## VAERS: adverse events after COVID-19 vaccination (2021)

Reports to the Vaccine Adverse Event Reporting System (CDC/FDA) of adverse
events after a COVID-19 vaccine, 2021: 62,616 reports. Used in Lab 1
(second example) for Kaplan-Meier estimates and Logrank tests of the time
from vaccination to a life-threatening event, by manufacturer.

- **Data: not in the repository** (66 MB). The course file
  `external/VAERS_SUBSET.csv` is a subset of the 2021 VAERS data
  (<https://vaers.hhs.gov/data/datasets.html>); a similar file can be built
  with `analysis/23-vaers-data/00-prepare-vaers-subset.R`.
- **Codebook:** [`codebooks/vaers_codebook.md`](codebooks/vaers_codebook.md),
  with the construction of `time`, `Event`, `Event2`, `Covid`.
- **Processed data:** `processed/vaers_clean.rds`, created by
  `analysis/23-vaers-data/01-import.R` (ignored by git).

---

## Contraceptive use dynamics, Indonesia DHS 1997

Sub-sample of the contraceptive histories of the 1997 Indonesia Demographic
and Health Survey analysed by Steele, Goldstein and Browne (2004), in
discrete-time format: 33,278 six-month intervals of 11,745 episodes of use
and non-use of 4,422 women. Used in Lab 5 for the multilevel multistate
competing risks model.

- **Data: not in the repository.** DHS data are distributed only by The DHS
  Program (<https://dhsprogram.com>, free registration) and cannot be
  redistributed. Save the file as `external/contracept.csv`.
- **Codebook:** [`codebooks/contracept_codebook.md`](codebooks/contracept_codebook.md).
- **Processed data:** `processed/contracept_clean.rds`, created by
  `analysis/25-contracept-data/01-import.R` (ignored by git).
