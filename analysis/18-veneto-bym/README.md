# Veneto municipalities: spatial BYM2 model (book chapter 10)

Scripts: `01-modelli.R` (models), `02-grafici.R` (maps).

**Requirements** (not in the repository, see `data/external/README.md`):

- the **INLA** package, which is not on CRAN:
  `install.packages("INLA", repos = c(getOption("repos"), INLA = "https://inla.r-inla-download.org/R/stable"), dep = TRUE)`;
- the **ISTAT boundaries** of the municipalities at 1 January 2018
  (non-generalised, `Com01012018_WGS84.shp`) from
  <https://www.istat.it/it/archivio/222527>, unzipped into `data/external/`.

**Model.** On municipal totals, with the share of the population aged 65+ as
covariate:

log μ_i = log P_i + β_0 + β_1 share65_i + b_i,

- GLMM: b_i ~ N(0, σ²), exchangeable (borrow from all the municipalities);
- BYM2: b_i = σ(√(1−φ) v_i + √φ u_i), with v_i unstructured and u_i an
  intrinsic CAR effect (borrow from the neighbours, municipalities sharing a
  border); φ is the share of the variance that is spatial.

**Steps.** The municipalities merged after 1 January 2018 are united in the
map and the names are matched ignoring accents; the neighbourhood graph is
built with `spdep::poly2nb()`. Moran's I tests the spatial correlation of
the GLMM random effects. In INLA's `bym2` model the first n rows of
`summary.random$idx` are the total area effect b_i and the next n its spatial
part u_i (the two must not be added).

Note: this analysis could not be run when the repository was prepared
(INLA and the ISTAT boundaries were not available); the data preparation
steps have been checked on a mock map.
