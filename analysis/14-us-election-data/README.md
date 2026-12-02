# US presidential election 2016: data

**Question.** Can we estimate the vote in each US state from a national
survey, in which many states have a handful of respondents?

**Data** (see the [codebook](../../data/codebooks/us_election_2016_codebook.md)):

- `anes2016_mrp.csv`: ANES 2016 pre-election survey, 2,946 respondents with a
  two-party vote intention (Clinton = 1); median 45 respondents per state,
  10 states with fewer than 10.
- `us_pres_2012_2016_state.csv`: certified results 2016 and Obama 2012 share.
- `poststrat_acs2016.csv`: eligible adults by state × sex × age × race ×
  education (6,273 cells), from the 2016 American Community Survey.

**Scripts.**

- `00-prepare-from-ipums-anes.R`: how the survey file and the
  post-stratification table were built. **Not run by default**: it needs
  the IPUMS USA extract (download it from <https://usa.ipums.org> after free
  registration; instructions in the script) and the ANES Stata file, saved
  in `data/external/`. The outputs are already in `data/raw/`.
- `01-import.R`: reads the three files, codes the categories identically in
  the survey and in the census table, and adds the state-level predictor
  `z12` (logit of the Obama 2012 share).

Nationally the survey overstates Clinton: 55.0% with the survey weights
against a certified two-party share of 51.1%.
