# Winter Olympics 1968-2014: codebook of `WinterOlympics.csv`

Raw file `data/raw/WinterOlympics.csv`: **39,809 records** (plus 105 empty
rows), 21 variables. Each record is an **athlete taking part in an event at
one edition of the Winter Games** (e.g. *Biathlon Men's 10 kilometres
Sprint*, 1994), for the 13 Winter Games from Grenoble 1968 to Sochi 2014:
14,680 athletes, 114 events, 101 National Olympic Committees.

**Source.** "120 years of Olympic history: athletes and results" (file
`athlete_events.csv`, Athens 1896 to Rio 2016), scraped from
www.sports-reference.com in May 2018 by R. Griffin and distributed on Kaggle
(<https://www.kaggle.com/heesoo37/120-years-of-olympic-history-athletes-and-results>)
and GitHub (<https://github.com/rgriff23/Olympic_history>). The file in this
repository was derived from it by keeping the Winter Games and adding the
variables `Nation`, `AtHome`, `NameEvent`, `appearances`, `Winner` and `Year2`
(code in the course material `CreateOlympics.Rnw`); only the Games from 1968
onwards were kept.

## Variables

| Variable | Description | Values |
|---|---|---|
| `ID` | Athlete identifier | 5-135,571 |
| `Name` | Athlete's name (diacritics are lost: e.g. "Armin Zggeler" for Zöggeler) | text |
| `Sex` | Sex | F, M |
| `Age` | Age at the Games (years) | 11-55; 54 missing |
| `Height` | Height (cm) | 142-206; 2,685 missing |
| `Weight` | Weight (kg) | 32-127; 3,021 missing |
| `Team` | Team name (may include a team number, e.g. "Canada-1" in bobsleigh) | text |
| `NOC` | National Olympic Committee (3-letter code); historical codes are kept: URS (Soviet Union), EUN (Unified Team 1992), GDR/FRG (East/West Germany), TCH, YUG | 101 codes |
| `Games` | Edition | "1968 Winter", ..., "2014 Winter" |
| `Year` | Year of the Games | 1968, 1972, ..., 1992, 1994, 1998, ..., 2014 |
| `Season` | Season | always "Winter" |
| `City` | Host city | 13 cities |
| `Sport` | Sport | 15 sports (Alpine Skiing, Biathlon, Bobsleigh, ...) |
| `Event` | Event | 114 events |
| `Medal` | Medal won | Gold, Silver, Bronze; empty (NA) if no medal |
| `Nation` | NOC of the host nation of the Games | FRA, JPN, AUT, USA, BIH, CAN, NOR, ITA, RUS (see note on 1984) |
| `AtHome` | The athlete competes for the host nation (`NOC == Nation`) | 1 yes, 0 no |
| `NameEvent` | Athlete name x event (`Name:Event`): identifier of the athlete-event spell in the original code | text |
| `appearances` | Number of the athlete's appearance in that event, counted on **all** the Games since 1924 (1 = first participation in the event) | 1-6 |
| `Winner` | Gold medal won | 1 yes, 0 no |
| `Year2` | `Year` − 1900 | 68-114 |

Team events: each member of a team (ice hockey, bobsleigh, relays, ...) has a
record, and all members of a winning team have `Medal` = Gold.

## Known problems

- **105 empty rows** (all variables missing).
- **Sarajevo 1984**: the host nation is coded BIH, but the athletes of the
  host country competed for Yugoslavia (`NOC` = YUG, 115 records), so nobody
  is `AtHome` in 1984. The cleaning function recodes the host as YUG.
- **Namesakes**: `NameEvent` merges athletes with the same name in the same
  event (7 spells, e.g. the two Chinese short-track skaters named Yang Yang),
  so their `appearances` skip numbers. The cleaning function identifies spells
  by `ID` x `Event` and renumbers these appearances.
- **Left truncation**: because `appearances` counts the Games before 1968,
  525 athlete-event spells are first observed at their 2nd or later
  appearance. Golds won before 1968 are not in the file.

## Processed data

Created by `analysis/06-olympics-data/01-import.R` with
`build_olympics_first_gold()` and `olympics_spells()` (`R/clean_data.R`). The
event is the **first gold medal in an event**: the appearances after it are
dropped.

`data/processed/olympics_first_gold_clean.rds` – person-period data, one row
per athlete-event spell and appearance (38,994 records, 27,155 spells, 1,288
first golds):

| Variable | Description |
|---|---|
| `spell` | spell identifier, `ID:Event` |
| `ID`, `Name`, `Sex`, `Age`, `NOC`, `Team`, `Year`, `City`, `Sport`, `Event`, `Medal` | as in the raw file |
| `female` | 1 female, 0 male |
| `age10` | (`Age` − 25) / 10: age centred at 25, in decades |
| `AtHome` | competes for the host nation (1984 corrected) |
| `entry` | first observed appearance of the spell (> 1: left-truncated) |
| `period` | appearance number in the event (discrete time) |
| `app` | `period` grouped: 1, 2, 3, 4+ |
| `gold` | 1 first gold medal won at this appearance, 0 otherwise |

`data/processed/olympics_spells_clean.rds` – one row per spell (27,155),
for Kaplan-Meier estimation: `spell`, `ID`, `Sex`, `female`, `NOC`, `Sport`,
`Event`, `entry`, `period` (last observed appearance), `gold` (1 if the spell
ends with a gold medal, 0 if censored).
