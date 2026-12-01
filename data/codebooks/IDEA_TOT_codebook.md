# IDEA Giovani survey (2004): codebook of `IDEA_TOT.csv`

English codebook of the raw data file `data/raw/IDEA_TOT.csv` (3083 respondents, 523 variables), translated from the original Italian questionnaire (`IDEA_questionnaire_it.pdf`, in this folder). The same information is in machine-readable form in `IDEA_TOT_codebook.csv`.

**Survey.** CATI survey carried out in the first half of 2004 on a national sample of young Italians born in 1966-70 and 1976-80 (Mazzuco, Mencarini and Rettaroli, 2006, *Demographic Research* 15(5)). The reference date of the interview is February 2004.

**Conventions.**

- *Q* is the question number in the questionnaire; an empty *Q* means the variable was added at data entry.
- *n* is the number of non-missing (non-empty) values (for a group of variables, from the first to the last of the group). Questions are asked only to the relevant sub-groups (see the section notes), so most variables are missing by design for the others.
- Dates of events are asked as year and month; when the respondent did not remember the year, the age at the event is recorded instead.
- Year 3000 means that the event did not happen (e.g. `annolasc`: never left home; `annofin`: job not ended).
- Value labels used by many variables are given once, in the table of value sets at the end; codes observed in the data that are not in the questionnaire are noted in the description.

**Contents.** [Survey design and identification](#survey-design-and-identification) · [Personal data](#personal-data) · [Education](#education) · [Work: current condition](#work-current-condition) · [Work: employed respondents (condprof = 1)](#work-employed-respondents-condprof--1) · [Work: respondents not employed (condprof > 1)](#work-respondents-not-employed-condprof--1) · [Income](#income) · [Leaving the parental home](#leaving-the-parental-home) · [Unions: case A, married respondents](#unions-case-a-married-respondents) · [Unions: case B, never-married respondents](#unions-case-b-never-married-respondents) · [Unions: case C, separated, divorced or widowed respondents](#unions-case-c-separated-divorced-or-widowed-respondents) · [Fertility](#fertility) · [Perceived advantages and disadvantages of leaving home: still at home](#perceived-advantages-and-disadvantages-of-leaving-home-still-at-home) · [Leaving home: those who have left](#leaving-home-those-who-have-left) · [Intentions](#intentions) · [Attitudes and religiosity](#attitudes-and-religiosity) · [Current family and family of origin](#current-family-and-family-of-origin) · [Sexuality](#sexuality) · [Value sets](#value-sets)


## Survey design and identification

Variables added at data entry; not in the questionnaire.

| Variable | Q | Description | Values | n |
|---|---|---|---|---|
| `keystrng` |  | Record key (municipality code + interview number) | free text | 3083 |
| `numint` |  | Interview number | number | 3083 |
| `num_int2` |  | Interview number (second version) | number | 3083 |
| `login` |  | Interviewer login | free text | 3083 |
| `id_inter` |  | Interviewer identifier | number | 3083 |
| `durata` |  | Interview duration (hh:mm:ss) | free text | 3083 |
| `oggi` |  | Reference date of the interview (SPSS date: seconds since 14 Oct 1582; February 2004 for everybody) | number | 3083 |
| `cleta` |  | Birth cohort (sampling cohort) | 1 Born 1976-80 (aged 23-27); 2 Born 1966-70 (aged 33-37) | 3083 |
| `rip_geo` |  | Geographical area of residence | [AREA5](#area5) | 3083 |
| `rip_geo1` |  | Sampling stratum: area x size of municipality (codes 5-8 are large cities such as Milan, Rome, Naples) | [STRAT](#strat) | 3083 |
| `cod_reg` |  | Region of residence (ISTAT code, 1 Piemonte ... 20 Sardegna) | number | 3083 |
| `cod_prov` |  | Province of residence (ISTAT code) | number | 3083 |
| `cod_com` |  | Municipality of residence (ISTAT code) | number | 3083 |
| `nome_com` |  | Municipality of residence (name) | free text | 3083 |
| `capoluo` |  | Municipality of residence is a provincial capital | 1 Provincial capital; 0 Other municipality | 3083 |
| `popres` |  | Resident population of the municipality | number | 3083 |

## Personal data

Questions 1-9.

| Variable | Q | Description | Values | n |
|---|---|---|---|---|
| `sesso` | 1 | Sex | 1 Male; 2 Female | 3083 |
| `datanasc` | 2 | Date of birth (DDMMYYYY, stored as a number) | number | 3083 |
| `day1` |  | Day of birth (from datanasc) | number | 3083 |
| `mo1` |  | Month of birth (from datanasc) | 1-12 (month) | 3083 |
| `yr1` |  | Year of birth (from datanasc) | year (4 digits) | 3083 |
| `nascita` |  | Date of birth (SPSS date) | number | 3083 |
| `compiuti` |  | Age at the interview (years, with decimals) | number | 3083 |
| `italeste` | 2a | Born in Italy or abroad | 1 Italy; 2 Abroad | 3083 |
| `natoprov` | 3 | Italian province of birth | free text | 2956 |
| `comuprov` | 3bis | Municipality of birth is a provincial capital | 1 Yes; 2 No | 2956 |
| `natostat` | 3a | Foreign country of birth | free text | 127 |
| `statociv` | 4 | Current marital status | [MARST](#marst) | 3083 |
| `staciv1` |  | Marital status in two classes (from statociv) | [MAR2](#mar2) | 3083 |
| `compfam` | 5 | Number of household members, respondent included | number | 3083 |
| `chiabi00-chiabi11` | 9 | Who the respondent lives with (one variable per mentioned member, up to 12) | [LIVWITH](#livwith) | 3079-0 |
| `specpare` | 9_1 | Other relatives lived with: specify | free text | 14 |
| `specper` | 9_2 | Other persons lived with: specify | free text | 7 |

## Education

Questions 10-14.

| Variable | Q | Description | Values | n |
|---|---|---|---|---|
| `livistr` | 10 | Highest educational qualification | [EDU7](#edu7) | 3083 |
| `studio` | 11 | Currently studying | 1 Yes; 2 No | 3083 |
| `etastud` | 12 | Age at the end of studies | age in years | 2352 |
| `freqcors` | 13 | Current course of study | [STUDY](#study) | 727 |
| `freqlau` | 14 | To attend university / post-graduate course the respondent | [COMMUTE](#commute) | 632 |

## Work: current condition

Question 15.

| Variable | Q | Description | Values | n |
|---|---|---|---|---|
| `condprof` | 15 | Current labour-market condition | [LABST](#labst) | 3082 |

## Work: employed respondents (condprof = 1)

Questions 16-44. Current job (suffix 0) and, if the current job is not the first one, first job.

| Variable | Q | Description | Values | n |
|---|---|---|---|---|
| `lavoro0` | 16 | Current job: type | [JOB](#job) | 2060 |
| `lavdip0` | 17 | Current job: position as employee | [EMP](#emp) | 1630 |
| `specdip0` | 17_1 | Current job: other employee, specify | free text | 40 |
| `lavauto0` | 18 | Current job: type of self-employment | [SELF](#self) | 407 |
| `specaut0` | 18_1 | Current job: other self-employed, specify | free text | 14 |
| `contrat0` | 19 | Current job: type of contract | [CONTR](#contr) | 1651 |
| `abitilav` | 20 | During work periods the respondent | [COMMUTE](#commute) | 2059 |
| `orelav` | 21 | Hours worked in the last week | number | 2044 |
| `tipoora` | 22 | Working hours | 1 Fixed; 2 Flexible | 2059 |
| `attanno` | 23 | Current job: start year (if not remembered: atteta) | year (4 digits) | 2030 |
| `attmese` | 24 | Current job: start month | 1-12 (month) | 1832 |
| `atteta` | 25 | Current job: age at start | age in years | 27 |
| `primola0` | 26 | Current job is the first job (excluding small jobs during studies) | 1 Yes; 2 No | 2058 |
| `primola1` | 27 | First job: type | [JOB](#job) | 917 |
| `prlavdi0` | 28 | First job: position as employee | [EMP](#emp) | 841 |
| `specdip1` | 28_1 | First job: other employee, specify | free text | 25 |
| `prlavau0` | 29 | First job: type of self-employment | [SELF](#self) | 65 |
| `specaut1` | 29_1 | First job: other self-employed, specify | free text | 8 |
| `contrpa0` | 30 | First job: type of contract | [CONTR](#contr) | 837 |
| `inizann0` | 31 | First job: start year (if not remembered: inizeta0) | year (4 digits) | 836 |
| `inizmes0` | 32 | First job: start month | 1-12 (month) | 651 |
| `inizeta0` | 33 | First job: age at start | age in years | 73 |
| `fineann0` | 34 | First job: end year (if not remembered: fineeta0) | year (4 digits) | 835 |
| `finemes0` | 35 | First job: end month | 1-12 (month) | 686 |
| `fineeta0` | 36 | First job: age at end | age in years | 62 |
| `motfine0` | 37 | Why the first job ended | 1 End of contract; 2 Dismissed / firm closed; 3 Left the job | 912 |
| `motlasc0` | 38 | Why the respondent left the first job | [LEFTJOB](#leftjob) | 673 |
| `cercalav` | 39 | Currently looking for a new job | 1 Yes; 2 No | 2060 |
| `trasdimo` | 40 | Willing to move permanently to improve own job | [MOVE](#move) | 2010 |
| `stablav` | 41_1 | Satisfaction with job stability | [SAT](#sat) | 2048 |
| `remune` | 41_2 | Satisfaction with earnings | [SAT](#sat) | 2041 |
| `flessib` | 41_3 | Satisfaction with flexibility of working hours | [SAT](#sat) | 2048 |
| `adeguato` | 41_4 | Satisfaction with match between job and education/skills | [SAT](#sat) | 2044 |
| `soddlav` | 42 | Overall job satisfaction | [SAT](#sat) | 2056 |
| `soddfin` | 43 | Satisfaction with financial situation | [SAT](#sat) | 2050 |
| `soddabit` | 44 | Satisfaction with housing situation | [SAT](#sat) | 2057 |

## Work: respondents not employed (condprof > 1)

Questions 45-74. First job (suffix 1) and job held in the last 12 months.

| Variable | Q | Description | Values | n |
|---|---|---|---|---|
| `lavpass` | 45 | Has ever worked (excluding small jobs during studies) | 1 Yes; 2 No | 904 |
| `primola2` | 46 | First job: type | [JOB](#job) | 434 |
| `prlavdi1` | 47 | First job: position as employee | [EMP](#emp) | 397 |
| `specdip2` | 47_1 | First job: other employee, specify (the questionnaire wrongly labels it prlavdi1) | free text | 14 |
| `prlavau1` | 48 | First job: type of self-employment | [SELF](#self) | 32 |
| `specaut2` | 48_1 | First job: other self-employed, specify | free text | 2 |
| `contrpa1` | 49 | First job: type of contract | [CONTR](#contr) | 398 |
| `inizann1` | 50 | First job: start year (if not remembered: inizeta1) | year (4 digits) | 384 |
| `inizmes1` | 51 | First job: start month | 1-12 (month) | 301 |
| `inizeta1` | 52 | First job: age at start | age in years | 45 |
| `fineann1` | 53 | First job: end year (if not remembered: fineeta1) | year (4 digits) | 381 |
| `finemes1` | 54 | First job: end month | 1-12 (month) | 310 |
| `fineeta1` | 55 | First job: age at end | age in years | 40 |
| `motfine1` | 56 | Why the first job ended | 1 End of contract; 2 Dismissed / firm closed; 3 Left the job | 430 |
| `motlasc1` | 57 | Why the respondent left the first job | [LEFTJOB](#leftjob) | 259 |
| `recelav` | 58 | Worked in the last 12 months | 1 Yes; 2 No | 434 |
| `nolav` | 59 | Months since last worked | number | 240 |
| `primlav` | 60 | The job of the last 12 months was the first job | 1 Yes; 2 No | 186 |
| `lavoro1` | 61 | Job of the last 12 months: type | [JOB](#job) | 146 |
| `lavdip1` | 62 | Job of the last 12 months: position as employee | [EMP](#emp) | 121 |
| `specdip3` | 62_1 | Job of the last 12 months: other employee, specify | free text | 7 |
| `lavauto1` | 63 | Job of the last 12 months: type of self-employment | [SELF](#self) | 19 |
| `specaut3` | 63_1 | Job of the last 12 months: other self-employed, specify | free text | 3 |
| `contrat1` | 64 | Job of the last 12 months: type of contract | [CONTR](#contr) | 126 |
| `oresett` | 65 | Job of the last 12 months: usual weekly hours | number | 143 |
| `oratip` | 66 | Job of the last 12 months: working hours | 1 Fixed; 2 Flexible | 145 |
| `annoiniz` | 67 | Job of the last 12 months: start year (if not remembered: etainiz) | year (4 digits) | 142 |
| `meseiniz` | 68 | Job of the last 12 months: start month | 1-12 (month) | 133 |
| `etainiz` | 69 | Job of the last 12 months: age at start | age in years | 3 |
| `annofin` | 70 | Job of the last 12 months: end year (if not remembered: etadis) | year (4 digits); 3000 = has not ended / never happened | 136 |
| `mesedis` | 71 | Job of the last 12 months: end month | 1-12 (month) | 111 |
| `etadis` | 72 | Job of the last 12 months: age at end | age in years | 6 |
| `cercadis` | 73 | Currently looking for a job | 1 Yes; 2 No | 902 |
| `dimcamb` | 74 | Willing to move permanently to improve own job | [MOVE](#move) | 996 |

## Income

Questions 75-80. Amounts in euros, average of the last six months.

| Variable | Q | Description | Values | n |
|---|---|---|---|---|
| `guadames` | 75 | Employed: average monthly net earnings | [INC](#inc) | 1988 |
| `gualavsa` | 76 | Not employed: average monthly earnings from any paid work (odd jobs, baby-sitting, tutoring) | [INC](#inc) | 1008 |
| `guadaren` | 77 | Monthly income from other sources (rents, annuities) | [INC](#inc) | 3060 |
| `aiutgeni` | 78 | Receives economic help from relatives or partner for personal expenses | [HELP](#help) | 3079 |
| `gensold` | 79 | Amount of help received per month | [INC4](#inc4) | 936 |
| `soldigen` | 80 | Money given per month to parents or other relatives | [INC4N](#inc4n) | 2566 |

## Leaving the parental home

Questions 81-94. First and last exit from the parental home (more than six months, military/civil service excluded).

| Variable | Q | Description | Values | n |
|---|---|---|---|---|
| `lasccasa` | 81 | Has left the parental home (asked only to those currently living with a parent) | 1 Yes; 2 No | 1343 |
| `annolasc` | 82 | First exit: year (if not remembered: etalasc; 3000 = never left) | year (4 digits); 3000 = has not ended / never happened | 1939 |
| `meselasc` | 83 | First exit: month | 1-12 (month) | 1738 |
| `etalasc` | 84 | First exit: age | age in years | 73 |
| `motlasc2` | 85 | First exit: reason | [LEAVE](#leave) | 1983 |
| `ritogeni` | 86 | Has returned to live with parents for more than six months | [RETURN](#return) | 1984 |
| `motrito` | 87 | Last return: reason | [WHYRET](#whyret) | 421 |
| `annorito` | 88 | Last return: year (if not remembered: etarito) | year (4 digits) | 392 |
| `meserito` | 89 | Last return: month | 1-12 (month) | 323 |
| `etarito` | 90 | Last return: age | age in years | 20 |
| `anvivgen` | 91 | Last exit: year (if not remembered: etvivgen) | year (4 digits) | 174 |
| `mevivgen` | 92 | Last exit: month | 1-12 (month) | 157 |
| `etvivgen` | 93 | Last exit: age | age in years | 5 |
| `motvivge` | 94 | Last exit: reason | [LEAVE7](#leave7) | 222 |

## Unions: case A, married respondents

Questions 95-133.

| Variable | Q | Description | Values | n |
|---|---|---|---|---|
| `annomatr` | 95 | Marriage: year (if not remembered: etamatr) | year (4 digits) | 1342 |
| `mesematr` | 96 | Marriage: month | 1-12 (month) | 1334 |
| `etamatr` | 97 | Marriage: age | age in years | 1 |
| `annoconi` | 98 | Spouse: year of birth (if not remembered: etaconiu) | year (4 digits) | 1326 |
| `meseconi` | 99 | Spouse: month of birth | 1-12 (month) | 1296 |
| `etaconiu` | 100 | Spouse: age | age in years | 6 |
| `titconiu` | 101 | Spouse: educational qualification | [EDU7](#edu7) | 1337 |
| `condconi` | 102 | Spouse: labour-market condition | [LABST](#labst) | 1337 |
| `lavoro2` | 103 | Spouse: type of job | [JOB](#job) | 1085 |
| `lavdip2` | 104 | Spouse: position as employee | [EMP](#emp) | 782 |
| `specdip4` | 104_1 | Spouse: other employee, specify | free text | 10 |
| `lavauto2` | 105 | Spouse: type of self-employment | [SELF](#self) | 296 |
| `specaut4` | 105_1 | Spouse: other self-employed, specify | free text | 2 |
| `contrat2` | 106 | Spouse: type of contract | [CONTR](#contr) | 776 |
| `annosent` | 107 | Relationship with spouse: start year (if not remembered: etasent) | year (4 digits) | 1289 |
| `mesesent` | 108 | Relationship with spouse: start month | 1-12 (month) | 1080 |
| `etasent` | 109 | Relationship with spouse: age at start | age in years | 34 |
| `statopat` | 110 | Marital status of the spouse at the start of the relationship | [MARST](#marst) | 1344 |
| `convcon` | 111 | Cohabited with the spouse before marriage | 1 Yes; 2 No | 1343 |
| `annoconv` | 112 | Premarital cohabitation: start year (if not remembered: etaconv) | year (4 digits) | 197 |
| `meseconv` | 113 | Premarital cohabitation: start month | 1-12 (month) | 167 |
| `etaconv` | 114 | Premarital cohabitation: age at start | age in years | 2 |
| `espmatr` | 115 | Has had previous marriages that ended | 1 Yes; 2 No | 1344 |
| `inizann2` | 116 | First marriage: year (if not remembered: inizeta2) | year (4 digits) | 8 |
| `inizmes2` | 117 | First marriage: month | 1-12 (month) | 8 |
| `inizeta2` | 118 | First marriage: age | age in years | 1 |
| `fineann2` | 119 | End of first marriage (legal separation): year | year (4 digits) | 9 |
| `finemes2` | 120 | End of first marriage: month | 1-12 (month) | 6 |
| `fineeta2` | 121 | End of first marriage: age | age in years | 1 |
| `preccoa0` | 122 | First marriage preceded by cohabitation with the same partner | 1 Yes; 2 No | 10 |
| `mesicoa0` | 123 | Duration of that cohabitation (months) | number | 1 |
| `espconv` | 124 | Has had cohabitations that ended without marriage | 1 No; 2 Yes | 1344 |
| `convian0` | 125 | First cohabitation ended without marriage: start year | year (4 digits) | 26 |
| `convime0` | 126 | First cohabitation ended without marriage: start month | 1-12 (month) | 17 |
| `conviet0` | 127 | First cohabitation ended without marriage: age at start | age in years | 8 |
| `finacon0` | 128 | First cohabitation ended without marriage: end year | year (4 digits) | 25 |
| `finmcon0` | 129 | First cohabitation ended without marriage: end month | 1-12 (month) | 14 |
| `finecon0` | 130 | First cohabitation ended without marriage: age at end | age in years | 7 |
| `relsenti` | 131 | Has had significant relationships (more than one year, without cohabitation) | 1 No; 2 Yes | 1339 |
| `quanrel` | 132 | Number of such relationships | number | 430 |
| `etarel` | 133 | Age at the first such relationship | age in years | 425 |

## Unions: case B, never-married respondents

Questions 134-155.

| Variable | Q | Description | Values | n |
|---|---|---|---|---|
| `relapart` | 134 | Has a stable relationship with a partner | 1 Yes; 2 No | 1549 |
| `annapar0` | 135 | Partner: year of birth (if not remembered: etapart0) | year (4 digits) | 940 |
| `menapar0` | 136 | Partner: month of birth | 1-12 (month) | 917 |
| `etapart0` | 137 | Partner: age | age in years | 10 |
| `titpart0` | 138 | Partner: educational qualification | [EDU7](#edu7) | 945 |
| `condpar0` | 139 | Partner: labour-market condition | [LABST](#labst) | 957 |
| `lavoro3` | 140 | Partner: type of job | [JOB](#job) | 602 |
| `lavdip3` | 141 | Partner: position as employee | [EMP](#emp) | 467 |
| `specdip5` | 141_1 | Partner: other employee, specify | free text | 9 |
| `lavauto3` | 142 | Partner: type of self-employment | [SELF](#self) | 120 |
| `specaut5` | 142_1 | Partner: other self-employed, specify | free text | 4 |
| `contrat3` | 143 | Partner: type of contract | [CONTR](#contr) | 425 |
| `annopar0` | 144 | Relationship: start year (if not remembered: etpart0) | year (4 digits) | 942 |
| `mesepar0` | 145 | Relationship: start month | 1-12 (month) | 870 |
| `etpart0` | 146 | Relationship: age at start | age in years | 8 |
| `statpat0` | 147 | Marital status of the partner at the start of the relationship | [MARST](#marst) | 955 |
| `convpart` | 148 | Currently cohabiting with the partner | 1 Yes; 2 No | 960 |
| `anconvpa` | 149 | Cohabitation: start year (if not remembered: etconvpa) | year (4 digits) | 129 |
| `meconvpa` | 150 | Cohabitation: start month | 1-12 (month) | 118 |
| `etconvpa` | 151 | Cohabitation: age at start | age in years | 2 |
| `espnubi` | 152 | Has had cohabitations that ended without marriage | 1 No; 2 Yes | 1671 |
| `convian1` |  | First cohabitation ended without marriage: start year (missing page of the questionnaire, same as Q125) | year (4 digits) | 131 |
| `convime1` |  | First cohabitation ended without marriage: start month (as Q126) | 1-12 (month) | 100 |
| `conviet1` |  | First cohabitation ended without marriage: age at start (as Q127) | age in years | 6 |
| `finacon1` |  | First cohabitation ended without marriage: end year (as Q128) | year (4 digits) | 130 |
| `finmcon1` |  | First cohabitation ended without marriage: end month (as Q129) | 1-12 (month) | 108 |
| `finecon1` |  | First cohabitation ended without marriage: age at end (as Q130) | age in years | 8 |
| `relcel` | 153 | Has had significant relationships (more than one year, without cohabitation) | 1 No; 2 Yes | 1669 |
| `quancel` | 154 | Number of such relationships | number | 872 |
| `etacel` | 155 | Age at the first such relationship | age in years | 858 |

## Unions: case C, separated, divorced or widowed respondents

Questions 156-190.

| Variable | Q | Description | Values | n |
|---|---|---|---|---|
| `relasepa` | 156 | Has a stable relationship with a partner | 1 Yes; 2 No | 59 |
| `annapar1` | 157 | Partner: year of birth (if not remembered: etapart1) | year (4 digits) | 31 |
| `menapar1` | 158 | Partner: month of birth | 1-12 (month) | 31 |
| `etapart1` | 159 | Partner: age | age in years | 0 |
| `titpart1` | 160 | Partner: educational qualification | [EDU7](#edu7) | 32 |
| `condpar1` | 161 | Partner: labour-market condition | [LABST](#labst) | 32 |
| `lavoro4` | 162 | Partner: type of job | [JOB](#job) | 28 |
| `lavdip4` | 163 | Partner: position as employee | [EMP](#emp) | 23 |
| `specdip6` | 163_1 | Partner: other employee, specify | free text | 0 |
| `lavauto4` | 164 | Partner: type of self-employment | [SELF](#self) | 4 |
| `specaut6` | 164_1 | Partner: other self-employed, specify | free text | 0 |
| `contrat4` | 164bis | Partner: type of contract | [CONTR](#contr) | 22 |
| `annopar1` | 165 | Relationship: start year (if not remembered: etpart1) | year (4 digits) | 29 |
| `mesepar1` | 166 | Relationship: start month | 1-12 (month) | 24 |
| `etpart1` | 167 | Relationship: age at start | age in years | 0 |
| `statpat1` | 168 | Marital status of the partner at the start of the relationship | [MARST](#marst) | 31 |
| `inizann3` | 169 | First marriage: year (if not remembered: inizeta3) | year (4 digits) | 31 |
| `inizmes3` | 170 | First marriage: month | 1-12 (month) | 31 |
| `inizeta3` | 171 | First marriage: age | age in years | 0 |
| `fineann3` | 172 | End of first marriage (legal separation): year | year (4 digits) | 31 |
| `finemes3` | 173 | End of first marriage: month | 1-12 (month) | 28 |
| `fineeta3` | 174 | End of first marriage: age | age in years | 0 |
| `preccoa1` | 175 | First marriage preceded by cohabitation with the same partner | 1 Yes; 2 No | 32 |
| `mesicoa1` | 176 | Duration of that cohabitation (months) | number | 5 |
| `convsepa` | 177 | Currently cohabiting with the partner | 1 Yes; 2 No | 32 |
| `anconvse` | 178 | Cohabitation: start year (if not remembered: etconvse) | year (4 digits) | 10 |
| `meconvse` | 179 | Cohabitation: start month | 1-12 (month) | 8 |
| `etconvse` | 180 | Cohabitation: age at start | age in years | 0 |
| `espsepa` | 181 | Has had cohabitations that ended without marriage | 1 No; 2 Yes | 66 |
| `convian2` | 182 | First cohabitation ended without marriage: start year | year (4 digits) | 7 |
| `convime2` | 183 | First cohabitation ended without marriage: start month | 1-12 (month) | 6 |
| `conviet2` | 184 | First cohabitation ended without marriage: age at start | age in years | 0 |
| `finacon2` | 185 | First cohabitation ended without marriage: end year | year (4 digits) | 7 |
| `finmcon2` | 186 | First cohabitation ended without marriage: end month | 1-12 (month) | 7 |
| `finecon2` | 187 | First cohabitation ended without marriage: age at end | age in years | 0 |
| `relsepa` | 188 | Has had significant relationships (more than one year, without cohabitation) | 1 No; 2 Yes | 66 |
| `quansepa` | 189 | Number of such relationships | number | 34 |
| `etasepa` | 190 | Age at the first such relationship | age in years | 33 |

## Fertility

Questions 191-196.

| Variable | Q | Description | Values | n |
|---|---|---|---|---|
| `aspfigl` | 191 | Currently expecting a child | 1 Yes; 2 No | 3082 |
| `quanfigl` | 192 | Number of own living children | number | 3083 |
| `mesefig0-mesefig9` | 193 | Month of birth of the 1st, ..., 10th child | 1-12 (month) | 1201-0 |
| `annonas0-annonas9` | 194 | Year of birth of the 1st, ..., 10th child | year (4 digits) | 1213-0 |
| `altrfigl` | 195 | Has other children (adopted, foster, partner's) | 1 No; 2 Yes | 2303 |
| `quanti` | 196 | Number of such children | number | 34 |

## Perceived advantages and disadvantages of leaving home: still at home

Questions 197-204, asked to respondents still living in the family of origin.

| Variable | Q | Description | Values | n |
|---|---|---|---|---|
| `oppocasa` | 197_1 | Leaving home would be an advantage: making decisions on one's own | 1 Yes; 2 No | 1308 |
| `nocontr` | 197_2 | Leaving home would be an advantage: no longer being controlled | 1 Yes; 2 No | 1321 |
| `dovfam` | 197_3 | Leaving home would be an advantage: fewer duties towards the family | 1 Yes; 2 No | 1320 |
| `liti` | 197_4 | Leaving home would be an advantage: no more quarrels | 1 Yes; 2 No | 1335 |
| `stapart` | 197_5 | Leaving home would be an advantage: being with the partner | 1 Yes; 2 No | 1303 |
| `prova` | 197_6 | Leaving home would be an advantage: putting oneself to the test | 1 Yes; 2 No | 1328 |
| `pesofam` | 197_7 | Leaving home would be an advantage: no longer feeling a burden for the family | 1 Yes; 2 No | 1332 |
| `diffcasa` | 198_1 | Leaving home would be a disadvantage: having to pay attention to money matters | 1 Yes; 2 No | 1332 |
| `lavdome` | 198_2 | Leaving home would be a disadvantage: doing housework | 1 Yes; 2 No | 1341 |
| `mancaaff` | 198_3 | Leaving home would be a disadvantage: missing parents' and siblings' affection | 1 Yes; 2 No | 1326 |
| `decsolo` | 198_4 | Leaving home would be a disadvantage: making decisions on one's own | 1 Yes; 2 No | 1331 |
| `templib` | 198_5 | Leaving home would be a disadvantage: giving up part of one's free time | 1 Yes; 2 No | 1337 |
| `sostfam` | 198_6 | Leaving home would be a disadvantage: still having to give money or care to parents | 1 Yes; 2 No | 1332 |
| `soligen` | 198_7 | Leaving home would be a disadvantage: leaving parents alone | 1 Yes; 2 No | 1326 |
| `solostud` | 199_1 | Importance for living alone: having completed education | [IMP](#imp) | 1313 |
| `solomant` | 199_2 | Importance for living alone: having a job that pays one's living | [IMP](#imp) | 1336 |
| `soloinde` | 199_3 | Importance for living alone: having a permanent job | [IMP](#imp) | 1336 |
| `soloabi` | 199_4 | Importance for living alone: having found suitable housing | [IMP](#imp) | 1334 |
| `solopart` | 199_5 | Importance for living alone: having found the right partner | [IMP](#imp) | 1329 |
| `convstud` | 199bis_1 | Importance for cohabiting: having completed education | [IMP](#imp) | 1312 |
| `convmant` | 199bis_2 | Importance for cohabiting: having a job that pays one's living | [IMP](#imp) | 1329 |
| `convinde` | 199bis_3 | Importance for cohabiting: having a permanent job | [IMP](#imp) | 1323 |
| `convabi` | 199bis_4 | Importance for cohabiting: having found suitable housing | [IMP](#imp) | 1330 |
| `conpart` | 199bis_5 | Importance for cohabiting: having found the right partner | [IMP](#imp) | 1329 |
| `sposstud` | 200_1 | Importance for marrying: having completed education | [IMP](#imp) | 1314 |
| `sposmant` | 200_2 | Importance for marrying: having a job that pays one's living | [IMP](#imp) | 1328 |
| `sposinde` | 200_3 | Importance for marrying: having a permanent job | [IMP](#imp) | 1325 |
| `sposabi` | 200_4 | Importance for marrying: having found suitable housing | [IMP](#imp) | 1328 |
| `spospart` | 200_5 | Importance for marrying: having found the right partner | [IMP](#imp) | 1329 |
| `reddnoca` | 201 | Minimum monthly income needed to live on one's own | [INCMIN](#incmin) | 1329 |
| `parlvia` | 202 | Has the family ever discussed the respondent leaving home | 1 Yes; 2 No | 1342 |
| `chiiniz` | 203 | Who started the discussion | [WHO](#who) | 745 |
| `opincasa` | 204 | How the parents feel about the respondent still living at home | 1 A problem; 2 A normal fact; 3 A pleasure | 1333 |

## Leaving home: those who have left

Questions 205-213.

| Variable | Q | Description | Values | n |
|---|---|---|---|---|
| `oppsolo` | 205_1 | Leaving home was an advantage: making decisions on one's own | 1 Yes; 2 No | 1682 |
| `noncontr` | 205_2 | Leaving home was an advantage: no longer being controlled | 1 Yes; 2 No | 1679 |
| `dovefam` | 205_3 | Leaving home was an advantage: fewer duties towards the family | 1 Yes; 2 No | 1681 |
| `litidisc` | 205_4 | Leaving home was an advantage: no more quarrels | 1 Yes; 2 No | 1687 |
| `starpart` | 205_5 | Leaving home was an advantage: being with the partner | 1 Yes; 2 No | 1686 |
| `metprova` | 205_6 | Leaving home was an advantage: putting oneself to the test | 1 Yes; 2 No | 1696 |
| `pesofami` | 205_7 | Leaving home was an advantage: no longer feeling a burden for the family | 1 Yes; 2 No | 1685 |
| `diffsolo` | 206_1 | Leaving home was a disadvantage: having to pay attention to money matters | 1 Yes; 2 No | 1690 |
| `lavodome` | 206_2 | Leaving home was a disadvantage: doing housework | 1 Yes; 2 No | 1700 |
| `mancaff` | 206_3 | Leaving home was a disadvantage: missing parents' and siblings' affection | 1 Yes; 2 No | 1694 |
| `decisolo` | 206_4 | Leaving home was a disadvantage: making decisions on one's own | 1 Yes; 2 No | 1694 |
| `tempolib` | 206_5 | Leaving home was a disadvantage: giving up part of one's free time | 1 Yes; 2 No | 1695 |
| `sostfami` | 206_6 | Leaving home was a disadvantage: still having to give money or care to parents | 1 Yes; 2 No | 1692 |
| `soligeni` | 206_7 | Leaving home was a disadvantage: leaving parents alone | 1 Yes; 2 No | 1683 |
| `aiutcasa` | 207_1 | When the respondent left home, parents helped to get a house | 1 Yes; 2 No | 1700 |
| `ecoreg` | 207_2 | When the respondent left home, parents gave regular economic help | 1 Yes; 2 No | 1701 |
| `ecoocc` | 207_3 | When the respondent left home, parents gave occasional economic help | 1 Yes; 2 No | 1701 |
| `aiutfacc` | 207_4 | When the respondent left home, parents helped with everyday chores | 1 Yes; 2 No | 1702 |
| `aiutfigl` | 207_5 | When the respondent left home, parents helped with childcare | 1 Yes; 2 No | 1658 |
| `consig` | 207_6 | When the respondent left home, parents gave advice, moral support | 1 Yes; 2 No | 1701 |
| `distgeni` | 208 | Distance between own dwelling and parents' dwelling | [DIST](#dist) | 1702 |
| `genicomu` | 209 | Distance from parents, if in another municipality | 1 Less than 16 km; 2 16 to 50 km; 3 More than 50 km | 590 |
| `distconi` | 210 | Distance between own dwelling and the partner's parents' dwelling | [DIST](#dist) | 1534 |
| `conicomu` | 211 | Distance from the partner's parents, if in another municipality | 1 Less than 16 km; 2 16 to 50 km; 3 More than 50 km | 546 |
| `genieco` | 212_1 | Received in the last month from own parents: economic help | 1 Yes; 2 No | 1469 |
| `genibam` | 212_2 | Received in the last month from own parents: childcare | 1 Yes; 2 No | 1449 |
| `genidome` | 212_3 | Received in the last month from own parents: help with housework | 1 Yes; 2 No | 1472 |
| `geniburo` | 212_4 | Received in the last month from own parents: help with paperwork (post office, bank) | 1 Yes; 2 No | 1471 |
| `geniext` | 212_5 | Received in the last month from own parents: help with work outside the home | 1 Yes; 2 No | 1472 |
| `parteco` | 213_1 | Received in the last month from partner's parents: economic help | 1 Yes; 2 No | 1462 |
| `partbam` | 213_2 | Received in the last month from partner's parents: childcare | 1 Yes; 2 No | 1441 |
| `partdome` | 213_3 | Received in the last month from partner's parents: help with housework | 1 Yes; 2 No | 1464 |
| `partburo` | 213_4 | Received in the last month from partner's parents: help with paperwork (post office, bank) | 1 Yes; 2 No | 1463 |
| `partext` | 213_5 | Received in the last month from partner's parents: help with work outside the home | 1 Yes; 2 No | 1463 |

## Intentions

Questions 214-228, asked depending on the current union status.

| Variable | Q | Description | Values | n |
|---|---|---|---|---|
| `prevspos` | 214 | Expects to marry in the next 3 years (unmarried with a partner) | [LIKELY](#likely) | 950 |
| `migllav` | 215_1 | Decision to marry depends on improvements in work | 1 Not at all; 2 A little; 3 Much; 4 Very much | 700 |
| `miglecon` | 215_2 | Decision to marry depends on improvements in the economic situation | 1 Not at all; 2 A little; 3 Much; 4 Very much | 700 |
| `miglabit` | 215_3 | Decision to marry depends on finding suitable housing | 1 Not at all; 2 A little; 3 Much; 4 Very much | 700 |
| `miglrapp` | 215_4 | Decision to marry depends on consolidating the relationship | 1 Not at all; 2 A little; 3 Much; 4 Very much | 701 |
| `partspos` | 216 | Partner thinks you should marry in the next 3 years | 1 Yes; 2 Thinks so; 3 Thinks not; 4 No | 945 |
| `sposcasa` | 217_1 | If the respondent married, parents would help to get a house | 1 Thinks so; 2 Thinks not | 955 |
| `sposrego` | 217_2 | If the respondent married, parents would give regular economic help | 1 Thinks so; 2 Thinks not | 949 |
| `sposocca` | 217_3 | If the respondent married, parents would give occasional economic help | 1 Thinks so; 2 Thinks not | 965 |
| `sposfacc` | 217_4 | If the respondent married, parents would help with everyday chores | 1 Thinks so; 2 Thinks not | 960 |
| `sposfigl` | 217_5 | If the respondent married, parents would help with childcare | 1 Thinks so; 2 Thinks not | 970 |
| `prevconv` | 218 | Expects to start cohabiting in the next 3 years (neither married nor cohabiting, with a partner) | [LIKELY](#likely) | 814 |
| `migecopa` | 219_1 | Decision to cohabit depends on improvements in work (questionnaire wording; the variable names of 219_1 and 219_2 suggest the two items may be swapped) | 1 Not at all; 2 A little; 3 Much; 4 Very much | 455 |
| `miglavpa` | 219_2 | Decision to cohabit depends on improvements in the economic situation (see migecopa) | 1 Not at all; 2 A little; 3 Much; 4 Very much | 454 |
| `migabipa` | 219_3 | Decision to cohabit depends on finding suitable housing | 1 Not at all; 2 A little; 3 Much; 4 Very much | 454 |
| `migrappa` | 219_4 | Decision to cohabit depends on consolidating the relationship | 1 Not at all; 2 A little; 3 Much; 4 Very much | 452 |
| `partconv` | 220 | Partner thinks you should cohabit in the next 3 years | 1 Yes; 2 Thinks so; 3 Thinks not; 4 No | 806 |
| `convcasa` | 221_1 | If the respondent started cohabiting, parents would help to get a house | 1 Thinks so; 2 Thinks not | 798 |
| `convrego` | 221_2 | If the respondent started cohabiting, parents would give regular economic help | 1 Thinks so; 2 Thinks not | 810 |
| `convocca` | 221_3 | If the respondent started cohabiting, parents would give occasional economic help | 1 Thinks so; 2 Thinks not | 820 |
| `convfacc` | 221_4 | If the respondent started cohabiting, parents would help with everyday chores | 1 Thinks so; 2 Thinks not | 814 |
| `convfigl` | 221_5 | If the respondent started cohabiting, parents would help with childcare | 1 Thinks so; 2 Thinks not | 821 |
| `prevsolo` | 222 | Expects to live alone or with friends in the next 3 years (living with parents, not in a union) | [LIKELY](#likely) | 1267 |
| `migecoso` | 223_1 | Decision to live alone depends on improvements in the economic situation | 1 Not at all; 2 A little; 3 Much; 4 Very much | 659 |
| `miglavso` | 223_2 | Decision to live alone depends on improvements in work | 1 Not at all; 2 A little; 3 Much; 4 Very much | 658 |
| `migabiso` | 223_3 | Decision to live alone depends on availability of a house | 1 Not at all; 2 A little; 3 Much; 4 Very much | 659 |
| `partami` | 224 | Partner would favour the respondent living alone or with friends | 1 Yes; 2 Thinks so; 3 Thinks not; 4 No | 696 |
| `solocasa` | 225_1 | If the respondent lived alone or with friends, parents would help to get a house | 1 Thinks so; 2 Thinks not | 1272 |
| `solorego` | 225_2 | If the respondent lived alone or with friends, parents would give regular economic help | 1 Thinks so; 2 Thinks not | 1274 |
| `soloocca` | 225_3 | If the respondent lived alone or with friends, parents would give occasional economic help | 1 Thinks so; 2 Thinks not | 1286 |
| `solofacc` | 225_4 | If the respondent lived alone or with friends, parents would help with everyday chores | 1 Thinks so; 2 Thinks not | 1282 |
| `prevfigl` | 226 | Expects to have a(nother) child in the next 3 years (with a partner) | [LIKELY](#likely) | 2235 |
| `migllavf` | 227_1 | Decision to have a child depends on improvements in work | 1 Not at all; 2 A little; 3 Much; 4 Very much | 1335 |
| `miglecof` | 227_2 | Decision to have a child depends on improvements in the economic situation | 1 Not at all; 2 A little; 3 Much; 4 Very much | 1334 |
| `miglabif` | 227_3 | Decision to have a child depends on availability of a house | 1 Not at all; 2 A little; 3 Much; 4 Very much | 1336 |
| `miglcopf` | 227_4 | Decision to have a child depends on consolidating the relationship | 1 Not at all; 2 A little; 3 Much; 4 Very much | 1330 |
| `partfigl` | 228 | Partner would like a(nother) child in the next 3 years | 1 Yes; 2 Thinks so; 3 Thinks not; 4 No | 2243 |
| `totfigl` | 229 | Number of children wanted without constraints | number | 3012 |
| `realfig` | 230 | Number of children realistically expected | number | 2881 |

## Attitudes and religiosity

Questions 231-244.

| Variable | Q | Description | Values | n |
|---|---|---|---|---|
| `solpart` | 231_1 | Opinion on living apart while in a stable relationship (not cohabiting, not married) | 1 Agree; 2 Disagree | 1575 |
| `provconv` | 231_2 | Opinion on cohabiting as a trial for marriage | 1 Agree; 2 Disagree | 1592 |
| `nomatr` | 231_3 | Opinion on cohabiting without thinking of marriage | 1 Agree; 2 Disagree | 1582 |
| `madrvive` | 234 | Mother is alive | 1 Yes; 2 No | 1597 |
| `madrconv` | 235 | Mother's reaction to cohabitation before marriage | [REACT](#react) | 1495 |
| `madnomat` | 236 | Mother's reaction to cohabitation instead of marriage | [REACT](#react) | 1487 |
| `padrvive` | 237 | Father is alive | 1 Yes; 2 No | 1597 |
| `padrconv` | 238 | Father's reaction to cohabitation before marriage | [REACT](#react) | 1356 |
| `padnomat` | 239 | Father's reaction to cohabitation instead of marriage | [REACT](#react) | 1355 |
| `ritirel` | 240 | Current attendance of religious services | [RELIG](#relig) | 3079 |
| `rel16an` | 241 | Attendance of religious services at age 16 | [RELIG](#relig) | 3060 |
| `mad16an` | 242 | Mother's attendance of religious services when the respondent was 16 | [RELIG](#relig) | 2958 |
| `padan` | 243 | Father's attendance of religious services when the respondent was 16 | [RELIG](#relig) | 2926 |
| `gentfid` | 244_1 | Most people can be trusted | [AGREE4](#agree4) | 3061 |
| `riscfut` | 244_2 | When I think of my future I see it full of risks and unknowns | [AGREE4](#agree4) | 3062 |
| `esppres` | 244_3 | Experiencing things now is more important than planning the future | [AGREE4](#agree4) | 3048 |
| `scelsemp` | 244_4 | No choice in life is forever, one can always go back | [AGREE4](#agree4) | 3054 |

## Current family and family of origin

Questions 245-268.

| Variable | Q | Description | Values | n |
|---|---|---|---|---|
| `propcasa` | 245 | Tenure of the current dwelling | [HOUSE](#house) | 3073 |
| `fratsore` | 246 | Has living brothers and/or sisters | 1 Yes; 2 No | 3082 |
| `quanfrat` | 246bis | Number of living brothers and sisters | number | 2537 |
| `sesfra00-sesfra19` | 247 | Sex of the 1st, ..., 20th sibling | 1 Male; 2 Female | 2529-0 |
| `anno00-anno19` | 248 | Year of birth of the 1st, ..., 20th sibling | year (4 digits) | 2444-0 |
| `uscito00-uscito19` | 249 | Sibling lives with the parents | 1 Yes; 2 No | 2514-0 |
| `annous00-annous19` | 250 | Year since the sibling no longer lives with the parents | year (4 digits) | 1262-0 |
| `motivo00-motivo19` | 251 | Why the sibling stopped living with the parents | 1 Study; 2 Work; 3 Marriage; 4 Cohabitation; 5 Other | 1441-0 |
| `vivi16an` | 252 | Province or country of residence at age 16 | free text | 3083 |
| `gensep` | 253 | Parents have separated | 1 Yes; 2 No; 3 Has no parents | 3082 |
| `annosep` | 254 | Year of the parents' separation | year (4 digits) | 146 |
| `condpadr` | 255 | Father's condition when the respondent was 16 | [PARLAB](#parlab) | 3003 |
| `condmadr` | 256 | Mother's condition when the respondent was 16 | [PARLAB](#parlab) | 3017 |
| `lavpadre` | 257 | Father's job when the respondent was 16: type | 1 Employee; 2 Self-employed; 3 Other | 2921 |
| `dippadr` | 258 | Father: position as employee | [EMP](#emp) | 2037 |
| `dippspec` | 258_1 | Father: other employee, specify | free text | 17 |
| `autopadr` | 259 | Father: type of self-employment | [SELF](#self) | 843 |
| `autpspec` | 259_1 | Father: other self-employed, specify | free text | 5 |
| `lavmadre` | 260 | Mother's job when the respondent was 16: type | 1 Employee; 2 Self-employed; 3 Other | 1322 |
| `dipmadr` | 261 | Mother: position as employee | [EMP](#emp) | 1026 |
| `dipmspec` | 261_1 | Mother: other employee, specify | free text | 5 |
| `automadr` | 262 | Mother: type of self-employment | [SELF](#self) | 276 |
| `autmspec` | 262_1 | Mother: other self-employed, specify | free text | 3 |
| `titpadre` | 263 | Father's educational qualification | [EDU9](#edu9) | 2922 |
| `titmadre` | 264 | Mother's educational qualification | [EDU9](#edu9) | 2955 |
| `nascpadr` | 265 | Father's year of birth | year (4 digits) | 2905 |
| `nascmadr` | 266 | Mother's year of birth | year (4 digits) | 2922 |
| `dovepadr` | 267 | Father's province or country of birth | free text | 3042 |
| `dovemadr` | 268 | Mother's province or country of birth | free text | 3042 |

## Sexuality

Questions 269-271.

| Variable | Q | Description | Values | n |
|---|---|---|---|---|
| `rappsess` | 269 | Has ever had complete sexual intercourse | 1 Yes; 2 No | 1481 |
| `etasess` | 270 | Age at first complete sexual intercourse | age in years | 2580 |
| `genpar` | 271 | Sex of the current partner | 1 Male; 2 Female | 2245 |

## Value sets

| Set | Codes |
|---|---|
| <a id="area5"></a>`AREA5` | 1 North-West; 2 North-East; 3 Centre; 4 South; 5 Islands (ISTAT) |
| <a id="strat"></a>`STRAT` | 1 North-West; 2 North-East; 3 Centre; 4 South and Islands; 5-8 same areas, large cities |
| <a id="marst"></a>`MARST` | 1 Single (never married); 2 Married; 3 Legally separated; 4 Divorced; 5 Widowed |
| <a id="mar2"></a>`MAR2` | 1 Never married; 2 Ever married (married, separated, divorced, widowed) |
| <a id="livwith"></a>`LIVWITH` | 1 Spouse/partner; 2 Own children; 3 Partner's children; 4 Mother; 5 Father; 6 Brothers/sisters; 7 Grandparent; 8 Uncle/aunt; 9 Father-in-law; 10 Mother-in-law; 11 Brothers/sisters-in-law; 12 Other relatives; 13 Alone; 14 Fellow students, soldiers, workmates; 15 Other persons |
| <a id="edu7"></a>`EDU7` | 1 Post-graduate (PhD, master, specialisation); 2 Degree (4-6 years); 3 Short university diploma (2-3 years); 4 Upper secondary diploma (4-5 years); 5 Upper secondary vocational qualification (2-3 years); 6 Lower secondary; 7 Primary or less |
| <a id="study"></a>`STUDY` | 1 Upper secondary school; 2 Post-secondary vocational course; 3 First-level degree; 4 Second-level or old-system degree; 5 Post-graduate course (master, PhD); 6 Other |
| <a id="commute"></a>`COMMUTE` | 1 Lives in another dwelling near the place of work/study; 2 Daily commuter; 3 Goes there now and then; 4 Lives in the same town (code not numbered in the questionnaire) |
| <a id="labst"></a>`LABST` | 1 Employed; 2 Looking for first job; 3 Unemployed; 4 Student; 5 Unable to work; 6 Military or civil service; 7 Inactive (housewife, retired, etc.) |
| <a id="job"></a>`JOB` | 1 Employee; 2 Self-employed; 3 Other (research grants, fellowships) |
| <a id="emp"></a>`EMP` | 1 Manager, executive; 2 Middle manager (quadro); 3 Secondary-school teacher; 4 Clerk, primary teacher (social worker, nurse); 5 Blue-collar worker, foreman; 6 Other employee (shop assistant, home worker for a firm); 7 Military, police; 8 University professor/researcher; 9 Other employee (specified in the text variable) |
| <a id="self"></a>`SELF` | 1 Entrepreneur with employees; 2 Entrepreneur without employees; 3 Professional (lawyer, notary, doctor, journalist); 4 Shopkeeper; 5 Artisan (plumber, carpenter, hairdresser); 6 Sales representative; 7 Farmer; 8 Member of a cooperative; 9 Unpaid family helper; 10 Other self-employed (specified in the text variable) |
| <a id="contr"></a>`CONTR` | 1 Permanent employee; 2 Fixed-term employee; 3 Training-work contract (CFL); 4 Co.co.co./project collaboration; 5 Other atypical (occasional collaboration, temporary agency work); 6 No contract |
| <a id="leftjob"></a>`LEFTJOB` | 1 Did not like it; 2 For another job or other means of living; 3 Moved to another municipality; 4 Study / military service; 5 Birth of / caring for a child; 6 Own health problems; 7 Health problems of / caring for a family member; 8 Other |
| <a id="move"></a>`MOVE` | 1 Yes, even abroad; 2 Yes, anywhere in Italy; 3 Yes, but only in own or neighbouring regions; 4 No |
| <a id="sat"></a>`SAT` | 1 Not at all satisfied; 2 Slightly satisfied; 3 Very satisfied; 4 Extremely satisfied |
| <a id="inc"></a>`INC` | Monthly euros: 1 Less than 500; 2 500 to less than 1000; 3 1000 to 2400; 4 More than 2400; 5 Nothing |
| <a id="help"></a>`HELP` | 1 Yes, from parents; 2 Yes, from partner; 3 Yes, from other relatives; 4 No |
| <a id="inc4"></a>`INC4` | Monthly euros: 1 Less than 240; 2 240 to less than 300; 3 300 to less than 500; 4 More than 500 |
| <a id="inc4n"></a>`INC4N` | Monthly euros: 1 Less than 240; 2 240 to less than 300; 3 300 to less than 500; 4 More than 500; 5 Nothing |
| <a id="leave"></a>`LEAVE` | 1 Marriage; 2 Cohabitation; 3 Work; 4 Study; 5 To be independent; 6 Other |
| <a id="return"></a>`RETURN` | 1 Yes, once; 2 Yes, this time but less than six months ago; 3 Yes, several times; 4 No |
| <a id="whyret"></a>`WHYRET` | 1 End of marriage; 2 End of cohabitation; 3 End of work period; 4 End of study period; 5 Economic difficulties; 6 Other |
| <a id="leave7"></a>`LEAVE7` | 1 Marriage; 2 Cohabitation; 3 Work; 4 Study; 5 To be independent; 6 Parents left (or died); 7 Other |
| <a id="imp"></a>`IMP` | 1 Not at all important; 2 Slightly important; 3 Very important; 4 Extremely important |
| <a id="incmin"></a>`INCMIN` | Monthly euros: 1 Less than 500; 2 500 to less than 1000; 3 1000 to less than 1500; 4 More than 1500 |
| <a id="who"></a>`WHO` | 1 Respondent; 2 Parents; 3 Parents and respondent; 4 Other relatives |
| <a id="dist"></a>`DIST` | 1 Same building; 2 Same municipality, less than 1 km; 3 Elsewhere in the municipality; 4 Another municipality; 5 Not stated; 6 Has no parents |
| <a id="likely"></a>`LIKELY` | 1 Almost certainly; 2 Thinks so; 3 Thinks not; 4 Rules it out |
| <a id="react"></a>`REACT` | 1 Accepts without opposing; 2 Opposes at first but then accepts; 3 Firmly opposes; 4 Indifferent |
| <a id="relig"></a>`RELIG` | 1 At least once a week; 2 At least once a month; 3 Sometimes during the year; 4 Only on special occasions; 5 Never |
| <a id="agree4"></a>`AGREE4` | 1 Not at all agree; 2 Slightly agree; 3 Very much agree; 4 Extremely agree |
| <a id="house"></a>`HOUSE` | 1 Owned by respondent or partner; 2 Owned by own or partner's family; 3 Rented; 4 Other (free use, usufruct) |
| <a id="parlab"></a>`PARLAB` | 1 Employed; 2 Unemployed; 3 Retired; 4 Deceased; 5 Housewife/inactive; 6 Looking for first job; 7 Student; 8 Unable to work; 9 Military or civil service |
| <a id="edu9"></a>`EDU9` | 1 Post-graduate specialisation; 2 Degree; 3 University diploma; 4 Upper secondary diploma (4-5 years); 5 Upper secondary vocational qualification (2-3 years); 6 Lower secondary; 7 Primary; 8 No qualification, can read and write; 9 No qualification, cannot read and/or write |
