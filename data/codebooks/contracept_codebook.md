# Contraceptive use dynamics in Indonesia (IDHS 1997)

**File:** `data/external/contracept.csv` (**not in the repository**).
33,278 records (six-month intervals), 11,745 episodes, 4,422 women.

**Source:** 1997 Indonesia Demographic and Health Survey (IDHS), The DHS
Program, <https://dhsprogram.com>. The file is a sub-sample of the data
analysed by Steele, Goldstein and Browne (2004), *A general multilevel
multistate competing risks model for event history data, with an
application to a study of contraceptive use dynamics*, Statistical
Modelling 4(2), 145-159. The DHS data are free but are distributed only by
The DHS Program after registration and approval of a short project
description, and they cannot be redistributed: request the Indonesia 1997
Standard DHS (individual recode with the contraceptive calendar) at
<https://dhsprogram.com/data/new-user-registration.cfm>, and see the
instructions in [`data/external/README.md`](../external/README.md).

**Construction** (appendix of Steele et al. 2004). Contraceptive histories
were collected retrospectively with a monthly calendar covering the six
years before the survey, for women married during the whole period who
had used contraception at some point. Each episode of use or non-use is
split into six-month intervals; each record is an interval.

| Variable | Description |
|---|---|
| `woman` | woman identifier |
| `episode` | episode number within woman |
| `dur` | six-month interval within the episode (1 = 0-5 months, 2 = 6-11, ...) |
| `dursq` | `dur` squared |
| `dur0_5`, `dur6_11`, `dur12_23`, `dur24_35`, `dur36` | dummies for the duration of the episode: 0-5, 6-11, 12-23, 24-35, 36+ months |
| `atrisk` | months at risk in the interval (exposure, 1-6) |
| `state` | origin state: 1 = use, 2 = non-use |
| `y` | outcome: 1 = no event; 2 = discontinuation (state 1) or start of use (state 2); 3 = switch to another method (state 1 only) |
| `m1`-`m4` | method used (state 1): pill/injectable, Norplant/IUD, other modern, traditional |
| `birth` | non-use episode following a live birth (state 2) |
| `age2`, `age3` | age 25-34, 35-49 (reference < 25; time-varying) |
| `educ2`, `educ3` | education: primary, secondary or higher (reference none) |
| `urban` | urban residence |
| `socio2`, `socio3` | socio-economic status: medium, high (reference low) |
| `rand` | uniform random number, constant within woman (to draw sub-samples) |

Outcome by state:

| state | y = 1 | y = 2 | y = 3 |
|---|---|---|---|
| 1 (use) | 18,657 | 1,279 | 927 |
| 2 (non-use) | 8,878 | 3,537 | 0 |

Variables added by `build_contracept()` (`data/processed/contracept_clean.rds`,
not in git): for the use intervals `disc`, `switch` (event indicators) and
`none` = `atrisk` - `disc` - `switch` (months without event); for the
non-use intervals `start`.
