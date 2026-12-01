# NLSY79 marriage durations: codebook of `divorce_NLSY.csv`

Raw file `data/raw/divorce_NLSY.csv`: **3,375 marriages** (rows) of **3,200
individuals** (`ID`), 35 variables. 175 individuals contribute two marriages.

**Source.** National Longitudinal Survey of Youth 1979 (NLSY79), a US panel
survey of individuals born in 1957-1964, first interviewed in 1979 and
followed until 2020 (U.S. Bureau of Labor Statistics). The event is the end of
the marriage by separation or divorce; widowhood is not an event.

**Status of the descriptions.** *Doc* = described in the course's data
description (where the variables have Italian names, given in the column
*Description name*); *Inferred* = not described there: the meaning is inferred
from the variable name, the NLSY79 codebook and the data, and should be
checked. Missing values are coded −99.

| Variable | Description | Values | Description name | Status |
|---|---|---|---|---|
| `ID` | Individual identifier; the same individual appears twice if remarried | 1-3296 | ID | Doc |
| `numint` | Number of intervals in the children's timing (`time1`-`time3`): number of children born after the marriage + 1 | 1, 2, 3 | | Inferred |
| `BIRTHYY` | Year of birth (two digits) | 57-64 | coorte | Doc |
| `FEMALE` | Sex | 1 female, 0 male | | Inferred |
| `BLACK` | Black | 1 yes, 0 no (reference: non-Black non-Hispanic) | | Inferred |
| `HISPANIC` | Hispanic | 1 yes, 0 no | | Inferred |
| `R0006500` | Highest grade completed by the mother (original NLSY79 reference number) | 0-20 years; −99 missing (152) | | Inferred |
| `MOTH_EDU` | Mother's education | 1 high (`R0006500` ≥ 13), 0 low (≤ 12 **or missing**) | istrMadre | Doc |
| `FATH_EDU` | Father's education | 1 high, 0 low | | Inferred |
| `CATHOLIC` | Catholic (reference: no religion) | 1 yes, 0 no | CATHOLIC | Doc |
| `PROTEST` | Protestant (reference: no religion) | 1 yes, 0 no | PROTEST | Doc |
| `OTH_REL` | Other religion (reference: no religion) | 1 yes, 0 no | OTH_REL | Doc |
| `INTACT` | Lived with both parents (intact family) at age 14 | 1 yes, 0 no | | Inferred |
| `R0216701` | Highest grade completed by the respondent in 1979 (original NLSY79 reference number) | 0-16 years | | Inferred |
| `ENROLLED` | Enrolled in school (1979) | 1 yes, 0 no | | Inferred |
| `RURAL` | Lived in a rural area (at age 14) | 1 yes, 0 no | | Inferred |
| `POVERTY` | Family in poverty (1979) | 1 yes, 0 no; −99 missing (212) | | Inferred |
| `PRESEX` | Premarital sex indicator | 1 yes, 0 no | | Inferred |
| `COHA` | Premarital cohabitation | 1 yes, 0 no | convivenza | Doc |
| `COHADUR` | Duration of premarital cohabitation (years); 0 if no cohabitation | 0-13.4 | | Inferred |
| `AGEMAR` | Age at marriage (years and decimals) | 14.8-53.3; **39 impossible values 82-23,483** | etamat | Doc |
| `AGE_DIFF` | Age difference between the spouses (years) | −64.2-34.8; corrupted in the same 39 rows as `AGEMAR` | | Inferred |
| `MAR2` | Marriage of order higher than the first | 1 yes, 0 no | secmatr | Doc |
| `SIBLINGS` | Number of siblings | 0-16 | numfrat | Doc |
| `PRECHLD` | Had a child before the marriage | 1 yes, 0 no | | Inferred |
| `PRECHLC` | Premarital child, second indicator (almost always with `PRECHLD` = 1; possibly a child with the same partner) | 1 yes, 0 no | | Inferred |
| `HEA_LIM` | Health limitations | 1 yes, 0 no | | Inferred |
| `CENSOR` | Censoring indicator of the marriage | 0 ended (separation/divorce), 1 censored | CENSOR | Doc |
| `MARDUR` | Marriage duration (years and decimals) | 0.46-22.6 | durmat | Doc |
| `time1` | End of the interval with 0 children, years since marriage: birth of the first child if `numint` ≥ 2, otherwise end of observation | 0-29.7 | timec1 | Doc (restructured) |
| `numkid1` | Number of children in the first interval | always 0 | | Inferred |
| `time2` | End of the interval with 1 child: birth of the second child if `numint` = 3, otherwise end of observation | −99 if `numint` = 1 | timec2 | Doc (restructured) |
| `numkid2` | Number of children in the second interval | 1; −99 if `numint` = 1 | | Inferred |
| `time3` | End of the interval with 2 children (end of observation) | −99 if `numint` < 3 | | Inferred |
| `numkid3` | Number of children in the third interval | 2; −99 if `numint` < 3 | | Inferred |

## Notes and known problems

- **Children's timing** (`numint`, `time1`-`time3`, `numkid1`-`numkid3`) is in
  counting-process format: the marriage is split into intervals with 0, 1 and
  2 children. The end of the last interval is **not** always `MARDUR`: for
  marriages that ended it is always later (often by about 0.49 years), so it
  probably refers to a different end date. When building a time-varying
  covariate with `tmerge`/`survSplit`, truncate the intervals at `MARDUR`;
  births after `MARDUR` happened after the end of the marriage. Only the first
  two births are recorded. The number of children in the data description
  (`numfigli`) is not in the file: it can be computed as the number of births
  before `MARDUR` (`nkids` in the processed data).
- **`AGEMAR` / `AGE_DIFF`**: 39 rows have an impossible age at marriage (from
  82 to 23,483 years) and a corrupted `AGE_DIFF`. They are set to missing in
  the processed data.
- **`MOTH_EDU`** is 0 also when the mother's education is missing
  (`R0006500` = −99, 152 rows).
- **`MAR2`** distinguishes first from higher-order marriages only; 256
  individuals appear only with a higher-order marriage (their first marriage
  is not in the data).
- The data description mentions birth years 50, 51, ...; in the file
  `BIRTHYY` ranges from 57 to 64.

## Processed data: `data/processed/nlsy_divorce_clean.rds`

Created by `analysis/01-nlsy-data/01-import.R` with `build_nlsy_divorce()`
(`R/clean_data.R`). All raw variables are kept with their names, −99 is
recoded to `NA` (`R0006500`, `POVERTY`, `time2`, `numkid2`, `time3`,
`numkid3`), impossible `AGEMAR` and `AGE_DIFF` are set to `NA`, and these
variables are added:

| Variable | Description |
|---|---|
| `event` | 1 marriage ended (separation/divorce), 0 censored (`1 - CENSOR`) |
| `BIRTY2` | two-year birth cohort: 1957-58, 1959-60, 1961-62, 1963-64 |
| `tchild1` | years from marriage to the birth of the first child (`NA` if none) |
| `tchild2` | years from marriage to the birth of the second child (`NA` if none) |
| `nkids` | number of children born during the marriage (before `MARDUR`): 0, 1, 2 |
