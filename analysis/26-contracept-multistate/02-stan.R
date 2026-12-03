## ===========================================================================
## analysis/26-contracept-multistate/02-stan.R
## Multilevel multistate competing risks model with correlated frailties
## (Steele, Goldstein and Browne 2004), Bayesian estimation with Stan.
##   ms0: duration terms only;  ms1: + covariates.
## Fits in output/contracept_ms0.rds, output/contracept_ms1.rds (not in git),
## posterior summaries in output/tables/contracept_ms0.csv, _ms1.csv.
##
## Needs rstan. Each model takes about 15-20 minutes with 4 chains on 4 cores
## (25-35 minutes on 2 cores).
## ===========================================================================

source("R/model_helpers.R")
library(rstan)
rstan_options(auto_write = TRUE)              # keep the compiled model on disk
options(mc.cores = parallel::detectCores())   # chains in parallel

cc  <- readRDS("data/processed/contracept_clean.rds")
use <- cc$use; non <- cc$non
women <- sort(unique(cc$cc$woman))

f.use <- ~ dur6_11 + dur12_23 + dur24_35 + dur36 + age2 + age3 + educ2 + educ3 +
  urban + socio2 + socio3 + m2 + m3 + m4
## design matrices (the first column must be the intercept)
X.use0 <- model.matrix(~ dur6_11 + dur12_23 + dur24_35 + dur36, use)
X.non0 <- model.matrix(~ dur + dursq, non)
X.use  <- model.matrix(f.use, use)
X.non  <- model.matrix(~ dur + dursq + birth + dur:birth + age2 + age3 + educ2 +
                         educ3 + urban + socio2 + socio3, non)

stan_data <- function(Xu, Xn)
  list(K = length(women), Nu = nrow(use), Nn = nrow(non),
       pu = ncol(Xu), pn = ncol(Xn), Xu = Xu, Xn = Xn,
       yu = use$y - 1, yn = non$y - 1, eu = use$atrisk, en = non$atrisk,
       wu = match(use$woman, women), wn = match(non$woman, women))

## table of posterior summaries with readable labels
post_table <- function(fit, Xu, Xn) {
  s <- summary(fit, pars = c("b_disc", "b_switch", "b_start", "sigma2",
                             "Omega[2,1]", "Omega[3,1]", "Omega[3,2]"),
               probs = c(0.025, 0.975))$summary
  rownames(s) <- c(paste0("disc:", colnames(Xu)), paste0("switch:", colnames(Xu)),
                   paste0("start:", colnames(Xn)),
                   "var(u.disc)", "var(u.switch)", "var(u.start)",
                   "cor(disc,switch)", "cor(disc,start)", "cor(switch,start)")
  round(s[, c("mean", "sd", "2.5%", "97.5%", "n_eff", "Rhat")], 3)
}

mscr <- stan_model("analysis/26-contracept-multistate/mscr.stan")

## 4 chains of 3000 iterations, 1000 warm-up; the frailties (z, u) are not
## saved, to keep the fitted objects small. A model already fitted (its .rds
## exists in output/) is read instead of being fitted again: delete the file
## to refit it.
fit_or_read <- function(file, Xu, Xn) {
  if (file.exists(file)) return(readRDS(file))
  fit <- sampling(mscr, data = stan_data(Xu, Xn), chains = 4,
                  iter = 3000, warmup = 1000, seed = 2026,
                  pars = c("z", "u"), include = FALSE, refresh = 0)
  saveRDS(fit, file)
  fit
}

ms0 <- fit_or_read("output/contracept_ms0.rds", X.use0, X.non0)  # duration only
t0 <- post_table(ms0, X.use0, X.non0); print(t0)
save_table(data.frame(parameter = rownames(t0), t0, row.names = NULL), "contracept_ms0")

ms1 <- fit_or_read("output/contracept_ms1.rds", X.use, X.non)    # + covariates
t1 <- post_table(ms1, X.use, X.non); print(t1)
save_table(data.frame(parameter = rownames(t1), t1, row.names = NULL), "contracept_ms1")
