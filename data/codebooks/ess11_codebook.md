# ESS Round 11 and Eurostat: attitudes towards immigrants in European regions

## 1. ESS Round 11 subset (not in the repository)

**File:** `data/external/ESS11e04_2-subset.csv`, 50,116 respondents in 30
countries, 35 variables.

**Source:** European Social Survey European Research Infrastructure
(ESS ERIC) (2026), *ESS11 - integrated file, edition 4.2*, Sikt - Norwegian
Agency for Shared Services in Education and Research,
doi:[10.21338/ess11e04_2](https://doi.org/10.21338/ess11e04_2).

The data are free, but they are distributed only through the ESS Data Portal
(registration required) and are **not included in this repository**. To
obtain the file:

1. Go to <https://ess.sikt.no/en/datafile/242aaa39-3bbb-40f5-98bf-bfb1ce53d8ef>
   (*ESS11 - integrated file, edition 4.2*) and log in.
2. Either download a subset in CSV format with the 35 variables listed in
   `analysis/21-ess-data/00-prepare-ess-subset.R`, and save it as
   `data/external/ESS11e04_2-subset.csv`; or download the whole file in CSV
   format as `data/external/ESS11e04_2.csv` and run that script.

The full codebook of the 35 variables, with question wording and all
categories, is [`ESS11e04_2-subset_codebook.html`](ESS11e04_2-subset_codebook.html)
(produced by the ESS Data Portal). Region names are in
[`ess11_region_names.csv`](ess11_region_names.csv) (taken from the same
codebook, only the regions in the data).

### Variables used in the analysis

| Variable | Description | Values |
|---|---|---|
| `idno` | respondent identifier (unique within country) | |
| `cntry` | country | ISO 3166 code (GR for Greece; region codes use EL) |
| `region` | region of residence | NUTS code; the level is in `regunit` |
| `regunit` | NUTS level of `region` | 1 (CY, DE, IT), 3 (BG, EE, FI, HR, HU, IE, IS, LT, SI, SK), 2 elsewhere |
| `imbgeco` | immigration bad or good for the country's economy | 0 = bad ... 10 = good |
| `imueclt` | country's cultural life undermined or enriched by immigrants | 0 = undermined ... 10 = enriched |
| `imwbcnt` | immigrants make the country a worse or better place to live | 0 = worse ... 10 = better |
| `brncntr` | born in the country | 1 = yes, 2 = no |
| `gndr` | gender | 1 = male, 2 = female |
| `agea` | age, calculated | years; 999 = not available |
| `domicil` | domicile, respondent's description | 1 = big city, 2 = suburbs or outskirts of big city, 3 = town or small city, 4 = country village, 5 = farm or home in countryside |
| `eduyrs` | years of full-time education completed | years |
| `mnactic` | main activity in the last 7 days, all respondents | see the HTML codebook (used only in an exercise) |

Missing values: 7, 8, 9 (one-digit variables), 77, 88, 99 (two-digit
variables) and 999 (`agea`) are refusal, don't know and no answer.

Not used in the analysis, but in the subset: the other immigration items
(`imsmetn`, `imdfetn`, `impcntr`), citizenship and parents' country of birth
(`ctzcntr`, `facntr`, `mocntr`), ES-ISCED education of the respondent and of
the parents (`eisced`, `eiscedf`, `eiscedm`), `mainact`, household income
decile (`hinctnta`), weights (`dweight`, `pspwght`, `pweight`, `anweight`)
and design variables (`prob`, `stratum`, `psu`).

### Derived variables (`data/processed/ess_attitudes_clean.rds`, element `d`)

Built by `build_ess_attitudes()` in `R/clean_data.R`. Sample: native-born
respondents (`brncntr` = 1) aged 18 or more, with valid attitude score,
education, gender and domicile, living in a region with Eurostat data:
36,957 respondents, 291 regions, 26 countries (the United Kingdom, Israel,
Montenegro and Ukraine have no Eurostat data).

| Variable | Description |
|---|---|
| `att` | attitude score: mean of `imbgeco`, `imueclt`, `imwbcnt` (at least two valid items); 0-10, higher = more positive. Cronbach's alpha 0.88 |
| `eduyrs` | years of education, top-coded at 25 |
| `edu_c` | `eduyrs` - 13 |
| `female` | 1 = female, 0 = male |
| `age10` | (age - 50) / 10 |
| `urban` | city (`domicil` 1-2), town (3), rural (4-5) |
| `reg` | region identifier, `cntry_region` (e.g. `ES_ES64`) |
| `for_share` | share of foreign citizens in the regional labour force (see below) |
| `for10` | 10 × `for_share`: a unit is 10 percentage points |

The element `regions` has one row per ESS region: `cntry`, `region`,
`region_name`, `for_share`, `level` (how the share was matched), `reg`,
`n` (respondents in the analysis file).

## 2. Eurostat: foreign citizens in the regional labour force

**File:** `data/raw/eurostat_foreigners.csv` (in the repository).

**Source:** Eurostat, Labour Force Survey, table `lfst_r_lfsd2pwn`, 2023,
labour force aged 15-74, thousands, by citizenship and NUTS region
(classification NUTS 2024).

| Column | Description |
|---|---|
| `citizen` | `TOTAL`; `NAT` (nationals); `FOR` (foreign citizens); `EU27_2020_FOR` and `NEU27_2020_FOR` (citizens of another EU country / of a non-EU country); `STLS` (stateless); `NRP` (no response) |
| `geo` | NUTS code (country, NUTS-1, NUTS-2) or aggregate (`EU27_2020`, `EA21`) |
| `TIME_PERIOD` | 2023 |
| `OBS_VALUE` | thousands of people; empty when not published |
| `OBS_FLAG` | `u` = low reliability, `d` = definition differs, `b` = break in series |

The share of foreign citizens is `FOR / TOTAL`; when `FOR` is suppressed it
is computed as `(TOTAL - NAT) / TOTAL` (`read_eurostat_foreigners()` in
`R/clean_data.R`).

**Matching with the ESS regions** (`ess_region_share()`):

- same NUTS code if available (152 regions), otherwise the NUTS-2 parent
  (139 regions, all with NUTS-3 codes);
- the ESS uses NUTS 2016/2021 codes for Portugal and the Netherlands: the old
  codes are rebuilt by aggregating the NUTS 2024 regions (PT16 = PT19,
  PT17 = PT1A + PT1B, PT18 = PT1C, NL31 = NL35, NL33 = NL36). The Portuguese
  correspondence is approximate, because the 2024 revision also moved
  municipalities between regions (PT1D, Oeste e Vale do Tejo, is not used).

**Known problems.** Many counts for small regions are flagged as of low
reliability, and in several regions (Bulgaria, Croatia, Serbia, Slovakia, parts of Hungary and Poland: below 1%) the
number of foreigners is so small that the computed share is close to zero.
