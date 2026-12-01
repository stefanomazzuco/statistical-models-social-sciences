# Statistical Models for Social Sciences

Data, code and lab handouts for the book *Statistical Models for Social Sciences*.

## Structure

```
statistical-models-social-sciences/
├── data/
│   ├── raw/                         original data files (never modified)
│   │   └── IDEA_TOT.csv
│   ├── processed/                   clean data sets, created by analysis/*/01-import.R
│   │   ├── idea_jobs_clean.rds
│   │   └── idea_leaving_home_clean.rds
│   ├── codebooks/                   questionnaires and variable descriptions
│   │   ├── IDEA_TOT_codebook.md / .csv
│   │   └── IDEA_questionnaire_it.pdf
│   └── README.md                    overview of the data and of the processed variables
│
├── R/                               shared functions
│   ├── clean_data.R                 reading and cleaning (one section per data set)
│   ├── plot_helpers.R               plotting
│   └── model_helpers.R              model fitting and summary tables
│
├── analysis/
│   ├── 01-idea-data/                IDEA: import and descriptive statistics
│   │   ├── 01-import.R
│   │   └── 02-descrittive.R
│   ├── 02-idea-jobs-cox/            IDEA: job episodes, Cox model (Lab 2)
│   │   ├── 01-modelli.R
│   │   └── 02-grafici.R
│   └── 03-idea-leaving-home/        IDEA: leaving home, competing risks (Lab 3)
│       ├── 01-modelli.R
│       └── 02-grafici.R
│
├── output/
│   ├── figures/                     created by analysis/*/02-grafici.R
│   └── tables/                      created by analysis/*/01-modelli.R
│
└── manuscript/
    ├── book.qmd                     index of the handouts
    ├── Lab2-IDEA-jobs-knitr.Rnw (+ .pdf)
    └── Lab3-IDEA-competing-risks-knitr.Rnw (+ .pdf)
```

## Data

| Data set | Raw file | Codebook | Processed files | Source |
|----------|----------|----------|-----------------|--------|
| IDEA Giovani (2004) | `IDEA_TOT.csv` | [codebook](data/codebooks/IDEA_TOT_codebook.md), [questionnaire](data/codebooks/IDEA_questionnaire_it.pdf) | `idea_jobs_clean.rds`, `idea_leaving_home_clean.rds` | Mazzuco, Mencarini and Rettaroli (2006), *Demographic Research* 15(5), [link](https://www.demographic-research.org/articles/volume/15/5) |

The variables of the processed data sets are described in [`data/README.md`](data/README.md).

## How to run

Open `statistical-models-social-sciences.Rproj` in RStudio: all scripts in
`analysis/` use paths relative to the project root.

```r
install.packages(c("knitr", "survival", "ggplot2", "cmprsk"))

source("analysis/01-idea-data/01-import.R")        # raw -> processed
source("analysis/01-idea-data/02-descrittive.R")
source("analysis/02-idea-jobs-cox/01-modelli.R")
source("analysis/02-idea-jobs-cox/02-grafici.R")
source("analysis/03-idea-leaving-home/01-modelli.R")
source("analysis/03-idea-leaving-home/02-grafici.R")
```

The handouts in `manuscript/` are compiled from that folder (RStudio does
this automatically with *Compile PDF*; set *Weave Rnw files using: knitr*).
Lab 3 reads `data/processed/idea_leaving_home_clean.rds`, so run
`01-import.R` first if the processed files are missing.

## Adding a new data set

1. Put the original file in `data/raw/` (do not edit it afterwards) and its
   questionnaire/codebook in `data/codebooks/`; add a section to `data/README.md`.
2. Add a section with its cleaning functions to `R/clean_data.R`.
3. Create the next numbered chapter, e.g. `analysis/04-<data>-data/01-import.R`,
   saving the clean data as `data/processed/<data>_*_clean.rds`.
4. Use a `<data>_` prefix for files in `output/figures` and `output/tables`.
5. Put the handout in `manuscript/` and list it in `manuscript/book.qmd`.
