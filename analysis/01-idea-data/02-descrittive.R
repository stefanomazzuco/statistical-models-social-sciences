## ===========================================================================
## analysis/01-idea-data/02-descrittive.R
## IDEA Giovani survey: descriptive statistics of the processed data sets.
## Tables are saved in output/tables (prefix idea_).
## ===========================================================================

source("R/model_helpers.R")

jobs <- readRDS("data/processed/idea_jobs_clean.rds")
home <- readRDS("data/processed/idea_leaving_home_clean.rds")

## --- Job episodes -------------------------------------------------------------
## episodes by order and outcome
tab <- as.data.frame.matrix(table(episode = jobs$NOJ, ended = jobs$EVENT))
save_table(cbind(episode = rownames(tab), tab), "idea_jobs_episodes")

## duration (months) and experience by type of contract
desc <- aggregate(cbind(DUR, lfx, EVENT) ~ contract, data = jobs,
                  FUN = function(x) round(mean(x), 2))
desc$n <- as.vector(table(jobs$contract)[desc$contract])
save_table(desc, "idea_jobs_by_contract")
desc

## --- Leaving the parental home ---------------------------------------------------
## reasons for leaving by cohort (counts and % among those who left)
cnt <- table(home$reason, home$cohort)
pct <- round(100 * prop.table(cnt[-1, ], 2), 1)
tab <- data.frame(reason = rownames(cnt), unclass(cnt), check.names = FALSE)
tab <- merge(tab, data.frame(reason = rownames(pct),
                             setNames(as.data.frame.matrix(pct),
                                      paste0("%", colnames(pct))),
                             check.names = FALSE),
             by = "reason", all.x = TRUE, sort = FALSE)
save_table(tab, "idea_home_reasons_by_cohort")
tab

## sample selection
sel <- readRDS("data/processed/idea_leaving_home_clean.rds")
save_table(data.frame(step = names(attr(sel, "selection")),
                      n = attr(sel, "selection")), "idea_home_selection")
