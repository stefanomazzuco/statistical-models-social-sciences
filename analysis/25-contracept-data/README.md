# Contraceptive use dynamics in Indonesia (data)

**Question.** How long do women use a contraceptive method, why do they
stop (discontinuation or switch to another method), how quickly do they
start again, and are these propensities correlated within women? Lab 5
(`manuscript/Lab5-contraception-multistate-knitr.pdf`) uses these data for a
discrete-time multilevel multistate competing risks model (Steele, Goldstein
and Browne 2004).

**The data are not in the repository.** `contracept.csv` is a sub-sample of
the 1997 Indonesia DHS contraceptive calendar data used by Steele et al.
(2004), already in discrete-time format. The DHS data are free but
distributed only by The DHS Program (<https://dhsprogram.com>, registration
and approval of a short project description) and cannot be redistributed:
see [`data/external/README.md`](../../data/external/README.md). Save the file
as `data/external/contracept.csv`. Codebook:
[`contracept_codebook.md`](../../data/codebooks/contracept_codebook.md).

**Script.** `01-import.R` reads the file, builds the counts used by the
models (`build_contracept()`: months without event, discontinuation, switch
for the use intervals; start of use for the non-use intervals) and saves
`data/processed/contracept_clean.rds` (not in git).

**Key numbers.** 33,278 six-month intervals, 11,745 episodes, 4,422 women
(median 2 episodes per woman, up to 20). Use episodes: 1,279
discontinuations and 927 switches; non-use episodes: 3,537 starts.
