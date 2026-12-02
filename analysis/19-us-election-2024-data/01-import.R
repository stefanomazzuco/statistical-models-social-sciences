## ===========================================================================
## analysis/19-us-election-2024-data/01-import.R
## US presidential election 2024: ANES survey and state results.
##
##   input : data/raw/anes2024_state.csv, data/raw/us_pres_2020_2024_state.csv
##   output: data/processed/election2024_clean.rds (list: anes, res, nat_true)
## ===========================================================================

source("R/clean_data.R")
source("R/model_helpers.R")

e <- build_election2024("data/raw")
anes <- e$anes; res <- e$res

## 2,490 two-party voters (early vote or intention) in 50 states: Wyoming has
## no respondent, Vermont 2, Alaska 3
n_state <- table(anes$state)
summary(as.numeric(n_state))
sort(n_state)[1:8]

## nationally the (preliminary) ANES overstates Harris
round(100 * c(ANES.unweighted = mean(anes$harris),
              ANES.weighted   = weighted.mean(anes$harris, anes$weight),
              result          = e$nat_true), 1)

tab <- data.frame(state = res$state, n = as.vector(n_state[res$state]),
                  raw = round(as.vector(tapply(anes$harris, anes$state, mean)[res$state]), 3),
                  harris24 = res$harris24, biden20 = res$biden20)
save_table(tab, "election2024_states")
saveRDS(e, "data/processed/election2024_clean.rds")
