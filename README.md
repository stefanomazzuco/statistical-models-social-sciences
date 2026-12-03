# Statistical Models for Social Sciences

Data, code and lab handouts for the book *Statistical Models for Social Sciences*.

## Structure

```
statistical-models-social-sciences/
├── data/
│   ├── raw/                         original data files (never modified)
│   │   ├── anes2016_mrp.csv, us_pres_2012_2016_state.csv, poststrat_acs2016.csv
│   │   ├── anes2024_state.csv, us_pres_2020_2024_state.csv
│   │   ├── divorce_NLSY.csv
│   │   ├── eurostat_foreigners.csv
│   │   ├── Mortality_mun_Veneto_2018.csv
│   │   ├── IDEA_TOT.csv
│   │   ├── WinterOlympics.csv
│   │   └── zenica_penalties.csv
│   ├── processed/                   clean data sets, created by analysis/*/01-import.R
│   │   ├── nlsy_divorce_clean.rds
│   │   ├── idea_jobs_clean.rds
│   │   ├── idea_leaving_home_clean.rds
│   │   ├── olympics_first_gold_clean.rds
│   │   ├── olympics_spells_clean.rds
│   │   ├── zenica_penalties_clean.rds
│   │   ├── election2016_clean.rds, election2024_clean.rds
│   │   ├── veneto_mortality_clean.rds, veneto_municipalities_clean.rds
│   │   └── ess_attitudes_clean.rds, vaers_clean.rds, contracept_clean.rds  (not in git)
│   ├── codebooks/                   variable descriptions
│   │   ├── NLSY_divorce_codebook.md / .csv
│   │   ├── IDEA_TOT_codebook.md / .csv
│   │   ├── WinterOlympics_codebook.md / .csv
│   │   ├── zenica_penalties_codebook.md
│   │   ├── us_election_2016_codebook.md, us_election_2024_codebook.md
│   │   ├── veneto_mortality_codebook.md
│   │   ├── ess11_codebook.md, ESS11e04_2-subset_codebook.html, ess11_region_names.csv
│   │   ├── vaers_codebook.md
│   │   └── contracept_codebook.md
│   ├── external/                    downloaded by the user, not in git (IPUMS, ANES, ISTAT, ESS, VAERS, DHS)
│   │   └── README.md                what to download and from where
│   └── README.md                    overview of the data and of the processed variables
│
├── R/                               shared functions
│   ├── clean_data.R                 reading and cleaning (one section per data set)
│   ├── plot_helpers.R               plotting
│   └── model_helpers.R              model fitting and summary tables
│
├── analysis/
│   ├── 01-nlsy-data/                NLSY79: import and descriptive statistics
│   │   ├── 01-import.R
│   │   └── 02-descrittive.R
│   ├── 02-nlsy-divorce-km/          NLSY79: marriage durations, Kaplan-Meier, Logrank (Lab 1)
│   │   ├── 01-modelli.R
│   │   └── 02-grafici.R
│   ├── 03-idea-data/                IDEA: import and descriptive statistics
│   │   ├── 01-import.R
│   │   └── 02-descrittive.R
│   ├── 04-idea-jobs-cox/            IDEA: job episodes, Cox model (Lab 2)
│   │   ├── 01-modelli.R
│   │   └── 02-grafici.R
│   ├── 05-idea-leaving-home/        IDEA: leaving home, competing risks (Lab 3)
│   │   ├── 01-modelli.R
│   │   └── 02-grafici.R
│   ├── 06-olympics-data/            Winter Olympics: data preparation (+ README)
│   │   └── 01-import.R
│   ├── 07-olympics-km/              Winter Olympics: Kaplan-Meier, discrete hazard (+ README)
│   │   ├── 01-descrittive.R
│   │   └── 02-grafici.R
│   ├── 08-olympics-discrete-time/   Winter Olympics: discrete-time logit/cloglog (+ README)
│   │   ├── 01-modelli.R
│   │   └── 02-grafici.R
│   ├── 09-olympics-frailty/         Winter Olympics: nation frailty, glmer (+ README)
│   │   ├── 01-modelli.R
│   │   └── 02-grafici.R
│   ├── 10-zenica-data/              Zenica penalties: data (+ README)
│   │   └── 01-import.R
│   ├── 11-zenica-james-stein/       Zenica penalties: James-Stein estimator, simulation (+ README)
│   ├── 12-zenica-mixed-model/       Zenica penalties: hierarchical / logistic mixed model (+ README)
│   ├── 13-zenica-bayes/             Zenica penalties: Bayesian Beta-binomial model (+ README)
│   │                                (11-13 each with 01-modelli.R and 02-grafici.R)
│   ├── 14-us-election-data/         US election 2016: data, IPUMS/ANES preparation (+ README)
│   ├── 15-us-election-mrp/          US election 2016: multilevel logistic models, MRP, DHARMa (+ README)
│   ├── 16-veneto-data/              Veneto mortality: data (+ README)
│   ├── 17-veneto-glmm/              Veneto mortality: Poisson / negative binomial GLMM, DHARMa (+ README)
│   ├── 18-veneto-bym/               Veneto mortality: spatial BYM2 model with INLA (+ README)
│   ├── 19-us-election-2024-data/    US election 2024: data, ANES/results preparation (+ README)
│   ├── 20-us-election-2024-shrinkage/ US election 2024: James-Stein, multilevel models (+ README)
│   ├── 21-ess-data/                 ESS Round 11 + Eurostat: download instructions, import (+ README)
│   ├── 22-ess-multilevel/           ESS: shrinkage, random slopes, group-level predictors (Lab 4, + README)
│   ├── 23-vaers-data/               VAERS 2021: download instructions, import (+ README)
│   ├── 24-vaers-km/                 VAERS: Kaplan-Meier and Logrank by manufacturer (Lab 1, + README)
│   ├── 25-contracept-data/          Indonesia DHS contraceptive histories: import (+ README)
│   └── 26-contracept-multistate/    discrete-time multistate competing risks, frailties, Stan (Lab 5, + README)
│
├── output/
│   ├── figures/                     created by analysis/*/02-grafici.R
│   └── tables/                      created by analysis/*/01-modelli.R
│
└── manuscript/
    ├── book.qmd                     index of the handouts
    ├── Lab1-NLSY-divorce-knitr.Rnw (+ .pdf)
    ├── Lab2-IDEA-jobs-knitr.Rnw (+ .pdf)
    ├── Lab3-IDEA-competing-risks-knitr.Rnw (+ .pdf)
    ├── Lab4-ESS-immigration-knitr.Rnw (+ .pdf)
    └── Lab5-contraception-multistate-knitr.Rnw (+ .pdf)
```

## Data

| Data set | Raw file | Codebook | Processed files | Source |
|----------|----------|----------|-----------------|--------|
| NLSY79 marriage durations | `divorce_NLSY.csv` | [codebook](data/codebooks/NLSY_divorce_codebook.md) | `nlsy_divorce_clean.rds` | National Longitudinal Survey of Youth 1979, U.S. Bureau of Labor Statistics |
| Winter Olympics 1968-2014 | `WinterOlympics.csv` | [codebook](data/codebooks/WinterOlympics_codebook.md) | `olympics_first_gold_clean.rds`, `olympics_spells_clean.rds` | "120 years of Olympic history" (sports-reference.com), [Kaggle](https://www.kaggle.com/heesoo37/120-years-of-olympic-history-athletes-and-results) |
| Zenica penalty takers (2026) | `zenica_penalties.csv` | [codebook](data/codebooks/zenica_penalties_codebook.md) | `zenica_penalties_clean.rds` | Career records collected from Transfermarkt, FBref, FootyStats, Goal.com, Datasport, 7M Sports |
| US presidential election 2016 | `anes2016_mrp.csv`, `us_pres_2012_2016_state.csv`, `poststrat_acs2016.csv` | [codebook](data/codebooks/us_election_2016_codebook.md) | `election2016_clean.rds` | ANES 2016 (electionstudies.org); MIT Election Data and Science Lab; IPUMS USA, ACS 2016 (**microdata to be downloaded from [usa.ipums.org](https://usa.ipums.org)**) |
| US presidential election 2024 | `anes2024_state.csv`, `us_pres_2020_2024_state.csv` | [codebook](data/codebooks/us_election_2024_codebook.md) | `election2024_clean.rds` | ANES 2024 preliminary release (electionstudies.org, **full file to be downloaded**); county results compiled by T. McGovern (GitHub) |
| Veneto municipalities, mortality 2018 | `Mortality_mun_Veneto_2018.csv` | [codebook](data/codebooks/veneto_mortality_codebook.md) | `veneto_mortality_clean.rds`, `veneto_municipalities_clean.rds` | ISTAT; boundaries to be downloaded from [istat.it](https://www.istat.it/it/archivio/222527) |
| ESS Round 11 (2023/24), attitudes towards immigrants | **not in the repository**: `data/external/ESS11e04_2-subset.csv`; `eurostat_foreigners.csv` | [codebook](data/codebooks/ess11_codebook.md), [ESS codebook (HTML)](data/codebooks/ESS11e04_2-subset_codebook.html) | `ess_attitudes_clean.rds` (not in git) | European Social Survey, ESS11 integrated file ed. 4.2, doi:10.21338/ess11e04_2 (**to be downloaded from [ess.sikt.no](https://ess.sikt.no/en/datafile/242aaa39-3bbb-40f5-98bf-bfb1ce53d8ef)**); Eurostat LFS 2023, `lfst_r_lfsd2pwn` |
| VAERS 2021, adverse events after COVID-19 vaccination | **not in the repository**: `data/external/VAERS_SUBSET.csv` | [codebook](data/codebooks/vaers_codebook.md) | `vaers_clean.rds` (not in git) | Vaccine Adverse Event Reporting System, CDC/FDA (**original data to be downloaded from [vaers.hhs.gov](https://vaers.hhs.gov/data/datasets.html)**) |
| Contraceptive histories, Indonesia DHS 1997 | **not in the repository**: `data/external/contracept.csv` | [codebook](data/codebooks/contracept_codebook.md) | `contracept_clean.rds` (not in git) | Indonesia Demographic and Health Survey 1997, sub-sample used by Steele, Goldstein and Browne (2004), *Statistical Modelling* 4(2) (**to be requested from [dhsprogram.com](https://dhsprogram.com)**) |
| IDEA Giovani (2004) | `IDEA_TOT.csv` | [codebook](data/codebooks/IDEA_TOT_codebook.md) | `idea_jobs_clean.rds`, `idea_leaving_home_clean.rds` | Mazzuco, Mencarini and Rettaroli (2006), *Demographic Research* 15(5), [link](https://www.demographic-research.org/articles/volume/15/5) |

The variables of the processed data sets are described in [`data/README.md`](data/README.md).

## External data (not in the repository)

Some files are too large, or cannot be redistributed, and must be downloaded
into `data/external/` (see [`data/external/README.md`](data/external/README.md)):

- **IPUMS USA**, American Community Survey 2016: the microdata used to build
  the post-stratification table of the 2016 election analysis
  (`data/raw/poststrat_acs2016.csv`, which *is* in the repository). To
  rebuild the table, download an extract from <https://usa.ipums.org> (free
  registration) following the instructions in
  `analysis/14-us-election-data/00-prepare-from-ipums-anes.R`.
- **ANES 2016** Stata file and **ANES 2024** CSV file, to rebuild
  `data/raw/anes2016_mrp.csv` and `data/raw/anes2024_state.csv`
  (<https://electionstudies.org>).
- **ISTAT municipal boundaries** at 1 January 2018, needed only for the
  spatial model of `analysis/18-veneto-bym`
  (<https://www.istat.it/it/archivio/222527>).
- **European Social Survey**, Round 11 (*ESS11 - integrated file, edition
  4.2*), **needed for Lab 4** and `analysis/21-ess-data`,
  `22-ess-multilevel`. The ESS cannot be redistributed: download it (free
  registration) from the ESS Data Portal,
  <https://ess.sikt.no/en/datafile/242aaa39-3bbb-40f5-98bf-bfb1ce53d8ef>,
  either as a subset with the 35 variables listed in
  `analysis/21-ess-data/00-prepare-ess-subset.R` (save it as
  `data/external/ESS11e04_2-subset.csv`) or as the whole CSV file (then run
  that script). The codebook of the subset and the Eurostat data are in the
  repository.
- **VAERS** (Vaccine Adverse Event Reporting System), **needed for the
  second example of Lab 1**: the course file `VAERS_SUBSET.csv` is a subset
  of the 2021 reports, too large for the repository. The original data are
  at <https://vaers.hhs.gov/data/datasets.html>;
  `analysis/23-vaers-data/00-prepare-vaers-subset.R` builds a similar file.
- **Demographic and Health Surveys**, Indonesia 1997, **needed for Lab 5**:
  `contracept.csv` is a sub-sample of the contraceptive histories analysed by
  Steele, Goldstein and Browne (2004). DHS data are distributed only by The
  DHS Program (<https://dhsprogram.com>, free registration) and cannot be
  redistributed.

## How to run

Open `statistical-models-social-sciences.Rproj` in RStudio: all scripts in
`analysis/` use paths relative to the project root.

```r
install.packages(c("knitr", "survival", "ggplot2", "cmprsk", "RColorBrewer", "lme4",
                   "DHARMa", "sf", "spdep", "dplyr", "mclogit", "rstan"))
## INLA (spatial model only) is not on CRAN:
## install.packages("INLA", repos = c(getOption("repos"),
##   INLA = "https://inla.r-inla-download.org/R/stable"), dep = TRUE)

source("analysis/01-nlsy-data/01-import.R")        # raw -> processed
source("analysis/01-nlsy-data/02-descrittive.R")
source("analysis/02-nlsy-divorce-km/01-modelli.R")
source("analysis/02-nlsy-divorce-km/02-grafici.R")

source("analysis/03-idea-data/01-import.R")        # raw -> processed
source("analysis/03-idea-data/02-descrittive.R")
source("analysis/04-idea-jobs-cox/01-modelli.R")
source("analysis/04-idea-jobs-cox/02-grafici.R")
source("analysis/05-idea-leaving-home/01-modelli.R")
source("analysis/05-idea-leaving-home/02-grafici.R")
source("analysis/06-olympics-data/01-import.R")
source("analysis/07-olympics-km/01-descrittive.R")
source("analysis/07-olympics-km/02-grafici.R")
source("analysis/08-olympics-discrete-time/01-modelli.R")
source("analysis/08-olympics-discrete-time/02-grafici.R")
source("analysis/09-olympics-frailty/01-modelli.R")
source("analysis/09-olympics-frailty/02-grafici.R")
source("analysis/10-zenica-data/01-import.R")
for (d in c("11-zenica-james-stein", "12-zenica-mixed-model", "13-zenica-bayes")) {
  source(file.path("analysis", d, "01-modelli.R"))
  source(file.path("analysis", d, "02-grafici.R"))
}
source("analysis/14-us-election-data/01-import.R")
source("analysis/16-veneto-data/01-import.R")
source("analysis/19-us-election-2024-data/01-import.R")
source("analysis/20-us-election-2024-shrinkage/01-modelli.R")
source("analysis/20-us-election-2024-shrinkage/02-grafici.R")
for (d in c("15-us-election-mrp", "17-veneto-glmm"))
  for (f in c("01-modelli.R", "02-grafici.R", "03-diagnostica.R"))
    source(file.path("analysis", d, f))
## needs the ESS file in data/external/ (see its README):
source("analysis/21-ess-data/01-import.R")
source("analysis/21-ess-data/02-descrittive.R")
source("analysis/22-ess-multilevel/01-modelli.R")
source("analysis/22-ess-multilevel/02-grafici.R")
## needs the VAERS file in data/external/:
source("analysis/23-vaers-data/01-import.R")
source("analysis/24-vaers-km/01-modelli.R"); source("analysis/24-vaers-km/02-grafici.R")
## needs contracept.csv in data/external/ and rstan; 02-stan.R takes 30-60 minutes:
source("analysis/25-contracept-data/01-import.R")
source("analysis/26-contracept-multistate/01-modelli.R")
source("analysis/26-contracept-multistate/02-stan.R")
source("analysis/26-contracept-multistate/03-diagnostica.R")
## needs INLA and the ISTAT boundaries in data/external/ (see its README):
## source("analysis/18-veneto-bym/01-modelli.R"); source("analysis/18-veneto-bym/02-grafici.R")
```

The handouts in `manuscript/` are compiled from that folder (RStudio does
this automatically with *Compile PDF*; set *Weave Rnw files using: knitr*).
Lab 1 and Lab 2 read the raw files; Lab 3 reads
`data/processed/idea_leaving_home_clean.rds`, so run
`analysis/03-idea-data/01-import.R` first if the processed files are missing.
Lab 1 (second example), Lab 4 and Lab 5 read the VAERS, ESS and DHS files
from `data/external/` (download them first). Lab 5 reads the Stan fits from
`output/contracept_ms0.rds` and `contracept_ms1.rds` if they exist (created
by `analysis/26-contracept-multistate/02-stan.R`); otherwise it fits the
models, which takes 30-60 minutes.

## Adding a new data set

1. Put the original file in `data/raw/` (do not edit it afterwards) and its
   codebook in `data/codebooks/`; add a section to `data/README.md`.
2. Add a section with its cleaning functions to `R/clean_data.R`.
3. Create the next numbered chapter, e.g. `analysis/27-<data>-data/01-import.R` (chapters are numbered in the order of the book),
   saving the clean data as `data/processed/<data>_*_clean.rds`.
4. Use a `<data>_` prefix for files in `output/figures` and `output/tables`.
   When the text of an application is in the book, a short `README.md` in the
   analysis folder explaining the code is enough (as for the Winter Olympics, Zenica, the US election and Veneto).
5. Put the handout in `manuscript/` and list it in `manuscript/book.qmd`.
