# US presidential election 2024: data

**Data** (see the [codebook](../../data/codebooks/us_election_2024_codebook.md)):

- `anes2024_state.csv`: ANES 2024 pre-election survey (preliminary release),
  2,490 respondents with a two-party vote (early vote or intention); median
  47 respondents per state, 2 in Vermont, none in Wyoming.
- `us_pres_2020_2024_state.csv`: state results 2024 and Biden 2020 share.

**Scripts.**

- `00-prepare-anes2024-results.R`: how the two files were built. **Not
  needed to run the analysis**: it needs the full ANES 2024 file
  (<https://electionstudies.org>, free registration) and the county-level
  results (<https://github.com/tonmcg/US_County_Level_Election_Results_08-24>),
  saved in `data/external/`. The outputs are already in `data/raw/`.
- `01-import.R`: reads the files and adds `z20`, the logit of the Biden 2020
  share.

Nationally the survey overstates Harris: 53.9% with the (preliminary) survey
weights, 55.5% unweighted, against a two-party share of 49.2%.
