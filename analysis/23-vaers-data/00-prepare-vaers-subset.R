## ===========================================================================
## analysis/23-vaers-data/00-prepare-vaers-subset.R
## How a file like data/external/VAERS_SUBSET.csv can be built from the
## original VAERS data. NOT run by default.
##
## The course subset (VAERS_SUBSET.csv) is not in the repository because it is
## large (66 MB). The original data are public: download the 2021 data set
## from https://vaers.hhs.gov/data/datasets.html (ZIP file with
## 2021VAERSDATA.csv, 2021VAERSVAX.csv, 2021VAERSSYMPTOMS.csv) and unzip it
## into data/external/. The variables are described in the VAERS Data Use
## Guide (https://vaers.hhs.gov/docs/VAERSDataUseGuide_en_September2021.pdf).
##
## The rules below were reconstructed from the course subset: they reproduce
## its variables, but the subset is a sample of the reports, so the rows (and
## the results) will not be exactly the same. VAERS files are also updated
## over time (in 2025 public access was extended), so a file downloaded today
## may differ from the one used for the subset.
## ===========================================================================

dir <- "data/external"
f <- function(x) file.path(dir, paste0("2021VAERS", x, ".csv"))
if (!file.exists(f("DATA"))) stop("Download the 2021 VAERS files first (see above)")

dat <- read.csv(f("DATA"))        # one row per report (VAERS_ID)
vax <- read.csv(f("VAX"))         # one row per vaccine given
sym <- read.csv(f("SYMPTOMS"))    # up to five MedDRA terms per row

## COVID-19 vaccines only, first vaccine and first symptom row of each report
vax <- vax[vax$VAX_TYPE == "COVID19", ]
vax <- vax[!duplicated(vax$VAERS_ID), ]
sym <- sym[!duplicated(sym$VAERS_ID), ]
v <- merge(merge(sym, vax, by = "VAERS_ID"), dat, by = "VAERS_ID")

d <- function(x) as.Date(x, "%m/%d/%Y")
## Event = 1: life-threatening adverse event, time = onset - vaccination;
## Event = 0: censored at the date of the report form (TODAYS_DATE)
v$Event <- as.integer(v$L_THREAT == "Y")
v$time  <- ifelse(v$Event == 1, d(v$ONSET_DATE) - d(v$VAX_DATE),
                  d(v$TODAYS_DATE) - d(v$VAX_DATE))
## Event2 as coded in the course subset: 2 = life-threatening and died,
## 1 = life-threatening OR died (not both), 0 = neither
v$Event2 <- (v$L_THREAT == "Y") + (v$DIED == "Y")
## Covid: COVID-19 mentioned among the illnesses at the time of vaccination
## (approximate rule: the subset flags slightly fewer reports)
v$Covid <- as.integer(grepl("covid", tolower(v$CUR_ILL)))

## durations between 1 and 199 days (range of the subset)
v <- v[!is.na(v$time) & v$time >= 1 & v$time <= 199, ]

## the course subset has 62,616 reports: draw a random sample of that size
set.seed(2021)
v <- v[sort(sample(nrow(v), min(nrow(v), 62616))), ]
write.csv(v, file.path(dir, "VAERS_SUBSET.csv"), row.names = FALSE)
