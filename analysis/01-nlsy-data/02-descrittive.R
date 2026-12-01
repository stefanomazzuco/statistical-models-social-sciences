## ===========================================================================
## analysis/01-nlsy-data/02-descrittive.R
## NLSY79 marriage durations: descriptive statistics.
## Tables are saved in output/tables (prefix nlsy_).
## ===========================================================================

source("R/model_helpers.R")

divorce <- readRDS("data/processed/nlsy_divorce_clean.rds")

## marriages and divorces by birth cohort
tab <- aggregate(cbind(marriages = 1, divorces = event, second.marriage = MAR2,
                       cohabited = COHA) ~ BIRTY2, data = divorce, FUN = sum)
tab$pct.divorced <- round(100 * tab$divorces / tab$marriages, 1)
save_table(tab, "nlsy_marriages_by_cohort")
tab

## covariates: means of the binary variables and summary of the continuous ones
bin <- c("FEMALE", "BLACK", "HISPANIC", "MOTH_EDU", "FATH_EDU", "CATHOLIC",
         "PROTEST", "OTH_REL", "INTACT", "RURAL", "COHA", "MAR2", "PRECHLD")
cont <- c("AGEMAR", "MARDUR", "SIBLINGS", "COHADUR", "nkids")
desc <- rbind(
  data.frame(variable = bin, mean = sapply(divorce[bin], mean, na.rm = TRUE),
             min = NA, max = NA),
  data.frame(variable = cont, mean = sapply(divorce[cont], mean, na.rm = TRUE),
             min = sapply(divorce[cont], min, na.rm = TRUE),
             max = sapply(divorce[cont], max, na.rm = TRUE)))
desc[, -1] <- round(desc[, -1], 3)
rownames(desc) <- NULL
save_table(desc, "nlsy_covariates")
desc
