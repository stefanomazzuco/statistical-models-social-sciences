## ===========================================================================
## analysis/22-ess-multilevel/01-modelli.R
## Linear hierarchical models for attitudes towards immigrants (ESS 11):
## null model and ICC, empirical Bayes shrinkage, pooling / no pooling /
## partial pooling, random slopes, group-level predictor, cross-level
## interaction. Tables in output/tables (prefix ess_), models in
## output/ess_models.rds (used by 02-grafici.R).
## ===========================================================================

source("R/model_helpers.R")
library(lme4)
ctrl <- lmerControl(optimizer = "bobyqa")
ess <- readRDS("data/processed/ess_attitudes_clean.rds")
d <- ess$d

## --- 1. Null model: how much do regions differ? ----------------------------------
m0  <- lmer(att ~ 1 + (1 | reg), data = d, control = ctrl)
vc0 <- as.data.frame(VarCorr(m0))$vcov        # sigma^2_alpha, sigma^2_eps
icc <- vc0[1] / sum(vc0)
round(c(sigma2_alpha = vc0[1], sigma2_eps = vc0[2], ICC = icc), 3)   # ICC 0.21

## --- 2. Empirical Bayes estimates of the regional means ---------------------------
## sigma^2: pooled within-region variance; tau^2: method of moments.
## B_j = (sigma^2/n_j) / (sigma^2/n_j + tau^2) is the shrinkage factor.
reg.stats <- do.call(rbind, lapply(split(d, d$reg), function(x)
  data.frame(reg = x$reg[1], cntry = x$cntry[1], n = nrow(x), ybar = mean(x$att),
             s2 = if (nrow(x) > 1) var(x$att) else NA, for_share = x$for_share[1])))
J        <- nrow(reg.stats)
ybar.all <- mean(d$att)
sig2 <- sum((reg.stats$n - 1) * reg.stats$s2, na.rm = TRUE) / (nrow(d) - J)
tau2 <- max(0, var(reg.stats$ybar) - mean(sig2 / reg.stats$n))
reg.stats$B  <- (sig2 / reg.stats$n) / (sig2 / reg.stats$n + tau2)
reg.stats$js <- ybar.all + (1 - reg.stats$B) * (reg.stats$ybar - ybar.all)
## predicted intercepts of the null model: the same estimator, with the
## variances estimated by REML
reg.stats$pp <- coef(m0)$reg[reg.stats$reg, "(Intercept)"]
round(c(sigma2 = sig2, tau2 = tau2, cor_EB_lmer = cor(reg.stats$js, reg.stats$pp)), 3)
## share of the distance from the mean that is kept (1 - B_j)
round(100 * tau2 / (tau2 + sig2 / c(5, 20, 200)))

## --- 3. Education: complete pooling, no pooling, partial pooling ------------------
pool     <- lm(att ~ edu_c, data = d)
unpool   <- lm(att ~ edu_c + factor(reg) - 1, data = d)
partpool <- lmer(att ~ edu_c + (1 | reg), data = d, control = ctrl)
b.edu <- c(pool = unname(coef(pool)[2]), unpool = unname(coef(unpool)["edu_c"]),
           partpool = unname(fixef(partpool)[2]))
round(b.edu, 3)          # the gradient falls by about a fifth within regions

partpool.ml <- update(partpool, REML = FALSE)
anova(partpool.ml, pool)       # partial pooling better than complete pooling
anova(partpool.ml, unpool)     # no pooling "better" by LRT, with 293 parameters
BIC(pool, partpool.ml, unpool) # ... but not by BIC

## --- 4. Random slope of education ------------------------------------------------
partpool.s <- lmer(att ~ edu_c + (1 + edu_c | reg), data = d, control = ctrl)
VarCorr(partpool.s)
anova(partpool.s, partpool)    # refitted by ML
sd.b1 <- attr(VarCorr(partpool.s)$reg, "stddev")["edu_c"]
## 95% of the regional slopes
round(fixef(partpool.s)[2] + c(-1.96, 1.96) * sd.b1, 3)

## no-pooling slopes (regions with >= 3 respondents and some variation in
## education) against the partial pooling ones
np.slopes <- do.call(rbind, lapply(split(d, d$reg), function(x)
  if (nrow(x) >= 3 && sd(x$eduyrs) > 0)
    data.frame(reg = x$reg[1], n = nrow(x), b = coef(lm(att ~ edu_c, data = x))[2])))
np.slopes$pp <- coef(partpool.s)$reg[np.slopes$reg, "edu_c"]
round(rbind(no_pooling = range(np.slopes$b), partial = range(np.slopes$pp)), 2)

## --- 5. Group-level predictor: share of foreign citizens ---------------------------
mA <- lmer(att ~ edu_c + age10 + female + urban + (1 + edu_c | reg),
           data = d, control = ctrl)
mB <- update(mA, . ~ . + for10)            # + share of foreign citizens (10 pp)
mC <- update(mB, . ~ . + cntry)            # + country fixed effects
sd.int <- sapply(list(A = mA, B = mB, C = mC), function(m)
  unname(attr(VarCorr(m)$reg, "stddev")["(Intercept)"]))
grp <- data.frame(model = c("A: no z_j", "B: + share", "C: + share + country"),
                  sd_intercept = sd.int,
                  var_explained = c(NA, 1 - sd.int[2:3]^2 / sd.int[1]^2),
                  b_share = c(NA, fixef(mB)["for10"], fixef(mC)["for10"]))
print(grp, digits = 3)

## --- 6. Cross-level interaction ---------------------------------------------------
mD <- lmer(att ~ edu_c * for10 + age10 + female + urban + (1 + edu_c | reg),
           data = d, control = ctrl)
round(coef(summary(mD)), 3)
anova(update(mD, REML = FALSE), update(mB, REML = FALSE))
sd.slope <- c(B = unname(attr(VarCorr(mB)$reg, "stddev")["edu_c"]),
              D = unname(attr(VarCorr(mD)$reg, "stddev")["edu_c"]))
round(sd.slope, 3)

## --- tables and models ----------------------------------------------------------
fe <- function(m, name) data.frame(model = name, term = names(fixef(m)),
                                   estimate = fixef(m),
                                   se = sqrt(diag(as.matrix(vcov(m)))), row.names = NULL)
save_table(rbind(fe(partpool, "partpool"), fe(partpool.s, "random slope"),
                 fe(mA, "A"), fe(mB, "B"), fe(mD, "D")), "ess_fixed_effects")
save_table(grp, "ess_group_level")
save_table(reg.stats, "ess_regional_means")
save_table(np.slopes, "ess_regional_slopes")
saveRDS(list(m0 = m0, pool = pool, unpool = unpool, partpool = partpool,
             partpool.s = partpool.s, mA = mA, mB = mB, mC = mC, mD = mD,
             reg.stats = reg.stats, np.slopes = np.slopes, sig2 = sig2, tau2 = tau2),
        "output/ess_models.rds")
