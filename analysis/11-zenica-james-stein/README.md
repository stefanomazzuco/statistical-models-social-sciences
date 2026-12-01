# Zenica penalties 1: the James-Stein estimator

Scripts: `01-modelli.R` (estimates and simulation), `02-grafici.R` (figures).
The function `james_stein_prop()` is in `R/clean_data.R`.

**Estimator.** With a normal approximation, p_i ~ N(θ_i, σ_i²) with
σ_i² = p̄(1 − p̄)/n_i, the estimates are standardised and shrunk towards the
team average p̄ = 0.80:

θ_i^JS = p̄ + c (p_i − p̄),  c = max{0, 1 − (k − 3)/S},  S = Σ (p_i − p̄)² / σ_i²

S compares the observed spread of the k = 11 players with at least one kick
with the spread expected by chance (≈ k − 1 = 10). Here S = 15.3, so
**c = 0.48**: each player keeps 48% of his distance from the team average and
borrows the rest. Players without kicks receive the team average.

**Results.** Mancini and Frattesi move from 1.00 to 0.90 and stay first;
Tonali and Cristante move from 0.00 to 0.42; Retegui moves from 0.86 to 0.83.
The same c applies to everybody, whatever the number of kicks: Mancini (3
kicks) keeps the same share of his distance as Retegui (28 kicks).

**Does it pay off? A simulation.** The true θ_i are unknown, so we invent
them, replay the careers 20,000 times with the same numbers of kicks and
decompose the MSE of the MLE and of James-Stein into bias² and variance:

| Scenario | Total MSE, MLE | Total MSE, James-Stein | Players for whom JS is worse |
|---|---|---|---|
| A: similar takers (0.70-0.85) | 0.53 | 0.12 | none |
| B: one specialist (0.90) and one poor taker (0.55) | 0.53 | 0.21 | Retegui, Politano |

Stein's result in practice: the gain is guaranteed for the *total* risk, not
for each player. Who pays are the players who really differ from the others
and have many kicks: shrinkage gives them a large squared bias.

Outputs: `output/tables/zenica_js_*.csv`, `output/figures/zenica_js_*.pdf`.
