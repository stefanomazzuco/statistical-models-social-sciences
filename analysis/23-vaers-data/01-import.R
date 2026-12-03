## ===========================================================================
## analysis/23-vaers-data/01-import.R
## VAERS: reports of adverse events after a COVID-19 vaccine, 2021.
##
##   input : data/external/VAERS_SUBSET.csv  (NOT in the repository:
##                                          see data/external/README.md)
##   output: data/processed/vaers_clean.rds (not in the repository either)
## ===========================================================================

source("R/clean_data.R")
source("R/model_helpers.R")

v <- build_vaers("data/external/VAERS_SUBSET.csv")

## 62,616 reports (the 27,384 empty rows of the file are dropped)
nrow(v)

## life-threatening events by manufacturer
tab <- as.data.frame.matrix(table(v$manu, v$Event))
tab <- data.frame(manufacturer = rownames(tab), reports = tab[, 1] + tab[, 2],
                  life_threatening = tab[, 2],
                  share = round(tab[, 2] / (tab[, 1] + tab[, 2]), 4),
                  covid = round(as.vector(tapply(v$Covid, v$manu, mean)), 4),
                  median_age = as.vector(tapply(v$AGE_YRS, v$manu, median, na.rm = TRUE)))
tab
save_table(tab, "vaers_by_manufacturer")

## the time to a life-threatening event is short: a sixth of the events on day 1
summary(v$time[v$Event == 1])
table(cut(v$time[v$Event == 1], c(0, 1, 7, 30, 100, 200)))

saveRDS(v, "data/processed/vaers_clean.rds")
