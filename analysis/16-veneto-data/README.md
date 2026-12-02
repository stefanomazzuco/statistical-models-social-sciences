# Veneto municipalities: mortality data

**Question.** How reliable are the death rates of small municipalities, and
can they borrow strength from the others (small area estimation)?

`01-import.R` reads deaths and population by municipality and age class in
2018 (563 municipalities; see the
[codebook](../../data/codebooks/veneto_mortality_codebook.md)) and computes,
for each municipality, the crude death rate and its coefficient of
variation, CV = 1/√deaths for a Poisson count. With the Statistics Canada
thresholds, 351 rates are acceptable (≥ 37 deaths), 182 marginal and 30
unacceptable (≤ 9 deaths).

**Warning.** The population counts of the file are not consistent with the
resident population (they sum to 8.0 million, against 4.9 million residents)
and some age classes are missing for many municipalities: see "Known
problems" in the codebook. The analyses reproduce the book, but the exposure
should be rebuilt from the ISTAT sources.
