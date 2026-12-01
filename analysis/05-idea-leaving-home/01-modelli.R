## ===========================================================================
## analysis/05-idea-leaving-home/01-modelli.R
## Leaving the parental home: competing risks models (Lab 3).
## Tables are saved in output/tables (prefix idea_home_).
## ===========================================================================

source("R/model_helpers.R")
library(cmprsk)

dat <- readRDS("data/processed/idea_leaving_home_clean.rds")
rhs <- "female + cohort + area + medu + nsib"
reasons <- levels(dat$reason)[-1]

## --- Cause-specific Cox models, six destinations ---------------------------------
cs <- cs_cox(rhs, "age", "cause", reasons, dat)
cshr <- sapply(cs, function(m) exp(coef(m)))
round(cshr, 2)
save_table(data.frame(term = rownames(cshr), round(cshr, 3)), "idea_home_cshr_6dest")

## --- Stacked data: can destinations be merged? --------------------------------------
stack <- stack_competing(dat, "cause", reasons)
merge_test <- function(pair) {
  two <- droplevels(subset(stack, k %in% pair))
  m.spec <- coxph(as.formula(paste("Surv(age, status) ~ strata(k) + (", rhs, "):k")),
                  data = two)
  m.comm <- coxph(as.formula(paste("Surv(age, status) ~ strata(k) +", rhs)),
                  data = two)
  a <- anova(m.comm, m.spec)
  data.frame(destinations = paste(pair, collapse = " + "),
             chisq = round(a$Chisq[2], 2), df = a$Df[2],
             p = signif(a$`Pr(>|Chi|)`[2], 3))
}
tests <- rbind(merge_test(c("independence", "other")),
               merge_test(c("marriage", "cohabitation")))
tests
save_table(tests, "idea_home_merge_tests")

## --- Five destinations: independence and other merged ---------------------------------
dat$dest <- c(0, 1, 2, 3, 4, 5, 5)[dat$cause + 1]
dest.lab <- c("marriage", "cohabitation", "work", "study", "indep/other")
dat$fdest <- factor(dat$dest, levels = 0:5, labels = c("censored", dest.lab))

## common effect of the number of siblings
stack5 <- stack_competing(dat, "dest", dest.lab)
m.spec5 <- coxph(Surv(age, status) ~ strata(k) +
                   (female + cohort + area + medu + nsib):k, data = stack5)
m.comm5 <- coxph(Surv(age, status) ~ strata(k) +
                   (female + cohort + area + medu):k + nsib, data = stack5)
anova(m.comm5, m.spec5)
save_table(hr_table(m.comm5), "idea_home_cox_common_nsib")

## --- Cumulative incidence functions -------------------------------------------------
aj <- survfit(Surv(age, fdest) ~ 1, data = dat)
pst <- summary(aj, times = c(20, 24, 28))$pstate
dimnames(pst) <- list(c("age 20", "age 24", "age 28"), c("at home", dest.lab))
round(pst, 3)
save_table(data.frame(age = c(20, 24, 28), round(pst, 4), check.names = FALSE),
           "idea_home_cif")

## by cohort, with Gray's test
ci <- cuminc(dat$age, dat$dest, dat$cohort, cencode = 0)
gray <- data.frame(destination = dest.lab, statistic = round(ci$Tests[, "stat"], 2),
                   p.value = signif(ci$Tests[, "pv"], 3))
gray
save_table(gray, "idea_home_gray_test")

## --- Fine and Gray models ------------------------------------------------------------
fg.coh <- fine_gray(rhs, "age", "fdest", "cohabitation", dat)
fg.mar <- fine_gray(rhs, "age", "fdest", "marriage", dat)
comp <- data.frame(term = names(coef(fg.mar)),
                   CSHR.marriage = exp(coef(cs$marriage)),
                   SHR.marriage  = exp(coef(fg.mar)),
                   CSHR.cohab    = exp(coef(cs$cohabitation)),
                   SHR.cohab     = exp(coef(fg.coh)), row.names = NULL)
comp[, -1] <- round(comp[, -1], 3)
comp
save_table(comp, "idea_home_cshr_vs_shr")

cox.zph(fg.coh)
cox.zph(fg.mar)

saveRDS(list(cs = cs, m.comm5 = m.comm5, aj = aj, ci = ci,
             fg.coh = fg.coh, fg.mar = fg.mar, dest.lab = dest.lab),
        "output/idea_home_models.rds")
