# VAERS: Kaplan-Meier and Logrank by manufacturer

Code of the second example of Lab 1 (`manuscript/Lab1-NLSY-divorce-knitr.pdf`,
where it is explained). Needs `data/processed/vaers_clean.rds` (run
`analysis/23-vaers-data/01-import.R` first, after saving the data in
`data/external/`).

- `01-modelli.R`: Kaplan-Meier by manufacturer, Logrank and Peto & Peto
  tests, survival at 7, 30 and 100 days (`output/tables/vaers_km_by_manufacturer.csv`),
  Logrank stratified by COVID-19 at vaccination.
- `02-grafici.R`: `output/figures/vaers_km.pdf` (survival functions) and
  `vaers_cloglog.pdf` (log cumulative hazards, to check proportionality).

**Results.** Logrank chi-square 125 on 3 df (p < 0.0001): Janssen has 123
life-threatening events against 59 expected, Moderna 379 against 475.
Probability of a reported life-threatening event within 100 days: Janssen
6.7%, Pfizer-BioNTech 2.9%, Moderna 2.0% (unknown manufacturer 11.5%, on 123
reports). COVID-19 at vaccination does not explain the difference: it is
*less* frequent among Janssen patients (0.9%, against 1.4% Moderna and 1.1%
Pfizer-BioNTech), and the stratified Logrank test gives the same result.
