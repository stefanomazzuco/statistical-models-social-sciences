## ===========================================================================
## analysis/14-us-election-data/01-import.R
## US presidential election 2016: survey, results and post-stratification.
##
##   input : data/raw/anes2016_mrp.csv, data/raw/us_pres_2012_2016_state.csv,
##           data/raw/poststrat_acs2016.csv
##   output: data/processed/election2016_clean.rds (list: anes, res, ps, nat_true)
## ===========================================================================

source("R/clean_data.R")
source("R/model_helpers.R")

e <- build_election2016("data/raw")
anes <- e$anes; res <- e$res; ps <- e$ps

## the survey: 2,946 respondents with a two-party vote intention
nrow(anes)
## state samples are tiny
n_state <- table(anes$state)
summary(as.numeric(n_state))
names(n_state)[n_state < 10]

## nationally ANES overstates Clinton
round(100 * c(ANES.unweighted = mean(anes$clinton),
              ANES.weighted   = weighted.mean(anes$clinton, anes$weight),
              certified       = e$nat_true), 1)

## post-stratification table: 51 states x 2 x 4 x 4 x 4 = 6,528 possible
## cells; empty cells are absent
c(cells = nrow(ps), possible = 51 * 2 * 4 * 4 * 4,
  eligible.adults.millions = sum(ps$N) / 1e6)

tab <- data.frame(state = res$state, n = as.vector(n_state[res$state]),
                  raw = round(as.vector(tapply(anes$clinton, anes$state, mean)[res$state]), 3),
                  clinton16 = res$clinton16, obama12 = res$obama12)
save_table(tab, "election2016_states")

saveRDS(e, "data/processed/election2016_clean.rds")
