## ===========================================================================
## analysis/17-veneto-glmm/01-modelli.R
## Small area estimation of municipal mortality in Veneto (2018) with Poisson
## and negative binomial GLMMs. Tables in output/tables (prefix veneto_glmm_).
## ===========================================================================

source("R/model_helpers.R")
library(lme4)

veneto <- readRDS("data/processed/veneto_mortality_clean.rds")
mun    <- readRDS("data/processed/veneto_municipalities_clean.rds")

## --- Model with the age profile --------------------------------------------------
## Y_ix | b_i ~ Poisson(mu_ix),  log mu_ix = log P_ix + alpha_x + b_i
## alpha_x: log death rate of age class x (common age profile);
## exp(b_i): relative risk of municipality i, as the SMR of indirect
## standardisation. Rows with zero population cannot contribute (offset -Inf).
c(rows.PY0 = sum(veneto$PY == 0), deaths.PY0 = sum(veneto$deaths[veneto$PY == 0]))
vdat <- subset(veneto, PY > 0)
vdat$municipality <- factor(vdat$municipality)

## complete pooling: b_i = 0 (underfitting)
model0 <- glm(deaths ~ age + offset(log(PY)), data = vdat, family = poisson)
## no pooling: one fixed effect per municipality (raw SMR, overfitting)
model1 <- glm(deaths ~ age + municipality + offset(log(PY)), data = vdat,
              family = poisson)
## partial pooling: b_i ~ N(0, sigma_b^2)
model2 <- glmer(deaths ~ age + (1 | municipality) + offset(log(PY)),
                data = vdat, family = poisson, nAGQ = 0)
sd_b <- attr(VarCorr(model2)$municipality, "stddev")
## 95% of the municipalities have a relative risk between
exp(c(-1.96, 1.96) * sd_b)
## shrinkage: v_i ~ y_i / (y_i + 1/sigma_b^2) * r_i, so a municipality with 10
## deaths keeps this share of its own log-residual, one with 100 deaths ...
c(deaths10 = 10 / (10 + 1 / sd_b^2), deaths100 = 100 / (100 + 1 / sd_b^2))

## --- Overdispersion: negative binomial GLMM ----------------------------------------
## Var(Y | b) = mu + alpha mu^2; glmer.nb reports theta = 1/alpha. (The
## warning "iteration limit reached" for the initial theta can be ignored.)
model3 <- glmer.nb(deaths ~ age + (1 | municipality) + offset(log(PY)),
                   data = vdat, nAGQ = 0)
theta <- getME(model3, "glmer.nb.theta")
c(theta = theta, alpha = 1 / theta, sd_b.nb = attr(VarCorr(model3)$municipality, "stddev"))
aic <- AIC(model0, model1, model2, model3)
aic

## --- Relative risks: no pooling (raw SMR) vs partial pooling ---------------------
vdat$E <- fitted(model0)                     # expected deaths, complete pooling
rr <- aggregate(cbind(deaths, E) ~ municipality, data = vdat, FUN = sum)
rr$np <- rr$deaths / rr$E                                       # raw SMR
rr$pp <- exp(ranef(model2)$municipality[as.character(rr$municipality), 1])  # Poisson GLMM
rr$nb <- exp(ranef(model3)$municipality[as.character(rr$municipality), 1])  # NB GLMM
rr$cv_class <- mun$cv_class[match(rr$municipality, mun$municipality)]
sapply(rr[, c("np", "pp", "nb")], range)

## --- Simpler model on municipal totals, as in the slides --------------------------
## log mu_i = log P_i + beta_0 + beta_1 share_i + v_i: the share of elderly
## people as the only covariate. In the slides the share is computed with age
## classes >= 15, i.e. 70+; share65 uses classes >= 14 (65+).
fit_glmm65 <- glmer(deaths ~ share65 + (1 | municipality) + offset(log(PY)),
                    data = mun, family = poisson)
fit_glmm70 <- glmer(deaths ~ share70 + (1 | municipality) + offset(log(PY)),
                    data = mun, family = poisson)
cmp <- rbind(share65 = c(fixef(fit_glmm65), sd = attr(VarCorr(fit_glmm65)$municipality, "stddev"),
                         AIC = AIC(fit_glmm65)),
             share70 = c(fixef(fit_glmm70), sd = attr(VarCorr(fit_glmm70)$municipality, "stddev"),
                         AIC = AIC(fit_glmm70)))
colnames(cmp)[1:2] <- c("intercept", "share")
round(cmp, 3)

out <- rr; out[, c("E", "np", "pp", "nb")] <- round(out[, c("E", "np", "pp", "nb")], 4)
save_table(out, "veneto_glmm_relative_risks")
save_table(data.frame(model = rownames(aic), aic, row.names = NULL), "veneto_glmm_aic")
save_table(data.frame(share = rownames(cmp), round(cmp, 4), row.names = NULL),
           "veneto_glmm_share65_vs_share70")
saveRDS(list(model2 = model2, model3 = model3, rr = rr, vdat = vdat),
        "output/veneto_glmm_models.rds")
