# Veneto municipalities, 2018: codebook of `Mortality_mun_Veneto_2018.csv`

Raw file `data/raw/Mortality_mun_Veneto_2018.csv` (**latin-1 encoded**):
deaths and resident population by municipality and age class, Veneto
(Italy), 2018. 9,551 rows, **563 municipalities**, 49,657 deaths. Used for
small area estimation of mortality: Poisson and negative binomial GLMMs
(`analysis/17-veneto-glmm`) and the spatial BYM2 model
(`analysis/18-veneto-bym`).

## Variables

| Variable | Description | Values |
|---|---|---|
| (first column, unnamed) | Row number | |
| `CL_ETA2` | Age class | 0 = age 0, 1 = 1-4, 2 = 5-9, ..., k = 5(k−1) to 5k−1, ..., 20 = 95-99, 21 = 100+ |
| `Municipality` | Name of the municipality (municipalities as at the end of 2018 / early 2019) | 563 names, some with accented characters |
| `T_18` | Deaths in 2018 | 0-61 |
| `Tot.Maschi18` | Resident population, males | |
| `Tot.Femmine18` | Resident population, females | |

Note on the age classes: class 14 is 65-69 and class 15 is 70-74, so the
share of people aged 65+ uses `CL_ETA2 >= 14`. The book slides compute
`share65` with `CL_ETA2 >= 15`, which is the share aged **70+**; the
processed data contain both (`share65`, `share70`).

## Known problems — check before using the population

- **The population counts are not consistent with the resident population of
  Veneto.** They sum to 8.04 million, against about 4.9 million residents in
  2018. The largest municipalities have about twice their population
  (Venezia 529,158, Verona 520,250, Padova 422,420), while some very small
  ones have less (Laghi: 83).
- **Many municipalities have no row for some age classes**, mostly the
  youngest ones (e.g. age 1-4 is present for 152 municipalities only), and
  155 rows have zero population but contain 65 deaths.
- The deaths (49,657) are consistent with the total deaths in Veneto in 2018.

The problem most likely arose when deaths and population were merged in
building the file. Since the population is the exposure (offset) of all the
models, the relative risks of the municipalities can be biased. The file
should be rebuilt from the ISTAT sources (deaths by municipality and age,
and the resident population at 1 January 2018 by municipality, sex and age,
<https://demo.istat.it>).

## Processed data

Created by `analysis/16-veneto-data/01-import.R` with
`read_veneto_mortality()` and `build_veneto_municipalities()`
(`R/clean_data.R`):

`data/processed/veneto_mortality_clean.rds`, one row per municipality ×
age class: `municipality` (UTF-8), `age_class` (as `CL_ETA2`), `age`
(factor with labels 0, 1-4, ..., 100+), `deaths`, `pop_m`, `pop_f`,
`PY` = `pop_m + pop_f` (exposure, an approximation of the person-years).

`data/processed/veneto_municipalities_clean.rds`, one row per municipality:

| Variable | Description |
|---|---|
| `municipality` | name (UTF-8) |
| `deaths`, `PY` | total deaths and population |
| `share65`, `share70` | share of the population aged 65+ and 70+ |
| `rate` | crude death rate, `deaths / PY` |
| `cv` | coefficient of variation of the crude rate, 1/√deaths (Poisson) |
| `cv_class` | Statistics Canada reliability class: Acceptable (CV ≤ 16.5%, ≥ 37 deaths), Marginal (16.5%-33.3%), Unacceptable (> 33.3%, ≤ 9 deaths) |

## External data: municipal boundaries (not in the repository)

The spatial model needs the ISTAT boundaries of the municipalities at
1 January 2018 (non-generalised version, WGS84 UTM32N, file
`Com01012018_WGS84.shp`), from <https://www.istat.it/it/archivio/222527>.
Unzip them into `data/external/` (see `data/external/README.md`). The
municipalities merged after that date (Borgo Valbelluna, Borgo Veneto,
Colceresa, Lusiana Conco, Barbarano Mossano, Pieve del Grappa, Valbrenta) are
united, and Negrar is renamed Negrar di Valpolicella, by
`analysis/18-veneto-bym/01-modelli.R`.
