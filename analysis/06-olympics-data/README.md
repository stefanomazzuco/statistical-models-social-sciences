# Winter Olympics: data preparation

**Question.** How long does it take an athlete to win the first gold medal in
an Olympic event, and what affects the chances of winning?

**Unit and time scale.** The unit is the *athlete-event spell* (an athlete in
an event, e.g. Armin Zöggeler in *Luge Men's Singles*). Time is discrete: the
number of the athlete's Olympic appearance in that event (1, 2, 3, ...).

**From the raw file to the analysis data** (`01-import.R`, using
`build_olympics_first_gold()` in `R/clean_data.R`):

1. The raw file is already in **person-period** format: one row per spell and
   appearance.
2. The event is the **first** gold medal: appearances after it are dropped
   (Zöggeler, men's singles: gold in 2002, so 2006-2014 are dropped). The
   alternative, not used here, is to treat golds as recurrent events and
   restart the clock after each one.
3. Spells are identified by athlete `ID` x event, not by name, so that
   namesakes are not merged.
4. The host nation of Sarajevo 1984 is recoded as Yugoslavia, so that
   Yugoslav athletes are `AtHome`.

Two data sets are saved: the person-period data (for the hazard and the
regression models) and one row per spell (for the Kaplan-Meier estimator).
Variables are described in
[`data/codebooks/WinterOlympics_codebook.md`](../../data/codebooks/WinterOlympics_codebook.md).

Note: appearances are counted from 1924, but the data start in 1968, so 525
spells are observed only from their 2nd or later appearance (left
truncation). The discrete-time models handle this automatically (only the
observed appearances enter the likelihood); for the Kaplan-Meier estimator
the late entry must be declared (see `07-olympics-km`).
