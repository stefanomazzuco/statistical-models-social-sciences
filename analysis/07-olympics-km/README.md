# Winter Olympics 1: descriptive analysis

Scripts: `01-descrittive.R` (tables), `02-grafici.R` (figures).

**Kaplan-Meier.** The survival function S(k) is the probability of not having
won a gold medal in the event by the k-th appearance. The Kaplan-Meier
estimator needs **one row per spell**, with the last observed appearance and
the event indicator. Fitting `survfit()` directly to the person-period rows
is wrong: each spell would enter the risk set several times, once for each of
its rows. Spells that started before 1968 are declared as late entries with
`Surv(entry - 1, period, gold)`; ignoring this makes little difference here
(dashed lines in the figure), because they are only 2% of the spells.

**Discrete-time hazard.** In discrete time the hazard is a probability:

h(k) = Pr(gold at appearance k | no gold before) = 1 − S(k) / S(k−1).

On person-period data it is simply the proportion of records at appearance k
that end with a gold medal; the script checks that this life-table estimate
coincides with the one derived from the Kaplan-Meier survival function.

**Results.** About 3% of the athletes win the gold medal at their first
appearance in an event. The survival curves of men and women are very close,
but the hazards show a difference: for women the hazard peaks at the second
appearance, for men it stays high at the second and third appearances and
then declines. The hazard plot shows differences that are hard to see in the
survival curves.

Outputs: `output/tables/olympics_km_*.csv`,
`output/figures/olympics_km_survival_by_sex.pdf`,
`output/figures/olympics_km_hazard_by_sex.pdf`.
