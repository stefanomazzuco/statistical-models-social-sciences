## ===========================================================================
## R/model_helpers.R
## Shared functions for fitting and summarising models.
## ===========================================================================

library(survival)

## table of hazard ratios with 95% CI and p-values from a coxph / crr fit
hr_table <- function(fit, digits = 3) {
  b  <- if (inherits(fit, "crr")) fit$coef else
        if (inherits(fit, "merMod")) lme4::fixef(fit) else coef(fit)
  se <- sqrt(diag(as.matrix(if (inherits(fit, "crr")) fit$var else vcov(fit))))
  out <- data.frame(term = names(b), HR = exp(b),
                    lower = exp(b - 1.96 * se), upper = exp(b + 1.96 * se),
                    p = 2 * pnorm(-abs(b / se)), row.names = NULL)
  out[, -1] <- round(out[, -1], digits)
  out
}

## save a data frame as csv in output/tables
save_table <- function(x, name, dir = "output/tables") {
  dir.create(dir, showWarnings = FALSE, recursive = TRUE)
  write.csv(x, file.path(dir, paste0(name, ".csv")), row.names = FALSE)
  invisible(x)
}

## --- Competing risks --------------------------------------------------------

## one cause-specific Cox model per destination (other exits censored)
cs_cox <- function(formula.rhs, time, cause, causes, data) {
  fits <- lapply(seq_along(causes), function(k) {
    f <- as.formula(paste0("Surv(", time, ", ", cause, " == ", k, ") ~ ",
                           formula.rhs))
    coxph(f, data = data)
  })
  setNames(fits, causes)
}

## stacked (Lunn-McNeil) data: one row per subject and destination
stack_competing <- function(data, cause, labels) {
  st <- do.call(rbind, lapply(seq_along(labels), function(k) {
    x <- data; x$k <- k; x$status <- as.numeric(data[[cause]] == k); x }))
  st$k <- factor(st$k, levels = seq_along(labels), labels = labels)
  st
}

## Fine and Gray model with survival::finegray
fine_gray <- function(formula.rhs, time, status, etype, data) {
  f0 <- as.formula(paste0("Surv(", time, ", ", status, ") ~ ", formula.rhs))
  fg <- finegray(f0, data = data, etype = etype)
  coxph(as.formula(paste("Surv(fgstart, fgstop, fgstatus) ~", formula.rhs)),
        weights = fgwt, data = fg)
}
