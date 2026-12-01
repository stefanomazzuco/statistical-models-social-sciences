# Zenica penalties: the data

On 31 March 2026 Italy lost the World Cup play-off final against Bosnia and
Herzegovina in Zenica on penalties (1–1 after extra time, 1–4 in the
shoot-out). Italy's kicks: Esposito (over the bar), Tonali (scored),
Cristante (crossbar).

**The statistical question.** Before the shoot-out, the coach had to rank the
players on the pitch by their probability θ_i of scoring a penalty. This is a
*multiple estimation* problem: θ_1, ..., θ_16, each estimated from very few
data (career records before the match, `data/raw/zenica_penalties.csv`;
see the [codebook](../../data/codebooks/zenica_penalties_codebook.md)).

- Retegui and Esposito have a real record (28 and 13 kicks).
- Mancini (3/3) and Frattesi (2/2) look infallible, Tonali (0/1) and
  Cristante (0/2) hopeless.
- Four players on the pitch have no record at all.

**Three ways out**, one per analysis folder:

| Folder | Estimator | How much each player borrows | Towards what |
|---|---|---|---|
| `11-zenica-james-stein` | James-Stein | the same share for everybody | the team average |
| `12-zenica-mixed-model` | hierarchical (mixed) model | more for players with few kicks | the team average |
| `13-zenica-bayes` | Bayesian Beta-binomial | more for players with few kicks | each player's own prior (training) |

`01-import.R` reads the data and computes the team average per kick,
76/95 = 0.80, the target of the shrinkage. The average of the players'
percentages (0.70) is not used: it gives Tonali's single kick the same weight
as Retegui's 28.
