## ===========================================================================
## analysis/08-olympics-discrete-time/01-modelli.R
## Time to the first gold medal: discrete-time regression models (logistic and
## complementary log-log) on person-period data.
## Tables in output/tables (prefix olympics_dt_).
## ===========================================================================

source("R/model_helpers.R")

pp <- readRDS("data/processed/olympics_first_gold_clean.rds")
pp <- subset(pp, !is.na(Age))                # 54 records without age

## The discrete-time likelihood is the likelihood of a binary model for the
## person-period indicator `gold`. The duration enters as covariate: `app`
## (appearance 1, 2, 3, 4+) is a step-function baseline hazard.
## Covariates: sex, age (quadratic), competing at home, sport.
f <- gold ~ app + female + age10 + I(age10^2) + AtHome + Sport

## --- Logit link: proportional odds model ----------------------------------------------
dt.logit <- glm(f, family = binomial(link = "logit"), data = pp)
summary(dt.logit)
## exp(coef) = odds ratios of winning at a given appearance (given no gold before)
or <- hr_table(dt.logit); names(or)[2] <- "OR"
save_table(or, "olympics_dt_logit")
or[1:8, ]

## Is the duration dependence significant? Likelihood ratio test
dt.noapp <- update(dt.logit, . ~ . - app)
anova(dt.noapp, dt.logit, test = "Chisq")

## --- Complementary log-log link: grouped-time proportional hazards model -------------
## exp(coef) are hazard ratios of the underlying continuous-time model; with a
## rare event (h around 3%) they are very close to the odds ratios of the logit.
dt.cloglog <- glm(f, family = binomial(link = "cloglog"), data = pp)
comp <- data.frame(term = names(coef(dt.logit)),
                   OR.logit = exp(coef(dt.logit)), HR.cloglog = exp(coef(dt.cloglog)),
                   row.names = NULL)
comp[, -1] <- round(comp[, -1], 3)
comp[1:8, ]
save_table(comp, "olympics_dt_logit_vs_cloglog")
AIC(dt.logit, dt.cloglog)

## --- Is the home advantage the same for men and women? --------------------------------
## (it is not: OR of competing at home about 2.3 for men and 0.9 for women)
dt.int <- update(dt.logit, . ~ . + AtHome:female)
anova(dt.logit, dt.int, test = "Chisq")

saveRDS(list(dt.logit = dt.logit, dt.cloglog = dt.cloglog),
        "output/olympics_dt_models.rds")
