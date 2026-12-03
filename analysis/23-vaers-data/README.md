# VAERS: adverse events after COVID-19 vaccination (data)

**Question.** How long after vaccination does a life-threatening adverse
event occur, and does the risk differ by manufacturer? Second example of
Lab 1 (`manuscript/Lab1-NLSY-divorce-knitr.pdf`): Kaplan-Meier and Logrank.

**The data are not in the repository** (66 MB). The file used in the course,
`VAERS_SUBSET.csv`, is a subset of the 2021 VAERS reports
(<https://vaers.hhs.gov/data/datasets.html>) and must be saved in
`data/external/` (see [`data/external/README.md`](../../data/external/README.md)).
Codebook: [`vaers_codebook.md`](../../data/codebooks/vaers_codebook.md).

**Scripts.**

- `00-prepare-vaers-subset.R`: how a file like the course subset can be
  built from the original 2021 VAERS files (merge of `VAERSDATA`, `VAERSVAX`
  and `VAERSSYMPTOMS`, construction of `time`, `Event`, `Event2`, `Covid`).
  The rules were reconstructed from the subset; since the subset is a sample
  of the reports, the rows will not be exactly the same. Not run by default.
- `01-import.R`: drops the 27,384 empty rows of the file, recodes the
  manufacturer and the dates (`build_vaers()`), saves
  `data/processed/vaers_clean.rds` (not in git) and
  `output/tables/vaers_by_manufacturer.csv`.

**Key numbers.** 62,616 reports; 967 life-threatening events (1.5%): 2.6%
of the Janssen reports, 1.3% Moderna, 1.6% Pfizer-BioNTech, 8.1% of the 123
reports with unknown manufacturer. Events happen early: median 9 days from
vaccination, 165 on the first day.

**Caution.** These are *reports* of adverse events (not diagnosed, not
necessarily caused by the vaccine), not a cohort of vaccinated people; the
non-life-threatening reports are censored at the date of the report.
