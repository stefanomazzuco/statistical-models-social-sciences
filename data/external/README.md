# External data (not in the repository)

Files that are too large, or cannot be redistributed, and must be downloaded
by the user into this folder. Everything here except this README is ignored
by git.

| Needed for | What to download | Where |
|---|---|---|
| Rebuilding `data/raw/poststrat_acs2016.csv` (optional: the table is in the repository) | IPUMS USA extract of the 2016 ACS (1-year) with STATEFIP, AGE, SEX, RACE, HISPAN, EDUC, CITIZEN: the `.dat.gz` and the `.xml` (DDI) files | <https://usa.ipums.org> (free registration). Step-by-step instructions in `analysis/14-us-election-data/00-prepare-from-ipums-anes.R` |
| Rebuilding `data/raw/anes2016_mrp.csv` (optional) | `anes_timeseries_2016.dta` | <https://electionstudies.org> (2016 Time Series Study, free registration) |
| Spatial BYM2 model of Veneto mortality (`analysis/18-veneto-bym`) | ISTAT boundaries at 1 January 2018, non-generalised version (`Limiti01012018.zip`); unzip here so that `data/external/Limiti01012018/Com01012018/Com01012018_WGS84.shp` exists | <https://www.istat.it/it/archivio/222527> |
| Rebuilding `data/raw/anes2024_state.csv` (optional) | ANES 2024 Time Series, preliminary pre-election release, CSV: `anes_timeseries_2024_csv_20250219.csv` | <https://electionstudies.org> (free registration) |
| Rebuilding `data/raw/us_pres_2020_2024_state.csv` (optional) | `2020_` and `2024_US_County_Level_Presidential_Results.csv`, in a subfolder `US_County_Level_Election_Results_08-24/` | <https://github.com/tonmcg/US_County_Level_Election_Results_08-24> |
| **Lab 4 and `analysis/21-ess-data`, `22-ess-multilevel` (required)** | ESS11 - integrated file, edition 4.2, CSV: either a subset with the 35 variables listed in `analysis/21-ess-data/00-prepare-ess-subset.R`, saved as `ESS11e04_2-subset.csv`, or the whole file `ESS11e04_2.csv` (then run that script) | ESS Data Portal, <https://ess.sikt.no/en/datafile/242aaa39-3bbb-40f5-98bf-bfb1ce53d8ef> (free registration); doi:10.21338/ess11e04_2 |
| **Lab 1, second example, and `analysis/23-vaers-data`, `24-vaers-km` (required)** | `VAERS_SUBSET.csv`, the course subset of the 2021 VAERS reports of adverse events after COVID-19 vaccines (66 MB, too large for the repository). A similar file can be built from the original 2021 files (`2021VAERSDATA.csv`, `2021VAERSVAX.csv`, `2021VAERSSYMPTOMS.csv`, saved here) with `analysis/23-vaers-data/00-prepare-vaers-subset.R`; the rows will differ, because the subset is a sample | VAERS, <https://vaers.hhs.gov/data/datasets.html> (no registration) |
| **Lab 5 and `analysis/25-contracept-data`, `26-contracept-multistate` (required)** | `contracept.csv`, a sub-sample of the 1997 Indonesia DHS contraceptive histories used by Steele, Goldstein and Browne (2004), in six-month intervals (see the [codebook](../codebooks/contracept_codebook.md)). The original data, the Indonesia 1997 Standard DHS (women's individual recode, with the contraceptive calendar), must be requested from The DHS Program; the construction of the episodes is described in the appendix of Steele et al. (2004) | The DHS Program, <https://dhsprogram.com> (free registration and approval of a short project description) |
