# External data (not in the repository)

Files that are too large, or cannot be redistributed, and must be downloaded
by the user into this folder. Everything here except this README is ignored
by git.

| Needed for | What to download | Where |
|---|---|---|
| Rebuilding `data/raw/poststrat_acs2016.csv` (optional: the table is in the repository) | IPUMS USA extract of the 2016 ACS (1-year) with STATEFIP, AGE, SEX, RACE, HISPAN, EDUC, CITIZEN: the `.dat.gz` and the `.xml` (DDI) files | <https://usa.ipums.org> (free registration). Step-by-step instructions in `analysis/14-us-election-data/00-prepare-from-ipums-anes.R` |
| Rebuilding `data/raw/anes2016_mrp.csv` (optional) | `anes_timeseries_2016.dta` | <https://electionstudies.org> (2016 Time Series Study, free registration) |
| Spatial BYM2 model of Veneto mortality (`analysis/18-veneto-bym`) | ISTAT boundaries at 1 January 2018, non-generalised version (`Limiti01012018.zip`); unzip here so that `data/external/Limiti01012018/Com01012018/Com01012018_WGS84.shp` exists | <https://www.istat.it/it/archivio/222527> |
