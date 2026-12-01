## ===========================================================================
## analysis/06-olympics-data/01-import.R
## Winter Olympics 1968-2014: from the raw file to the person-period data for
## the time to the first gold medal in an event.
##
##   input : data/raw/WinterOlympics.csv     (one row per athlete x event x Games)
##   output: data/processed/olympics_first_gold_clean.rds  (person-period)
##           data/processed/olympics_spells_clean.rds      (one row per spell)
##
## Run from the project root (open the .Rproj file in RStudio).
## ===========================================================================

source("R/clean_data.R")

## The raw file is already in person-period ("long") format: one row for each
## athlete-event and Olympic appearance. Example: Armin Zoeggeler (luge), who
## won the gold medal in men's singles in 2002 and 2006.
raw <- read.csv("data/raw/WinterOlympics.csv")
subset(raw, grepl("Armin Z", Name),
       select = c(Name, NOC, Year, Event, Medal, appearances, Winner, AtHome))

## Cleaning (see build_olympics_first_gold() in R/clean_data.R):
## - drop the 105 empty rows;
## - spell = athlete ID x event; period = appearance number in that event;
## - the event is the FIRST gold medal in the event: the appearances after it
##   are dropped (e.g. Zoeggeler, men's singles: 2006-2014 are dropped);
## - host nation of Sarajevo 1984 recoded from BIH to YUG.
pp <- build_olympics_first_gold("data/raw/WinterOlympics.csv")
spells <- olympics_spells(pp)

c(records = nrow(pp), spells = nrow(spells), golds = sum(pp$gold),
  athletes = length(unique(pp$ID)), nations = length(unique(pp$NOC)),
  left.truncated = sum(spells$entry > 1))
with(pp, table(app, gold))

saveRDS(pp, "data/processed/olympics_first_gold_clean.rds")
saveRDS(spells, "data/processed/olympics_spells_clean.rds")
