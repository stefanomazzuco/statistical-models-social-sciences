# IDEA Giovani survey (2004): codebook of `IDEA_TOT.csv`

English codebook of the raw data file `data/raw/IDEA_TOT.csv` (3083 respondents, 523 variables); the descriptions are English translations of the survey questions. The same information is in machine-readable form in `IDEA_TOT_codebook.csv`.

**Survey.** CATI survey carried out in the first half of 2004 on a national sample of young Italians born in 1966-70 and 1976-80 (Mazzuco, Mencarini and Rettaroli, 2006, *Demographic Research* 15(5)). The reference date of the interview is February 2004.

**Conventions.**

- *n* is the number of non-missing (non-empty) values (for a group of variables, from the first to the last of the group). Questions are asked only to the relevant sub-groups (see the section titles and notes), so most variables are missing by design for the others.
- Dates of events are asked as year and month; when the respondent did not remember the year, the age at the event is recorded instead.
- Year 3000 means that the event did not happen (e.g. `annolasc`: never left home; `annofin`: job not ended).
- Value labels used by many variables are given once, in the table of value sets at the end; unusual codes are noted in the description.

**Contents.** [Survey design and identification](#survey-design-and-identification) · [Personal data](#personal-data) · [Education](#education) · [Work: current condition](#work-current-condition) · [Work: employed respondents (condprof = 1)](#work-employed-respondents-condprof--1) · [Work: respondents not employed (condprof > 1)](#work-respondents-not-employed-condprof--1) · [Income](#income) · [Leaving the parental home](#leaving-the-parental-home) · [Unions: case A, married respondents](#unions-case-a-married-respondents) · [Unions: case B, never-married respondents](#unions-case-b-never-married-respondents) · [Unions: case C, separated, divorced or widowed respondents](#unions-case-c-separated-divorced-or-widowed-respondents) · [Fertility](#fertility) · [Perceived advantages and disadvantages of leaving home: still at home](#perceived-advantages-and-disadvantages-of-leaving-home-still-at-home) · [Leaving home: those who have left](#leaving-home-those-who-have-left) · [Intentions](#intentions) · [Attitudes and religiosity](#attitudes-and-religiosity) · [Current family and family of origin](#current-family-and-family-of-origin) · [Sexuality](#sexuality) · [Value sets](#value-sets)


## Survey design and identification

Variables added at data entry.

| Variable | Description | Values | n |
|---|---|---|---|
| `keystrng` | Record key (municipality code + interview number) | free text | 3083 |
| `numint` | Interview number | number | 3083 |
| `num_int2` | Interview number (second version) | number | 3083 |
| `login` | Interviewer login | free text | 3083 |
| `id_inter` | Interviewer identifier | number | 3083 |
| `durata` | Interview duration (hh:mm:ss) | free text | 3083 |
| `oggi` | Reference date of the interview (SPSS date: seconds since 14 Oct 1582; February 2004 for everybody) | number | 3083 |
| `cleta` | Birth cohort (sampling cohort) | 1 Born 1976-80 (aged 23-27); 2 Born 1966-70 (aged 33-37) | 3083 |
| `rip_geo` | Geographical area of residence | [AREA5](#area5) | 3083 |
| `rip_geo1` | Sampling stratum: area x size of municipality (codes 5-8 are large cities such as Milan, Rome, Naples) | [STRAT](#strat) | 3083 |
| `cod_reg` | Region of residence (ISTAT code, 1 Piemonte ... 20 Sardegna) | number | 3083 |
| `cod_prov` | Province of residence (ISTAT code) | number | 3083 |
| `cod_com` | Municipality of residence (ISTAT code) | number | 3083 |
| `nome_com` | Municipality of residence (name) | free text | 3083 |
| `capoluo` | Municipality of residence is a provincial capital | 1 Provincial capital; 0 Other municipality | 3083 |
| `popres` | Resident population of the municipality | number | 3083 |

## Personal data

| Variable | Description | Values | n |
|---|---|---|---|
| `sesso` | Sex | 1 Male; 2 Female | 3083 |
| `datanasc` | Date of birth (DDMMYYYY, stored as a number) | number | 3083 |
| `day1` | Day of birth (from datanasc) | number | 3083 |
| `mo1` | Month of birth (from datanasc) | 1-12 (month) | 3083 |
| `yr1` | Year of birth (from datanasc) | year (4 digits) | 3083 |
| `nascita` | Date of birth (SPSS date) | number | 3083 |
| `compiuti` | Age at the interview (years, with decimals) | number | 3083 |
| `italeste` | Born in Italy or abroad | 1 Italy; 2 Abroad | 3083 |
| `natoprov` | Italian province of birth | free text | 2956 |
| `comuprov` | Municipality of birth is a provincial capital | 1 Yes; 2 No | 2956 |
| `natostat` | Foreign country of birth | free text | 127 |
| `statociv` | Current marital status | [MARST](#marst) | 3083 |
| `staciv1` | Marital status in two classes (from statociv) | [MAR2](#mar2) | 3083 |
| `compfam` | Number of household members, respondent included | number | 3083 |
| `chiabi00-chiabi11` | Who the respondent lives with (one variable per mentioned member, up to 12) | [LIVWITH](#livwith) | 3079-0 |
| `specpare` | Other relatives lived with: specify | free text | 14 |
| `specper` | Other persons lived with: specify | free text | 7 |

## Education

| Variable | Description | Values | n |
|---|---|---|---|
| `livistr` | Highest educational qualification | [EDU7](#edu7) | 3083 |
| `studio` | Currently studying | 1 Yes; 2 No | 3083 |
| `etastud` | Age at the end of studies | age in years | 2352 |
| `freqcors` | Current course of study | [STUDY](#study) | 727 |
| `freqlau` | To attend university / post-graduate course the respondent | [COMMUTE](#commute) | 632 |

## Work: current condition

| Variable | Description | Values | n |
|---|---|---|---|
| `condprof` | Current labour-market condition | [LABST](#labst) | 3082 |

## Work: employed respondents (condprof = 1)

Current job (suffix 0) and, if the current job is not the first one, first job.

| Variable | Description | Values | n |
|---|---|---|---|
| `lavoro0` | Current job: type | [JOB](#job) | 2060 |
| `lavdip0` | Current job: position as employee | [EMP](#emp) | 1630 |
| `specdip0` | Current job: other employee, specify | free text | 40 |
| `lavauto0` | Current job: type of self-employment | [SELF](#self) | 407 |
| `specaut0` | Current job: other self-employed, specify | free text | 14 |
| `contrat0` | Current job: type of contract | [CONTR](#contr) | 1651 |
| `abitilav` | During work periods the respondent | [COMMUTE](#commute) | 2059 |
| `orelav` | Hours worked in the last week | number | 2044 |
| `tipoora` | Working hours | 1 Fixed; 2 Flexible | 2059 |
| `attanno` | Current job: start year (if not remembered: atteta) | year (4 digits) | 2030 |
| `attmese` | Current job: start month | 1-12 (month) | 1832 |
| `atteta` | Current job: age at start | age in years | 27 |
| `primola0` | Current job is the first job (excluding small jobs during studies) | 1 Yes; 2 No | 2058 |
| `primola1` | First job: type | [JOB](#job) | 917 |
| `prlavdi0` | First job: position as employee | [EMP](#emp) | 841 |
| `specdip1` | First job: other employee, specify | free text | 25 |
| `prlavau0` | First job: type of self-employment | [SELF](#self) | 65 |
| `specaut1` | First job: other self-employed, specify | free text | 8 |
| `contrpa0` | First job: type of contract | [CONTR](#contr) | 837 |
| `inizann0` | First job: start year (if not remembered: inizeta0) | year (4 digits) | 836 |
| `inizmes0` | First job: start month | 1-12 (month) | 651 |
| `inizeta0` | First job: age at start | age in years | 73 |
| `fineann0` | First job: end year (if not remembered: fineeta0) | year (4 digits) | 835 |
| `finemes0` | First job: end month | 1-12 (month) | 686 |
| `fineeta0` | First job: age at end | age in years | 62 |
| `motfine0` | Why the first job ended | 1 End of contract; 2 Dismissed / firm closed; 3 Left the job | 912 |
| `motlasc0` | Why the respondent left the first job | [LEFTJOB](#leftjob) | 673 |
| `cercalav` | Currently looking for a new job | 1 Yes; 2 No | 2060 |
| `trasdimo` | Willing to move permanently to improve own job | [MOVE](#move) | 2010 |
| `stablav` | Satisfaction with job stability | [SAT](#sat) | 2048 |
| `remune` | Satisfaction with earnings | [SAT](#sat) | 2041 |
| `flessib` | Satisfaction with flexibility of working hours | [SAT](#sat) | 2048 |
| `adeguato` | Satisfaction with match between job and education/skills | [SAT](#sat) | 2044 |
| `soddlav` | Overall job satisfaction | [SAT](#sat) | 2056 |
| `soddfin` | Satisfaction with financial situation | [SAT](#sat) | 2050 |
| `soddabit` | Satisfaction with housing situation | [SAT](#sat) | 2057 |

## Work: respondents not employed (condprof > 1)

First job (suffix 1) and job held in the last 12 months.

| Variable | Description | Values | n |
|---|---|---|---|
| `lavpass` | Has ever worked (excluding small jobs during studies) | 1 Yes; 2 No | 904 |
| `primola2` | First job: type | [JOB](#job) | 434 |
| `prlavdi1` | First job: position as employee | [EMP](#emp) | 397 |
| `specdip2` | First job: other employee, specify | free text | 14 |
| `prlavau1` | First job: type of self-employment | [SELF](#self) | 32 |
| `specaut2` | First job: other self-employed, specify | free text | 2 |
| `contrpa1` | First job: type of contract | [CONTR](#contr) | 398 |
| `inizann1` | First job: start year (if not remembered: inizeta1) | year (4 digits) | 384 |
| `inizmes1` | First job: start month | 1-12 (month) | 301 |
| `inizeta1` | First job: age at start | age in years | 45 |
| `fineann1` | First job: end year (if not remembered: fineeta1) | year (4 digits) | 381 |
| `finemes1` | First job: end month | 1-12 (month) | 310 |
| `fineeta1` | First job: age at end | age in years | 40 |
| `motfine1` | Why the first job ended | 1 End of contract; 2 Dismissed / firm closed; 3 Left the job | 430 |
| `motlasc1` | Why the respondent left the first job | [LEFTJOB](#leftjob) | 259 |
| `recelav` | Worked in the last 12 months | 1 Yes; 2 No | 434 |
| `nolav` | Months since last worked | number | 240 |
| `primlav` | The job of the last 12 months was the first job | 1 Yes; 2 No | 186 |
| `lavoro1` | Job of the last 12 months: type | [JOB](#job) | 146 |
| `lavdip1` | Job of the last 12 months: position as employee | [EMP](#emp) | 121 |
| `specdip3` | Job of the last 12 months: other employee, specify | free text | 7 |
| `lavauto1` | Job of the last 12 months: type of self-employment | [SELF](#self) | 19 |
| `specaut3` | Job of the last 12 months: other self-employed, specify | free text | 3 |
| `contrat1` | Job of the last 12 months: type of contract | [CONTR](#contr) | 126 |
| `oresett` | Job of the last 12 months: usual weekly hours | number | 143 |
| `oratip` | Job of the last 12 months: working hours | 1 Fixed; 2 Flexible | 145 |
| `annoiniz` | Job of the last 12 months: start year (if not remembered: etainiz) | year (4 digits) | 142 |
| `meseiniz` | Job of the last 12 months: start month | 1-12 (month) | 133 |
| `etainiz` | Job of the last 12 months: age at start | age in years | 3 |
| `annofin` | Job of the last 12 months: end year (if not remembered: etadis) | year (4 digits); 3000 = has not ended / never happened | 136 |
| `mesedis` | Job of the last 12 months: end month | 1-12 (month) | 111 |
| `etadis` | Job of the last 12 months: age at end | age in years | 6 |
| `cercadis` | Currently looking for a job | 1 Yes; 2 No | 902 |
| `dimcamb` | Willing to move permanently to improve own job | [MOVE](#move) | 996 |

## Income

Amounts in euros, average of the last six months.

| Variable | Description | Values | n |
|---|---|---|---|
| `guadames` | Employed: average monthly net earnings | [INC](#inc) | 1988 |
| `gualavsa` | Not employed: average monthly earnings from any paid work (odd jobs, baby-sitting, tutoring) | [INC](#inc) | 1008 |
| `guadaren` | Monthly income from other sources (rents, annuities) | [INC](#inc) | 3060 |
| `aiutgeni` | Receives economic help from relatives or partner for personal expenses | [HELP](#help) | 3079 |
| `gensold` | Amount of help received per month | [INC4](#inc4) | 936 |
| `soldigen` | Money given per month to parents or other relatives | [INC4N](#inc4n) | 2566 |

## Leaving the parental home

First and last exit from the parental home (more than six months, military/civil service excluded).

| Variable | Description | Values | n |
|---|---|---|---|
| `lasccasa` | Has left the parental home (asked only to those currently living with a parent) | 1 Yes; 2 No | 1343 |
| `annolasc` | First exit: year (if not remembered: etalasc; 3000 = never left) | year (4 digits); 3000 = has not ended / never happened | 1939 |
| `meselasc` | First exit: month | 1-12 (month) | 1738 |
| `etalasc` | First exit: age | age in years | 73 |
| `motlasc2` | First exit: reason | [LEAVE](#leave) | 1983 |
| `ritogeni` | Has returned to live with parents for more than six months | [RETURN](#return) | 1984 |
| `motrito` | Last return: reason | [WHYRET](#whyret) | 421 |
| `annorito` | Last return: year (if not remembered: etarito) | year (4 digits) | 392 |
| `meserito` | Last return: month | 1-12 (month) | 323 |
| `etarito` | Last return: age | age in years | 20 |
| `anvivgen` | Last exit: year (if not remembered: etvivgen) | year (4 digits) | 174 |
| `mevivgen` | Last exit: month | 1-12 (month) | 157 |
| `etvivgen` | Last exit: age | age in years | 5 |
| `motvivge` | Last exit: reason | [LEAVE7](#leave7) | 222 |

## Unions: case A, married respondents

| Variable | Description | Values | n |
|---|---|---|---|
| `annomatr` | Marriage: year (if not remembered: etamatr) | year (4 digits) | 1342 |
| `mesematr` | Marriage: month | 1-12 (month) | 1334 |
| `etamatr` | Marriage: age | age in years | 1 |
| `annoconi` | Spouse: year of birth (if not remembered: etaconiu) | year (4 digits) | 1326 |
| `meseconi` | Spouse: month of birth | 1-12 (month) | 1296 |
| `etaconiu` | Spouse: age | age in years | 6 |
| `titconiu` | Spouse: educational qualification | [EDU7](#edu7) | 1337 |
| `condconi` | Spouse: labour-market condition | [LABST](#labst) | 1337 |
| `lavoro2` | Spouse: type of job | [JOB](#job) | 1085 |
| `lavdip2` | Spouse: position as employee | [EMP](#emp) | 782 |
| `specdip4` | Spouse: other employee, specify | free text | 10 |
| `lavauto2` | Spouse: type of self-employment | [SELF](#self) | 296 |
| `specaut4` | Spouse: other self-employed, specify | free text | 2 |
| `contrat2` | Spouse: type of contract | [CONTR](#contr) | 776 |
| `annosent` | Relationship with spouse: start year (if not remembered: etasent) | year (4 digits) | 1289 |
| `mesesent` | Relationship with spouse: start month | 1-12 (month) | 1080 |
| `etasent` | Relationship with spouse: age at start | age in years | 34 |
| `statopat` | Marital status of the spouse at the start of the relationship | [MARST](#marst) | 1344 |
| `convcon` | Cohabited with the spouse before marriage | 1 Yes; 2 No | 1343 |
| `annoconv` | Premarital cohabitation: start year (if not remembered: etaconv) | year (4 digits) | 197 |
| `meseconv` | Premarital cohabitation: start month | 1-12 (month) | 167 |
| `etaconv` | Premarital cohabitation: age at start | age in years | 2 |
| `espmatr` | Has had previous marriages that ended | 1 Yes; 2 No | 1344 |
| `inizann2` | First marriage: year (if not remembered: inizeta2) | year (4 digits) | 8 |
| `inizmes2` | First marriage: month | 1-12 (month) | 8 |
| `inizeta2` | First marriage: age | age in years | 1 |
| `fineann2` | End of first marriage (legal separation): year | year (4 digits) | 9 |
| `finemes2` | End of first marriage: month | 1-12 (month) | 6 |
| `fineeta2` | End of first marriage: age | age in years | 1 |
| `preccoa0` | First marriage preceded by cohabitation with the same partner | 1 Yes; 2 No | 10 |
| `mesicoa0` | Duration of that cohabitation (months) | number | 1 |
| `espconv` | Has had cohabitations that ended without marriage | 1 No; 2 Yes | 1344 |
| `convian0` | First cohabitation ended without marriage: start year | year (4 digits) | 26 |
| `convime0` | First cohabitation ended without marriage: start month | 1-12 (month) | 17 |
| `conviet0` | First cohabitation ended without marriage: age at start | age in years | 8 |
| `finacon0` | First cohabitation ended without marriage: end year | year (4 digits) | 25 |
| `finmcon0` | First cohabitation ended without marriage: end month | 1-12 (month) | 14 |
| `finecon0` | First cohabitation ended without marriage: age at end | age in years | 7 |
| `relsenti` | Has had significant relationships (more than one year, without cohabitation) | 1 No; 2 Yes | 1339 |
| `quanrel` | Number of such relationships | number | 430 |
| `etarel` | Age at the first such relationship | age in years | 425 |

## Unions: case B, never-married respondents

| Variable | Description | Values | n |
|---|---|---|---|
| `relapart` | Has a stable relationship with a partner | 1 Yes; 2 No | 1549 |
| `annapar0` | Partner: year of birth (if not remembered: etapart0) | year (4 digits) | 940 |
| `menapar0` | Partner: month of birth | 1-12 (month) | 917 |
| `etapart0` | Partner: age | age in years | 10 |
| `titpart0` | Partner: educational qualification | [EDU7](#edu7) | 945 |
| `condpar0` | Partner: labour-market condition | [LABST](#labst) | 957 |
| `lavoro3` | Partner: type of job | [JOB](#job) | 602 |
| `lavdip3` | Partner: position as employee | [EMP](#emp) | 467 |
| `specdip5` | Partner: other employee, specify | free text | 9 |
| `lavauto3` | Partner: type of self-employment | [SELF](#self) | 120 |
| `specaut5` | Partner: other self-employed, specify | free text | 4 |
| `contrat3` | Partner: type of contract | [CONTR](#contr) | 425 |
| `annopar0` | Relationship: start year (if not remembered: etpart0) | year (4 digits) | 942 |
| `mesepar0` | Relationship: start month | 1-12 (month) | 870 |
| `etpart0` | Relationship: age at start | age in years | 8 |
| `statpat0` | Marital status of the partner at the start of the relationship | [MARST](#marst) | 955 |
| `convpart` | Currently cohabiting with the partner | 1 Yes; 2 No | 960 |
| `anconvpa` | Cohabitation: start year (if not remembered: etconvpa) | year (4 digits) | 129 |
| `meconvpa` | Cohabitation: start month | 1-12 (month) | 118 |
| `etconvpa` | Cohabitation: age at start | age in years | 2 |
| `espnubi` | Has had cohabitations that ended without marriage | 1 No; 2 Yes | 1671 |
| `convian1` | First cohabitation ended without marriage: start year (same as convian0, for never-married respondents) | year (4 digits) | 131 |
| `convime1` | First cohabitation ended without marriage: start month (as convime0) | 1-12 (month) | 100 |
| `conviet1` | First cohabitation ended without marriage: age at start (as conviet0) | age in years | 6 |
| `finacon1` | First cohabitation ended without marriage: end year (as finacon0) | year (4 digits) | 130 |
| `finmcon1` | First cohabitation ended without marriage: end month (as finmcon0) | 1-12 (month) | 108 |
| `finecon1` | First cohabitation ended without marriage: age at end (as finecon0) | age in years | 8 |
| `relcel` | Has had significant relationships (more than one year, without cohabitation) | 1 No; 2 Yes | 1669 |
| `quancel` | Number of such relationships | number | 872 |
| `etacel` | Age at the first such relationship | age in years | 858 |

## Unions: case C, separated, divorced or widowed respondents

| Variable | Description | Values | n |
|---|---|---|---|
| `relasepa` | Has a stable relationship with a partner | 1 Yes; 2 No | 59 |
| `annapar1` | Partner: year of birth (if not remembered: etapart1) | year (4 digits) | 31 |
| `menapar1` | Partner: month of birth | 1-12 (month) | 31 |
| `etapart1` | Partner: age | age in years | 0 |
| `titpart1` | Partner: educational qualification | [EDU7](#edu7) | 32 |
| `condpar1` | Partner: labour-market condition | [LABST](#labst) | 32 |
| `lavoro4` | Partner: type of job | [JOB](#job) | 28 |
| `lavdip4` | Partner: position as employee | [EMP](#emp) | 23 |
| `specdip6` | Partner: other employee, specify | free text | 0 |
| `lavauto4` | Partner: type of self-employment | [SELF](#self) | 4 |
| `specaut6` | Partner: other self-employed, specify | free text | 0 |
| `contrat4` | Partner: type of contract | [CONTR](#contr) | 22 |
| `annopar1` | Relationship: start year (if not remembered: etpart1) | year (4 digits) | 29 |
| `mesepar1` | Relationship: start month | 1-12 (month) | 24 |
| `etpart1` | Relationship: age at start | age in years | 0 |
| `statpat1` | Marital status of the partner at the start of the relationship | [MARST](#marst) | 31 |
| `inizann3` | First marriage: year (if not remembered: inizeta3) | year (4 digits) | 31 |
| `inizmes3` | First marriage: month | 1-12 (month) | 31 |
| `inizeta3` | First marriage: age | age in years | 0 |
| `fineann3` | End of first marriage (legal separation): year | year (4 digits) | 31 |
| `finemes3` | End of first marriage: month | 1-12 (month) | 28 |
| `fineeta3` | End of first marriage: age | age in years | 0 |
| `preccoa1` | First marriage preceded by cohabitation with the same partner | 1 Yes; 2 No | 32 |
| `mesicoa1` | Duration of that cohabitation (months) | number | 5 |
| `convsepa` | Currently cohabiting with the partner | 1 Yes; 2 No | 32 |
| `anconvse` | Cohabitation: start year (if not remembered: etconvse) | year (4 digits) | 10 |
| `meconvse` | Cohabitation: start month | 1-12 (month) | 8 |
| `etconvse` | Cohabitation: age at start | age in years | 0 |
| `espsepa` | Has had cohabitations that ended without marriage | 1 No; 2 Yes | 66 |
| `convian2` | First cohabitation ended without marriage: start year | year (4 digits) | 7 |
| `convime2` | First cohabitation ended without marriage: start month | 1-12 (month) | 6 |
| `conviet2` | First cohabitation ended without marriage: age at start | age in years | 0 |
| `finacon2` | First cohabitation ended without marriage: end year | year (4 digits) | 7 |
| `finmcon2` | First cohabitation ended without marriage: end month | 1-12 (month) | 7 |
| `finecon2` | First cohabitation ended without marriage: age at end | age in years | 0 |
| `relsepa` | Has had significant relationships (more than one year, without cohabitation) | 1 No; 2 Yes | 66 |
| `quansepa` | Number of such relationships | number | 34 |
| `etasepa` | Age at the first such relationship | age in years | 33 |

## Fertility

| Variable | Description | Values | n |
|---|---|---|---|
| `aspfigl` | Currently expecting a child | 1 Yes; 2 No | 3082 |
| `quanfigl` | Number of own living children | number | 3083 |
| `mesefig0-mesefig9` | Month of birth of the 1st, ..., 10th child | 1-12 (month) | 1201-0 |
| `annonas0-annonas9` | Year of birth of the 1st, ..., 10th child | year (4 digits) | 1213-0 |
| `altrfigl` | Has other children (adopted, foster, partner's) | 1 No; 2 Yes | 2303 |
| `quanti` | Number of such children | number | 34 |

## Perceived advantages and disadvantages of leaving home: still at home

Asked to respondents still living in the family of origin.

| Variable | Description | Values | n |
|---|---|---|---|
| `oppocasa` | Leaving home would be an advantage: making decisions on one's own | 1 Yes; 2 No | 1308 |
| `nocontr` | Leaving home would be an advantage: no longer being controlled | 1 Yes; 2 No | 1321 |
| `dovfam` | Leaving home would be an advantage: fewer duties towards the family | 1 Yes; 2 No | 1320 |
| `liti` | Leaving home would be an advantage: no more quarrels | 1 Yes; 2 No | 1335 |
| `stapart` | Leaving home would be an advantage: being with the partner | 1 Yes; 2 No | 1303 |
| `prova` | Leaving home would be an advantage: putting oneself to the test | 1 Yes; 2 No | 1328 |
| `pesofam` | Leaving home would be an advantage: no longer feeling a burden for the family | 1 Yes; 2 No | 1332 |
| `diffcasa` | Leaving home would be a disadvantage: having to pay attention to money matters | 1 Yes; 2 No | 1332 |
| `lavdome` | Leaving home would be a disadvantage: doing housework | 1 Yes; 2 No | 1341 |
| `mancaaff` | Leaving home would be a disadvantage: missing parents' and siblings' affection | 1 Yes; 2 No | 1326 |
| `decsolo` | Leaving home would be a disadvantage: making decisions on one's own | 1 Yes; 2 No | 1331 |
| `templib` | Leaving home would be a disadvantage: giving up part of one's free time | 1 Yes; 2 No | 1337 |
| `sostfam` | Leaving home would be a disadvantage: still having to give money or care to parents | 1 Yes; 2 No | 1332 |
| `soligen` | Leaving home would be a disadvantage: leaving parents alone | 1 Yes; 2 No | 1326 |
| `solostud` | Importance for living alone: having completed education | [IMP](#imp) | 1313 |
| `solomant` | Importance for living alone: having a job that pays one's living | [IMP](#imp) | 1336 |
| `soloinde` | Importance for living alone: having a permanent job | [IMP](#imp) | 1336 |
| `soloabi` | Importance for living alone: having found suitable housing | [IMP](#imp) | 1334 |
| `solopart` | Importance for living alone: having found the right partner | [IMP](#imp) | 1329 |
| `convstud` | Importance for cohabiting: having completed education | [IMP](#imp) | 1312 |
| `convmant` | Importance for cohabiting: having a job that pays one's living | [IMP](#imp) | 1329 |
| `convinde` | Importance for cohabiting: having a permanent job | [IMP](#imp) | 1323 |
| `convabi` | Importance for cohabiting: having found suitable housing | [IMP](#imp) | 1330 |
| `conpart` | Importance for cohabiting: having found the right partner | [IMP](#imp) | 1329 |
| `sposstud` | Importance for marrying: having completed education | [IMP](#imp) | 1314 |
| `sposmant` | Importance for marrying: having a job that pays one's living | [IMP](#imp) | 1328 |
| `sposinde` | Importance for marrying: having a permanent job | [IMP](#imp) | 1325 |
| `sposabi` | Importance for marrying: having found suitable housing | [IMP](#imp) | 1328 |
| `spospart` | Importance for marrying: having found the right partner | [IMP](#imp) | 1329 |
| `reddnoca` | Minimum monthly income needed to live on one's own | [INCMIN](#incmin) | 1329 |
| `parlvia` | Has the family ever discussed the respondent leaving home | 1 Yes; 2 No | 1342 |
| `chiiniz` | Who started the discussion | [WHO](#who) | 745 |
| `opincasa` | How the parents feel about the respondent still living at home | 1 A problem; 2 A normal fact; 3 A pleasure | 1333 |

## Leaving home: those who have left

| Variable | Description | Values | n |
|---|---|---|---|
| `oppsolo` | Leaving home was an advantage: making decisions on one's own | 1 Yes; 2 No | 1682 |
| `noncontr` | Leaving home was an advantage: no longer being controlled | 1 Yes; 2 No | 1679 |
| `dovefam` | Leaving home was an advantage: fewer duties towards the family | 1 Yes; 2 No | 1681 |
| `litidisc` | Leaving home was an advantage: no more quarrels | 1 Yes; 2 No | 1687 |
| `starpart` | Leaving home was an advantage: being with the partner | 1 Yes; 2 No | 1686 |
| `metprova` | Leaving home was an advantage: putting oneself to the test | 1 Yes; 2 No | 1696 |
| `pesofami` | Leaving home was an advantage: no longer feeling a burden for the family | 1 Yes; 2 No | 1685 |
| `diffsolo` | Leaving home was a disadvantage: having to pay attention to money matters | 1 Yes; 2 No | 1690 |
| `lavodome` | Leaving home was a disadvantage: doing housework | 1 Yes; 2 No | 1700 |
| `mancaff` | Leaving home was a disadvantage: missing parents' and siblings' affection | 1 Yes; 2 No | 1694 |
| `decisolo` | Leaving home was a disadvantage: making decisions on one's own | 1 Yes; 2 No | 1694 |
| `tempolib` | Leaving home was a disadvantage: giving up part of one's free time | 1 Yes; 2 No | 1695 |
| `sostfami` | Leaving home was a disadvantage: still having to give money or care to parents | 1 Yes; 2 No | 1692 |
| `soligeni` | Leaving home was a disadvantage: leaving parents alone | 1 Yes; 2 No | 1683 |
| `aiutcasa` | When the respondent left home, parents helped to get a house | 1 Yes; 2 No | 1700 |
| `ecoreg` | When the respondent left home, parents gave regular economic help | 1 Yes; 2 No | 1701 |
| `ecoocc` | When the respondent left home, parents gave occasional economic help | 1 Yes; 2 No | 1701 |
| `aiutfacc` | When the respondent left home, parents helped with everyday chores | 1 Yes; 2 No | 1702 |
| `aiutfigl` | When the respondent left home, parents helped with childcare | 1 Yes; 2 No | 1658 |
| `consig` | When the respondent left home, parents gave advice, moral support | 1 Yes; 2 No | 1701 |
| `distgeni` | Distance between own dwelling and parents' dwelling | [DIST](#dist) | 1702 |
| `genicomu` | Distance from parents, if in another municipality | 1 Less than 16 km; 2 16 to 50 km; 3 More than 50 km | 590 |
| `distconi` | Distance between own dwelling and the partner's parents' dwelling | [DIST](#dist) | 1534 |
| `conicomu` | Distance from the partner's parents, if in another municipality | 1 Less than 16 km; 2 16 to 50 km; 3 More than 50 km | 546 |
| `genieco` | Received in the last month from own parents: economic help | 1 Yes; 2 No | 1469 |
| `genibam` | Received in the last month from own parents: childcare | 1 Yes; 2 No | 1449 |
| `genidome` | Received in the last month from own parents: help with housework | 1 Yes; 2 No | 1472 |
| `geniburo` | Received in the last month from own parents: help with paperwork (post office, bank) | 1 Yes; 2 No | 1471 |
| `geniext` | Received in the last month from own parents: help with work outside the home | 1 Yes; 2 No | 1472 |
| `parteco` | Received in the last month from partner's parents: economic help | 1 Yes; 2 No | 1462 |
| `partbam` | Received in the last month from partner's parents: childcare | 1 Yes; 2 No | 1441 |
| `partdome` | Received in the last month from partner's parents: help with housework | 1 Yes; 2 No | 1464 |
| `partburo` | Received in the last month from partner's parents: help with paperwork (post office, bank) | 1 Yes; 2 No | 1463 |
| `partext` | Received in the last month from partner's parents: help with work outside the home | 1 Yes; 2 No | 1463 |

## Intentions

Asked depending on the current union status.

| Variable | Description | Values | n |
|---|---|---|---|
| `prevspos` | Expects to marry in the next 3 years (unmarried with a partner) | [LIKELY](#likely) | 950 |
| `migllav` | Decision to marry depends on improvements in work | 1 Not at all; 2 A little; 3 Much; 4 Very much | 700 |
| `miglecon` | Decision to marry depends on improvements in the economic situation | 1 Not at all; 2 A little; 3 Much; 4 Very much | 700 |
| `miglabit` | Decision to marry depends on finding suitable housing | 1 Not at all; 2 A little; 3 Much; 4 Very much | 700 |
| `miglrapp` | Decision to marry depends on consolidating the relationship | 1 Not at all; 2 A little; 3 Much; 4 Very much | 701 |
| `partspos` | Partner thinks you should marry in the next 3 years | 1 Yes; 2 Thinks so; 3 Thinks not; 4 No | 945 |
| `sposcasa` | If the respondent married, parents would help to get a house | 1 Thinks so; 2 Thinks not | 955 |
| `sposrego` | If the respondent married, parents would give regular economic help | 1 Thinks so; 2 Thinks not | 949 |
| `sposocca` | If the respondent married, parents would give occasional economic help | 1 Thinks so; 2 Thinks not | 965 |
| `sposfacc` | If the respondent married, parents would help with everyday chores | 1 Thinks so; 2 Thinks not | 960 |
| `sposfigl` | If the respondent married, parents would help with childcare | 1 Thinks so; 2 Thinks not | 970 |
| `prevconv` | Expects to start cohabiting in the next 3 years (neither married nor cohabiting, with a partner) | [LIKELY](#likely) | 814 |
| `migecopa` | Decision to cohabit depends on improvements in work (the variable names of migecopa and miglavpa suggest that the two items may be swapped) | 1 Not at all; 2 A little; 3 Much; 4 Very much | 455 |
| `miglavpa` | Decision to cohabit depends on improvements in the economic situation (see migecopa) | 1 Not at all; 2 A little; 3 Much; 4 Very much | 454 |
| `migabipa` | Decision to cohabit depends on finding suitable housing | 1 Not at all; 2 A little; 3 Much; 4 Very much | 454 |
| `migrappa` | Decision to cohabit depends on consolidating the relationship | 1 Not at all; 2 A little; 3 Much; 4 Very much | 452 |
| `partconv` | Partner thinks you should cohabit in the next 3 years | 1 Yes; 2 Thinks so; 3 Thinks not; 4 No | 806 |
| `convcasa` | If the respondent started cohabiting, parents would help to get a house | 1 Thinks so; 2 Thinks not | 798 |
| `convrego` | If the respondent started cohabiting, parents would give regular economic help | 1 Thinks so; 2 Thinks not | 810 |
| `convocca` | If the respondent started cohabiting, parents would give occasional economic help | 1 Thinks so; 2 Thinks not | 820 |
| `convfacc` | If the respondent started cohabiting, parents would help with everyday chores | 1 Thinks so; 2 Thinks not | 814 |
| `convfigl` | If the respondent started cohabiting, parents would help with childcare | 1 Thinks so; 2 Thinks not | 821 |
| `prevsolo` | Expects to live alone or with friends in the next 3 years (living with parents, not in a union) | [LIKELY](#likely) | 1267 |
| `migecoso` | Decision to live alone depends on improvements in the economic situation | 1 Not at all; 2 A little; 3 Much; 4 Very much | 659 |
| `miglavso` | Decision to live alone depends on improvements in work | 1 Not at all; 2 A little; 3 Much; 4 Very much | 658 |
| `migabiso` | Decision to live alone depends on availability of a house | 1 Not at all; 2 A little; 3 Much; 4 Very much | 659 |
| `partami` | Partner would favour the respondent living alone or with friends | 1 Yes; 2 Thinks so; 3 Thinks not; 4 No | 696 |
| `solocasa` | If the respondent lived alone or with friends, parents would help to get a house | 1 Thinks so; 2 Thinks not | 1272 |
| `solorego` | If the respondent lived alone or with friends, parents would give regular economic help | 1 Thinks so; 2 Thinks not | 1274 |
| `soloocca` | If the respondent lived alone or with friends, parents would give occasional economic help | 1 Thinks so; 2 Thinks not | 1286 |
| `solofacc` | If the respondent lived alone or with friends, parents would help with everyday chores | 1 Thinks so; 2 Thinks not | 1282 |
| `prevfigl` | Expects to have a(nother) child in the next 3 years (with a partner) | [LIKELY](#likely) | 2235 |
| `migllavf` | Decision to have a child depends on improvements in work | 1 Not at all; 2 A little; 3 Much; 4 Very much | 1335 |
| `miglecof` | Decision to have a child depends on improvements in the economic situation | 1 Not at all; 2 A little; 3 Much; 4 Very much | 1334 |
| `miglabif` | Decision to have a child depends on availability of a house | 1 Not at all; 2 A little; 3 Much; 4 Very much | 1336 |
| `miglcopf` | Decision to have a child depends on consolidating the relationship | 1 Not at all; 2 A little; 3 Much; 4 Very much | 1330 |
| `partfigl` | Partner would like a(nother) child in the next 3 years | 1 Yes; 2 Thinks so; 3 Thinks not; 4 No | 2243 |
| `totfigl` | Number of children wanted without constraints | number | 3012 |
| `realfig` | Number of children realistically expected | number | 2881 |

## Attitudes and religiosity

| Variable | Description | Values | n |
|---|---|---|---|
| `solpart` | Opinion on living apart while in a stable relationship (not cohabiting, not married) | 1 Agree; 2 Disagree | 1575 |
| `provconv` | Opinion on cohabiting as a trial for marriage | 1 Agree; 2 Disagree | 1592 |
| `nomatr` | Opinion on cohabiting without thinking of marriage | 1 Agree; 2 Disagree | 1582 |
| `madrvive` | Mother is alive | 1 Yes; 2 No | 1597 |
| `madrconv` | Mother's reaction to cohabitation before marriage | [REACT](#react) | 1495 |
| `madnomat` | Mother's reaction to cohabitation instead of marriage | [REACT](#react) | 1487 |
| `padrvive` | Father is alive | 1 Yes; 2 No | 1597 |
| `padrconv` | Father's reaction to cohabitation before marriage | [REACT](#react) | 1356 |
| `padnomat` | Father's reaction to cohabitation instead of marriage | [REACT](#react) | 1355 |
| `ritirel` | Current attendance of religious services | [RELIG](#relig) | 3079 |
| `rel16an` | Attendance of religious services at age 16 | [RELIG](#relig) | 3060 |
| `mad16an` | Mother's attendance of religious services when the respondent was 16 | [RELIG](#relig) | 2958 |
| `padan` | Father's attendance of religious services when the respondent was 16 | [RELIG](#relig) | 2926 |
| `gentfid` | Most people can be trusted | [AGREE4](#agree4) | 3061 |
| `riscfut` | When I think of my future I see it full of risks and unknowns | [AGREE4](#agree4) | 3062 |
| `esppres` | Experiencing things now is more important than planning the future | [AGREE4](#agree4) | 3048 |
| `scelsemp` | No choice in life is forever, one can always go back | [AGREE4](#agree4) | 3054 |

## Current family and family of origin

| Variable | Description | Values | n |
|---|---|---|---|
| `propcasa` | Tenure of the current dwelling | [HOUSE](#house) | 3073 |
| `fratsore` | Has living brothers and/or sisters | 1 Yes; 2 No | 3082 |
| `quanfrat` | Number of living brothers and sisters | number | 2537 |
| `sesfra00-sesfra19` | Sex of the 1st, ..., 20th sibling | 1 Male; 2 Female | 2529-0 |
| `anno00-anno19` | Year of birth of the 1st, ..., 20th sibling | year (4 digits) | 2444-0 |
| `uscito00-uscito19` | Sibling lives with the parents | 1 Yes; 2 No | 2514-0 |
| `annous00-annous19` | Year since the sibling no longer lives with the parents | year (4 digits) | 1262-0 |
| `motivo00-motivo19` | Why the sibling stopped living with the parents | 1 Study; 2 Work; 3 Marriage; 4 Cohabitation; 5 Other | 1441-0 |
| `vivi16an` | Province or country of residence at age 16 | free text | 3083 |
| `gensep` | Parents have separated | 1 Yes; 2 No; 3 Has no parents | 3082 |
| `annosep` | Year of the parents' separation | year (4 digits) | 146 |
| `condpadr` | Father's condition when the respondent was 16 | [PARLAB](#parlab) | 3003 |
| `condmadr` | Mother's condition when the respondent was 16 | [PARLAB](#parlab) | 3017 |
| `lavpadre` | Father's job when the respondent was 16: type | 1 Employee; 2 Self-employed; 3 Other | 2921 |
| `dippadr` | Father: position as employee | [EMP](#emp) | 2037 |
| `dippspec` | Father: other employee, specify | free text | 17 |
| `autopadr` | Father: type of self-employment | [SELF](#self) | 843 |
| `autpspec` | Father: other self-employed, specify | free text | 5 |
| `lavmadre` | Mother's job when the respondent was 16: type | 1 Employee; 2 Self-employed; 3 Other | 1322 |
| `dipmadr` | Mother: position as employee | [EMP](#emp) | 1026 |
| `dipmspec` | Mother: other employee, specify | free text | 5 |
| `automadr` | Mother: type of self-employment | [SELF](#self) | 276 |
| `autmspec` | Mother: other self-employed, specify | free text | 3 |
| `titpadre` | Father's educational qualification | [EDU9](#edu9) | 2922 |
| `titmadre` | Mother's educational qualification | [EDU9](#edu9) | 2955 |
| `nascpadr` | Father's year of birth | year (4 digits) | 2905 |
| `nascmadr` | Mother's year of birth | year (4 digits) | 2922 |
| `dovepadr` | Father's province or country of birth | free text | 3042 |
| `dovemadr` | Mother's province or country of birth | free text | 3042 |

## Sexuality

| Variable | Description | Values | n |
|---|---|---|---|
| `rappsess` | Has ever had complete sexual intercourse | 1 Yes; 2 No | 1481 |
| `etasess` | Age at first complete sexual intercourse | age in years | 2580 |
| `genpar` | Sex of the current partner | 1 Male; 2 Female | 2245 |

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
| <a id="commute"></a>`COMMUTE` | 1 Lives in another dwelling near the place of work/study; 2 Daily commuter; 3 Goes there now and then; 4 Lives in the same town |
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
