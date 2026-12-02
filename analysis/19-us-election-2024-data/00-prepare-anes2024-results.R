## ===========================================================================
## analysis/19-us-election-2024-data/00-prepare-anes2024-results.R
## Builds the two files of the 2024 election analysis from the original data,
## which are not in the repository and must be saved in data/external/:
##
##  1. ANES 2024 Time Series Study, preliminary release of the pre-election
##     data (19 February 2025), CSV version:
##       anes_timeseries_2024_csv_20250219.csv
##     from https://electionstudies.org (free registration).
##     -> data/raw/anes2024_state.csv
##
##  2. County-level presidential results 2020 and 2024 by T. McGovern,
##     https://github.com/tonmcg/US_County_Level_Election_Results_08-24
##     (files 2020_ and 2024_US_County_Level_Presidential_Results.csv, saved
##     in data/external/US_County_Level_Election_Results_08-24/; the 2024
##     data were scraped from Fox News, and the national totals differ from
##     the certified ones by about 0.01%).
##     -> data/raw/us_pres_2020_2024_state.csv
##
## The outputs are already in data/raw/. Run from the project root.
## ===========================================================================

anes_file <- "data/external/anes_timeseries_2024_csv_20250219.csv"
res_dir   <- "data/external/US_County_Level_Election_Results_08-24"

## --- 1. ANES 2024: two-party vote (early vote or intention) by state ------------------
if (file.exists(anes_file)) {
  d <- read.csv(anes_file, check.names = FALSE)
  ## V241039: for whom R voted (early voters); V241043: for whom R intends to
  ## vote; 1 = Harris, 2 = Trump. Other candidates, don't know, refused: NA.
  vote <- ifelse(d$V241039 %in% 1:2, d$V241039,
                 ifelse(d$V241043 %in% 1:2, d$V241043, NA))
  rec <- function(x, codes, labels) {
    out <- rep(NA_character_, length(x))
    for (i in seq_along(labels)) out[x %in% codes[[i]]] <- labels[i]
    out
  }
  anes <- data.frame(
    id     = d$V240001,
    state  = d$V243001,                        # sample location state
    harris = as.integer(vote == 1),
    early  = as.integer(d$V241039 %in% 1:2),   # had already voted
    female = ifelse(d$V241550 %in% 1:2, as.integer(d$V241550 == 2), NA),
    age    = as.character(cut(ifelse(d$V241458x >= 18, d$V241458x, NA),
                              c(17, 29, 44, 64, Inf),
                              labels = c("18-29", "30-44", "45-64", "65+"))),
    race   = rec(d$V241501x, list(1, 2, 3, 4:6),
                 c("White", "Black", "Hispanic", "Other")),
    educ   = rec(d$V241465x, list(1:2, 3, 4, 5),
                 c("HS or less", "Some college", "BA", "Postgrad")),
    weight = d$V240103a)                       # FTF + web, preliminary weight
  ## two-party voters with a known state (the 244 paper questionnaires have no
  ## state and no FTF/web weight)
  anes <- anes[!is.na(vote) & anes$state != "", ]
  write.csv(anes, "data/raw/anes2024_state.csv", row.names = FALSE)
  cat("ANES 2024:", nrow(anes), "respondents in", length(unique(anes$state)), "states\n")
}

## --- 2. State results 2020 and 2024 from the county files ----------------------------
if (dir.exists(res_dir)) {
  st <- function(year) {
    x <- read.csv(file.path(res_dir, sprintf("%d_US_County_Level_Presidential_Results.csv", year)))
    aggregate(cbind(votes_dem, votes_gop, total_votes) ~ state_name, data = x, FUN = sum)
  }
  r24 <- st(2024); r20 <- st(2020)
  abb <- setNames(c(state.abb, "DC"), c(state.name, "District of Columbia"))
  res <- data.frame(state = abb[r24$state_name],
                    dem24 = r24$votes_dem, rep24 = r24$votes_gop,
                    total24 = r24$total_votes)
  res$harris24 <- round(res$dem24 / (res$dem24 + res$rep24), 5)
  m <- match(res$state, abb[r20$state_name])
  res$biden20 <- round(r20$votes_dem[m] / (r20$votes_dem[m] + r20$votes_gop[m]), 5)
  res <- res[order(res$state), ]
  stopifnot(nrow(res) == 51, !anyNA(res))
  write.csv(res, "data/raw/us_pres_2020_2024_state.csv", row.names = FALSE)
  cat("national Harris two-party share:", sum(res$dem24) / sum(res$dem24 + res$rep24), "\n")
}
