## ===========================================================================
## analysis/26-contracept-multistate/01-modelli.R
## Competing risks in discrete time without frailty: multinomial logit for the
## episodes of use (discontinuation vs switch vs no event), and the
## "individualised" binary logits that approximate it (IIA property).
## Tables in output/tables (prefix contracept_).
## ===========================================================================

source("R/model_helpers.R")
library(mclogit)
cc  <- readRDS("data/processed/contracept_clean.rds")
use <- cc$use

## duration of use as a step function (reference: 0-5 months); covariates
f.use <- ~ dur6_11 + dur12_23 + dur24_35 + dur36 + age2 + age3 + educ2 + educ3 +
  urban + socio2 + socio3 + m2 + m3 + m4

## multinomial logit on counts: months without event, discontinuation, switch
## (atrisk months per interval, constant monthly hazards within the interval)
cr0 <- mblogit(update(f.use, cbind(none, disc, switch) ~ .), data = use,
               control = mclogit.control(trace = FALSE))
summary(cr0)

## individualised regressions: each event against "no event", dropping the
## intervals that end with the competing event
ind.disc   <- glm(update(f.use, cbind(disc, none) ~ .), family = binomial,
                  data = subset(use, switch == 0))
ind.switch <- glm(update(f.use, cbind(switch, none) ~ .), family = binomial,
                  data = subset(use, disc == 0))
b.cr0 <- coef(cr0)
tab <- data.frame(term = names(coef(ind.disc)),
                  mlogit_disc   = b.cr0[grep("^disc~", names(b.cr0))],
                  indiv_disc    = coef(ind.disc),
                  mlogit_switch = b.cr0[grep("^switch~", names(b.cr0))],
                  indiv_switch  = coef(ind.switch), row.names = NULL)
print(tab, digits = 3)               # the two sets of estimates are very close
save_table(tab, "contracept_mlogit_vs_individualised")
saveRDS(cr0, "output/contracept_cr0.rds")
