# VAERS: adverse events after COVID-19 vaccination (2021)

**File:** `data/external/VAERS_SUBSET.csv` (**not in the repository**,
66 MB). 90,000 rows, of which 27,384 are empty (all variables missing) and
are dropped by `build_vaers()`: 62,616 reports, one per `VAERS_ID`, of
adverse events after a COVID-19 vaccine, received between January and
November 2021.

**Source:** Vaccine Adverse Event Reporting System (VAERS), U.S. Centers
for Disease Control and Prevention (CDC) and Food and Drug Administration
(FDA), <https://vaers.hhs.gov>. The file is a subset, prepared for the
course, of the 2021 VAERS data, which can be downloaded from
<https://vaers.hhs.gov/data/datasets.html> (three CSV files: `VAERSDATA`,
`VAERSVAX`, `VAERSSYMPTOMS`). All original variables are defined in the
[VAERS Data Use Guide](https://vaers.hhs.gov/docs/VAERSDataUseGuide_en_September2021.pdf).
`analysis/23-vaers-data/00-prepare-vaers-subset.R` shows how a similar file
can be built from the original data.

**Caution.** VAERS collects reports from anybody (patients, relatives,
health care providers, manufacturers). The events are *reported*, not
necessarily diagnosed, and not necessarily caused by the vaccine. The data
are reports of adverse events, not a cohort of vaccinated people.

## Original VAERS variables (selection)

| Variable | Description |
|---|---|
| `VAERS_ID` | report identifier |
| `SYMPTOM1`-`SYMPTOM5`, `SYMPTOMVERSION1`-`5` | first five MedDRA terms coded from the report, and MedDRA version |
| `VAX_TYPE` | vaccine type (`COVID19`) |
| `VAX_MANU` | manufacturer: `JANSSEN`, `MODERNA`, `PFIZER\BIONTECH`, `UNKNOWN MANUFACTURER` |
| `VAX_LOT`, `VAX_DOSE_SERIES`, `VAX_ROUTE`, `VAX_SITE`, `VAX_NAME` | lot, dose number, route, site, name of the vaccine |
| `RECVDATE` | date the report was received |
| `STATE` | US state |
| `AGE_YRS`, `CAGE_YR`, `CAGE_MO` | age in years; calculated age in years and months |
| `SEX` | F, M, U (unknown) |
| `SYMPTOM_TEXT` | free text description of the event |
| `DIED`, `DATEDIED` | died (Y); date of death |
| `L_THREAT` | life-threatening illness (Y) |
| `ER_VISIT`, `ER_ED_VISIT`, `OFC_VISIT` | emergency room / office visit (Y) |
| `HOSPITAL`, `HOSPDAYS`, `X_STAY` | hospitalised (Y), days in hospital, prolonged hospitalisation (Y) |
| `DISABLE`, `BIRTH_DEFECT` | disability (Y), congenital anomaly (Y) |
| `RECOVD` | recovered: Y, N, U (unknown) |
| `VAX_DATE`, `ONSET_DATE`, `NUMDAYS` | date of vaccination, date of onset of the event, days between them |
| `TODAYS_DATE` | date the report form was completed |
| `LAB_DATA`, `OTHER_MEDS`, `CUR_ILL`, `HISTORY`, `PRIOR_VAX`, `ALLERGIES` | free text: laboratory data, other medications, illnesses at the time of vaccination, chronic conditions, prior vaccinations, allergies |
| `V_ADMINBY`, `V_FUNDBY` | type of facility that administered the vaccine; funding (not used after 2020) |
| `SPLTTYPE`, `FORM_VERS`, `RPT_DATE` | manufacturer report number, form version, report date (old form) |

Y/N variables are coded "Y" or empty.

## Variables built for the course

| Variable | Description |
|---|---|
| `time` | days from vaccination (`VAX_DATE`) to the onset of the life-threatening event (`ONSET_DATE`) if `Event` = 1; otherwise to the date of the report form (`TODAYS_DATE`), at which the observation is censored. Range 1-199 |
| `Event` | 1 = life-threatening adverse event (`L_THREAT` = Y), 0 = otherwise |
| `Event2` | 2 = life-threatening and died; 1 = life-threatening **or** died, but not both; 0 = neither. **Note:** the 811 reports with `Event2` = 1 and `Event` = 0 are deaths not flagged as life-threatening, and their `time` is the censoring time, not the time to death. The variable is not used in the labs |
| `Covid` | 1 = COVID-19 at the time of vaccination (from `CUR_ILL`, current illnesses) |

Variables added by `build_vaers()` (`data/processed/vaers_clean.rds`, not in
git): `manu` (factor: Janssen, Moderna, Pfizer-BioNTech, Unknown), `sex`,
`age_c` (<40, 40-64, 65+); the dates are converted to `Date`.
