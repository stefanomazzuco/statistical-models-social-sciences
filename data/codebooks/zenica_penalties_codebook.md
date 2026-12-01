# Italy's penalty takers at Zenica (2026): codebook of `zenica_penalties.csv`

Raw file `data/raw/zenica_penalties.csv`: **16 players** of the Italian
national team, 9 variables. It records each player's career penalty record
**before** the match Bosnia and Herzegovina – Italy, final of the play-offs
for the 2026 World Cup (Zenica, 31 March 2026). The match ended 1–1 after
extra time; Bosnia won the penalty shoot-out 4–1 and Italy did not qualify.

The data are used to estimate each player's probability of scoring a
penalty, a *multiple estimation* problem in which most players have very
few kicks: James-Stein estimator, mixed model and Bayesian Beta-binomial
model (`analysis/11-zenica-james-stein`, `12-zenica-mixed-model`,
`13-zenica-bayes`).

## Variables

| Variable | Description | Values |
|---|---|---|
| `player` | Surname, used as identifier | text |
| `name` | Full name | text |
| `scored` | Penalties scored before the match | 0-24 |
| `missed` | Penalties missed before the match | 0-4 |
| `taken` | Penalties taken (`scored + missed`) | 0-28 |
| `status` | Situation at the time of the shoot-out | on the pitch (10 players), substituted (5), sent off (1) |
| `shootout_order` | Order of the player's kick in the shoot-out (Italy's kicks only) | 1, 2, 3; empty if he did not take a kick |
| `shootout_scored` | Outcome of the kick in the shoot-out | 1 scored, 0 missed; empty if he did not take a kick |
| `source` | Source of the penalty record and notes | text |

Italy's kicks in the shoot-out: 1st Esposito (over the bar), 2nd Tonali
(scored), 3rd Cristante (hit the crossbar).

## Sources and caveats

- The records were collected from several sources: Transfermarkt, FBref,
  FootyStats, Goal.com, Datasport and 7M Sports (see `source`). For six
  players (Locatelli, Kean, Bastoni, Dimarco, Barella, Politano) the figure
  was confirmed earlier and the source was not recorded.
- Records **mix senior and youth football**: Esposito's include youth teams
  and Under 17, Frattesi's two penalties were scored in the Primavera 1 youth
  league, and Tonali's only penalty was missed in the Coppa Italia Primavera.
  In the analyses they are taken at face value.
- `taken` = 0 covers two different situations: players who never took a
  penalty (Spinazzola), and players for whom no data were found in the
  sources consulted (Calafiori, Palestra). Donnarumma, the goalkeeper, is not
  in the source table and is recorded with no penalties. In all these cases
  the data contain no information on the player, which is how the analyses
  treat them.
- The **training ratings** used for the prior of the Bayesian analysis are
  **not** in this file: they are invented for teaching purposes and are
  defined in `analysis/13-zenica-bayes/01-modelli.R`.

## Processed data

`data/processed/zenica_penalties_clean.rds`, created by
`analysis/10-zenica-data/01-import.R` with `build_zenica()`
(`R/clean_data.R`): the raw variables plus

| Variable | Description |
|---|---|
| `has_data` | TRUE if the player has taken at least one penalty |
| `mle` | observed proportion scored, `scored / taken` (the MLE); NA if `taken` = 0 |
