## ===========================================================================
## analysis/21-ess-data/01-import.R
## ESS Round 11: attitudes towards immigrants, education and regional context.
##
##   input : data/external/ESS11e04_2-subset.csv  (NOT in the repository:
##                                                see data/external/README.md)
##           data/raw/eurostat_foreigners.csv
##           data/codebooks/ess11_region_names.csv
##   output: data/processed/ess_attitudes_clean.rds (list: d, regions)
##           (not in the repository either: it contains ESS microdata)
## ===========================================================================

source("R/clean_data.R")
source("R/model_helpers.R")

ess <- build_ess_attitudes("data/external/ESS11e04_2-subset.csv",
                           "data/raw/eurostat_foreigners.csv",
                           "data/codebooks/ess11_region_names.csv")
d <- ess$d; regions <- ess$regions

## Regions without Eurostat data: the United Kingdom (not in the EU LFS since
## 2021), Israel, Montenegro and Ukraine; they are dropped
table(regions$cntry[is.na(regions$for_share)])

## How the regional share was matched: same NUTS code or NUTS-2 parent (regions
## with NUTS-3 codes: BG, EE, FI, HR, HU, IE, IS, LT, LV, SI, SK)
with(regions[!is.na(regions$for_share), ], table(cntry, level))

## 36,957 native-born respondents aged 18+, 291 regions, 26 countries
c(n = nrow(d), regions = length(unique(d$reg)), countries = length(unique(d$cntry)))

save_table(regions[!is.na(regions$for_share),
                   c("cntry", "region", "region_name", "n", "for_share", "level")],
           "ess_regions")
saveRDS(ess, "data/processed/ess_attitudes_clean.rds")
