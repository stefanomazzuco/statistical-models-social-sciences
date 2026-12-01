# Data

```
data/
├── raw/          original files, never modified
├── processed/    clean data sets, created by analysis/*/01-import.R
└── codebooks/    descriptions of the variables
```

| Data set | Raw file | Codebook | Processed files |
|----------|----------|----------|-----------------|
| NLSY79 marriage durations | `raw/divorce_NLSY.csv` | [`codebooks/NLSY_divorce_codebook.md`](codebooks/NLSY_divorce_codebook.md) (also [`.csv`](codebooks/NLSY_divorce_codebook.csv)) | `processed/nlsy_divorce_clean.rds` |
| Winter Olympics 1968-2014 | `raw/WinterOlympics.csv` | [`codebooks/WinterOlympics_codebook.md`](codebooks/WinterOlympics_codebook.md) (also [`.csv`](codebooks/WinterOlympics_codebook.csv)) | `processed/olympics_first_gold_clean.rds`, `processed/olympics_spells_clean.rds` |
| Zenica penalty takers (2026) | `raw/zenica_penalties.csv` | [`codebooks/zenica_penalties_codebook.md`](codebooks/zenica_penalties_codebook.md) | `processed/zenica_penalties_clean.rds` |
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

