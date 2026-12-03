## ===========================================================================
## analysis/25-contracept-data/01-import.R
## Contraceptive use dynamics in Indonesia (sub-sample of the 1997 IDHS data
## analysed by Steele, Goldstein and Browne 2004), already in discrete-time
## format: one record per six-month interval of an episode.
##
##   input : data/external/contracept.csv  (NOT in the repository:
##                                        see data/external/README.md)
##   output: data/processed/contracept_clean.rds (list: cc, use, non)
##           (not in the repository either)
## ===========================================================================

source("R/clean_data.R")

cc <- build_contracept("data/external/contracept.csv")

## 33,278 six-month intervals, 11,745 episodes, 4,422 women
c(records = nrow(cc$cc), women = length(unique(cc$cc$woman)),
  episodes = nrow(unique(cc$cc[, c("woman", "episode")])))

## outcome by origin state: y = 1 no event, 2 discontinuation / start of use,
## 3 switch (use episodes only)
table(state = cc$cc$state, y = cc$cc$y)

## episodes per woman: repeated events identify the frailties
summary(as.vector(table(unique(cc$cc[, c("woman", "episode")])$woman)))

## an example: woman 5
cc$cc[cc$cc$woman == 5, c("woman", "episode", "state", "dur", "atrisk", "y",
                          "m1", "m2", "m3", "m4", "birth")]

saveRDS(cc, "data/processed/contracept_clean.rds")
