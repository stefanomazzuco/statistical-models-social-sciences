## ===========================================================================
## analysis/03-idea-data/01-import.R
## IDEA Giovani survey: from the raw file to the processed data sets.
##
##   input : data/raw/IDEA_TOT.csv
##   output: data/processed/idea_jobs_clean.rds           (job episodes, Lab 2)
##           data/processed/idea_leaving_home_clean.rds   (leaving home, Lab 3)
##
## Run from the project root (open the .Rproj file in RStudio).
## ===========================================================================

source("R/clean_data.R")

idea <- read_idea("data/raw/IDEA_TOT.csv")
dim(idea)

## --- Job episodes -------------------------------------------------------------
jobs <- build_idea_jobs(idea)
cat("job episodes:", nrow(jobs), " persons:", length(unique(jobs$id)),
    " ended:", sum(jobs$EVENT), "\n")
saveRDS(jobs, "data/processed/idea_jobs_clean.rds")

## --- Leaving the parental home ---------------------------------------------------
home <- build_idea_leaving_home(idea, max.age = 28)
print(attr(home, "selection"))
print(table(home$reason, home$cohort))
saveRDS(home, "data/processed/idea_leaving_home_clean.rds")
