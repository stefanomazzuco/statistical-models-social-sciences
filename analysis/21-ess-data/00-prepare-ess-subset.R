## ===========================================================================
## analysis/21-ess-data/00-prepare-ess-subset.R
## How data/external/ESS11e04_2-subset.csv is obtained. NOT run by default.
##
## The ESS data cannot be redistributed in this repository. Download them
## (free registration) from the ESS Data Portal:
##   ESS11 - integrated file, edition 4.2 (doi:10.21338/ess11e04_2)
##   https://ess.sikt.no/en/datafile/242aaa39-3bbb-40f5-98bf-bfb1ce53d8ef
##
## Two ways:
##  (a) on the portal, choose "Download subset", tick the variables in `vars`
##      below and download as CSV; save it as data/external/ESS11e04_2-subset.csv
##      (nothing else to do);
##  (b) download the whole file as CSV (ESS11e04_2.csv), save it in
##      data/external/ and run this script, which keeps the variables in `vars`.
## The variables are described in data/codebooks/ESS11e04_2-subset_codebook.html.
## ===========================================================================

vars <- c("name", "essround", "edition", "proddate", "idno", "cntry",
          "dweight", "pspwght", "pweight", "anweight",
          "imsmetn", "imdfetn", "impcntr", "imbgeco", "imueclt", "imwbcnt",
          "ctzcntr", "brncntr", "facntr", "mocntr",
          "gndr", "agea", "domicil", "eisced", "eduyrs", "mainact", "mnactic",
          "hinctnta", "eiscedf", "eiscedm",
          "regunit", "region", "prob", "stratum", "psu")

full <- "data/external/ESS11e04_2.csv"
if (file.exists(full)) {
  ess <- read.csv(full)
  write.csv(ess[, vars], "data/external/ESS11e04_2-subset.csv", row.names = FALSE)
} else {
  message("Full ESS file not found: see the instructions at the top of this script.")
}
