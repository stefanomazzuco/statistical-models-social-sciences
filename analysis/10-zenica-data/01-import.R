## ===========================================================================
## analysis/10-zenica-data/01-import.R
## Italy's penalty takers at Zenica (2026): import and description.
##
##   input : data/raw/zenica_penalties.csv
##   output: data/processed/zenica_penalties_clean.rds
##           output/tables/zenica_records.csv
## ===========================================================================

source("R/clean_data.R")
source("R/model_helpers.R")

Z <- build_zenica("data/raw/zenica_penalties.csv")
Z[, c("player", "scored", "taken", "mle", "status", "shootout_order",
      "shootout_scored")]

## A multiple estimation problem: one probability theta_i per player, each
## estimated from very few kicks.
## - No pooling (MLE y_i/n_i): undefined for 4 players on the pitch (n = 0),
##   absurd for players with 1-3 kicks (100% or 0%).
## - Complete pooling: everybody gets the team average.
## - Borrowing strength: estimate each theta_i using the data of all players.
table(kicks = cut(Z$taken, c(-1, 0, 3, 10, Inf),
                  labels = c("0", "1-3", "4-10", "> 10")), Z$status)

## team average per kick (target of the shrinkage) vs average of the
## percentages, which gives 1 kick the same weight as 28 kicks
c(per.kick   = sum(Z$scored) / sum(Z$taken),
  per.player = mean(Z$mle, na.rm = TRUE))

saveRDS(Z, "data/processed/zenica_penalties_clean.rds")
save_table(Z[, c("player", "name", "status", "scored", "taken", "mle",
                 "shootout_order", "shootout_scored")], "zenica_records")
