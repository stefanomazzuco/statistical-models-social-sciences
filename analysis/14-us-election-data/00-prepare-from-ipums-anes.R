## ===========================================================================
## analysis/14-us-election-data/00-prepare-from-ipums-anes.R
## How the two derived files of the 2016 election analysis were built.
## NOT run by default: it needs the original files, which are too large (or
## not redistributable) and must be downloaded into data/external/:
##
##  1. IPUMS USA extract (American Community Survey 2016) -> poststrat_acs2016.csv
##     Free registration at https://usa.ipums.org, then:
##       - Select samples  -> USA -> ACS -> tick ONLY "2016 ACS" (1-year)
##       - Select variables -> STATEFIP, AGE, SEX, RACE, HISPAN, EDUC, CITIZEN
##         (PERWT, SERIAL, PERNUM etc. are added automatically)
##       - (optional, smaller file) "Select cases" -> AGE >= 18
##       - Data format: fixed-width (.dat) + DDI codebook (.xml)
##     Download the .dat.gz and the .xml file into data/external/ and set
##     ipums_ddi below to the name of YOUR extract.
##
##  2. ANES 2016 Time Series Study (Stata file) -> anes2016_mrp.csv
##     https://electionstudies.org (2016 Time Series Study)
##     Save anes_timeseries_2016.dta into data/external/.
##
## The outputs are written to data/raw/ and are already in the repository.
## The categories must be coded identically in the survey and in the census.
## Run from the project root.
## ===========================================================================

library(dplyr)
run_ipums <- FALSE      # set to TRUE once the IPUMS extract is downloaded
run_anes  <- FALSE      # set to TRUE once the ANES file is downloaded

## --- 1. Post-stratification table from IPUMS USA -----------------------------------
if (run_ipums) {
  library(ipumsr)
  ipums_ddi <- "data/external/usa_00005.xml"     # <- name of YOUR extract
  ddi <- read_ipums_ddi(ipums_ddi)
  acs <- read_ipums_micro(ddi, vars = c(STATEFIP, AGE, SEX, RACE, HISPAN,
                                        EDUC, CITIZEN, PERWT))
  acs <- acs |> mutate(across(everything(), ~ as.numeric(zap_labels(.x))))

  fips <- data.frame(
    STATEFIP = c(1, 2, 4, 5, 6, 8, 9, 10, 11, 12, 13, 15, 16, 17, 18, 19, 20,
                 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35,
                 36, 37, 38, 39, 40, 41, 42, 44, 45, 46, 47, 48, 49, 50, 51,
                 53, 54, 55, 56),
    state = c("AL", "AK", "AZ", "AR", "CA", "CO", "CT", "DE", "DC", "FL", "GA",
              "HI", "ID", "IL", "IN", "IA", "KS", "KY", "LA", "ME", "MD", "MA",
              "MI", "MN", "MS", "MO", "MT", "NE", "NV", "NH", "NJ", "NM", "NY",
              "NC", "ND", "OH", "OK", "OR", "PA", "RI", "SC", "SD", "TN", "TX",
              "UT", "VT", "VA", "WA", "WV", "WI", "WY"))

  poststrat <- acs |>
    ## voting-eligible population: adults who are US citizens
    ## CITIZEN: 0 = born in the US, 1 = born abroad of US parents,
    ##          2 = naturalised, 3-5 = not a citizen / not reported
    filter(AGE >= 18, CITIZEN %in% c(0, 1, 2)) |>
    mutate(
      female = as.integer(SEX == 2),
      age  = cut(AGE, c(17, 29, 44, 64, Inf),
                 labels = c("18-29", "30-44", "45-64", "65+")),
      race = case_when(HISPAN %in% 1:4 ~ "Hispanic",   # Hispanic of any race
                       RACE == 1       ~ "White",
                       RACE == 2       ~ "Black",
                       TRUE            ~ "Other"),
      ## EDUC (general version): <= 6 grade 12 or less, 7-9 some college,
      ## 10 = 4 years of college (BA), 11 = 5+ years (postgraduate)
      educ = case_when(EDUC <= 6  ~ "HS or less",
                       EDUC <= 9  ~ "Some college",
                       EDUC == 10 ~ "BA",
                       TRUE       ~ "Postgrad")) |>
    left_join(fips, by = "STATEFIP") |>
    group_by(state, female, age, race, educ) |>
    summarise(N = sum(PERWT), .groups = "drop")

  stopifnot(n_distinct(poststrat$state) == 51)
  print(sum(poststrat$N) / 1e6)            # about 229 million eligible adults
  write.csv(poststrat, "data/raw/poststrat_acs2016.csv", row.names = FALSE)
}

## --- 2. ANES 2016: two-party vote intention before the election ------------------
## haven may fail on this file (latin-1 characters in a Stata 14 file);
## readstata13 copes with it.
if (run_anes) {
  library(readstata13)
  a <- read.dta13("data/external/anes_timeseries_2016.dta",
                  convert.factors = FALSE, fromEncoding = "latin1",
                  select.cols = c("V160001", "V161064x", "V163001b",
                                  "V161267", "V161342", "V161270",
                                  "V161310x", "V160101"))
  anes <- a |>
    ## two-party vote intention (or early vote) before the election
    filter(V161064x %in% c(10, 11, 20, 21)) |>
    transmute(
      id      = V160001,
      state   = V163001b,
      clinton = as.integer(V161064x %in% c(10, 20)),
      female  = case_when(V161342 == 2 ~ 1L, V161342 == 1 ~ 0L),
      age     = cut(ifelse(V161267 >= 18, V161267, NA), c(17, 29, 44, 64, Inf),
                    labels = c("18-29", "30-44", "45-64", "65+")),
      race    = case_when(V161310x == 1 ~ "White", V161310x == 2 ~ "Black",
                          V161310x == 5 ~ "Hispanic",
                          V161310x %in% c(3, 4, 6) ~ "Other"),
      educ    = case_when(V161270 %in% c(1:9, 90) ~ "HS or less",
                          V161270 %in% 10:12 ~ "Some college",
                          V161270 == 13 ~ "BA",
                          V161270 %in% 14:16 ~ "Postgrad"),
      weight  = V160101) |>
    na.omit()
  write.csv(anes, "data/raw/anes2016_mrp.csv", row.names = FALSE)
}
