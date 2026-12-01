## ===========================================================================
## analysis/01-nlsy-data/01-import.R
## NLSY79 marriage durations: from the raw file to the processed data set.
##
##   input : data/raw/divorce_NLSY.csv
##   output: data/processed/nlsy_divorce_clean.rds   (one row per marriage)
##
## Run from the project root (open the .Rproj file in RStudio).
## ===========================================================================

source("R/clean_data.R")

divorce <- build_nlsy_divorce("data/raw/divorce_NLSY.csv")

nrow(divorce)                    # marriages
length(unique(divorce$ID))       # individuals
table(table(divorce$ID))         # individuals with 1 or 2 marriages in the data
table(event = divorce$event, second.marriage = divorce$MAR2)
sum(is.na(divorce$AGEMAR))       # impossible ages at marriage set to NA

saveRDS(divorce, "data/processed/nlsy_divorce_clean.rds")
