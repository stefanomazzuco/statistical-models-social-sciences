# Zenica penalties 3: the Bayesian Beta-binomial model

Scripts: `01-modelli.R` (prior, posterior, sensitivity), `02-grafici.R` (figures).

**External information.** Before the match the staff rates how each player
takes penalties in training: poor, fair, good, excellent. **These ratings are
invented for teaching purposes** and are defined in `01-modelli.R`, not in the
data file. They distinguish players with identical records (Spinazzola vs
Palestra, both 0/0) and may disagree with the data (Mancini 3/3 is only
"fair", Tonali 0/1 is "good").

**Eliciting the prior.** θ_i ~ Beta(κμ_i, κ(1 − μ_i)):

1. centre μ_i: expected scoring probability for each rating, anchored to the
   Serie A average (≈ 78%): poor 0.65, fair 0.75, good 0.82, excellent 0.88;
2. strength κ = 20: the staff's judgement is worth 20 match penalties;
3. check: show the staff the implied 90% prior intervals and revise if needed.

The prior must be fixed *before* looking at the data.

**Posterior.** Beta prior and binomial likelihood are conjugate:
θ_i | y_i ~ Beta(κμ_i + y_i, κ(1 − μ_i) + n_i − y_i). The posterior mean is

E(θ_i | y_i) = w_i · y_i/n_i + (1 − w_i) · μ_i,  w_i = n_i / (n_i + κ),

so the weight of the data depends on n_i (Retegui 58%, Tonali 5%, players
without kicks 0%: the posterior is the prior), and each player is pulled
towards his own target μ_i, not towards the team average.

**Results** (κ = 20): Retegui 0.87, Frattesi 0.84, Esposito 0.83, Mancini
0.78 (0.90 with James-Stein), Tonali 0.78 (0.42 with James-Stein), Cristante
0.68. The 90% credible intervals are wide: we know little about almost
everybody.

**Sensitivity to κ** (5, 20, 50): Retegui hardly moves (0.86-0.87);
players with few kicks depend heavily on κ (Cristante 0.54-0.72, Tonali
0.68-0.80); players without kicks are untouched. With little data it is the
prior that does the work, so a sensitivity analysis should always be
reported.

Outputs: `output/tables/zenica_bayes_*.csv`, `output/figures/zenica_bayes_*.pdf`.
