## ===========================================================================
## R/clean_data.R
## Shared functions to read and clean the raw data sets.
## One section per data set: add new sections below when new data arrive.
## ===========================================================================

## ---------------------------------------------------------------------------
## Generic date utilities
## ---------------------------------------------------------------------------

## date in century months (months since January 1900)
cm <- function(year, month) (year - 1900) * 12 + month

## date in century months from year, month and age (used if the year is
## missing): missing month -> June; missing year -> birth + age + 6 months.
## Years coded >= 3000 ("not happened") are treated as missing.
date_cm <- function(year, month, age, tb) {
  year[!is.na(year) & year >= 3000] <- NA
  out <- cm(year, ifelse(is.na(month), 6, month))
  ifelse(is.na(out), tb + round(age * 12) + 6, out)
}

## SPSS dates are seconds since 14 October 1582
spss_date <- function(x) as.Date(x / 86400, origin = "1582-10-14")

## ---------------------------------------------------------------------------
## IDEA Giovani survey (2004)
## ---------------------------------------------------------------------------

## read the raw file and add identifier, date of birth and interview date
read_idea <- function(file = "data/raw/IDEA_TOT.csv") {
  idea <- read.csv(file, header = TRUE, sep = ",")
  idea$id <- seq_len(nrow(idea))
  idea$TB <- cm(as.numeric(idea$yr1), as.numeric(idea$mo1))   # birth
  today <- spss_date(idea$oggi[1])                            # interview
  idea$TI <- cm(as.numeric(format(today, "%Y")),
                as.numeric(format(today, "%m")))
  idea
}

## common covariates
idea_cohort <- function(cleta) factor(cleta, levels = 2:1,
                                      labels = c("1966-70", "1976-80"))
idea_area <- function(rip_geo)
  factor(c("North", "North", "Centre", "South", "South")[rip_geo],
         levels = c("North", "Centre", "South"))

## type of contract: type = 1 employee, 2 self-employed; contr = contract code
contract_type <- function(type, contr) {
  ifelse(!is.na(contr) & contr == 1, "permanent",
  ifelse(!is.na(contr) & contr %in% 2:5, "atypical",
  ifelse((!is.na(type) & type == 2) | (!is.na(contr) & contr == 6),
         "selfemp/none", NA)))
}

## --- Job episodes (Lab 2) ---------------------------------------------------
## One row per job episode (first job; current or last job), with duration,
## event indicator and covariates. Same construction as in the Lab 2 handout.
build_idea_jobs <- function(idea) {
  TI <- idea$TI[1]; TB <- idea$TB; n <- nrow(idea)
  occ <- with(idea, !is.na(condprof) & condprof == 1)                 # employed
  non <- with(idea, !is.na(condprof) & condprof != 1 & lavpass %in% 1) # not empl.
  cur.s <- with(idea, date_cm(attanno, attmese, atteta, TB))
  f0.s <- with(idea, date_cm(inizann0, inizmes0, inizeta0, TB))
  f0.f <- with(idea, date_cm(fineann0, finemes0, fineeta0, TB))
  f1.s <- with(idea, date_cm(inizann1, inizmes1, inizeta1, TB))
  f1.f <- with(idea, date_cm(fineann1, finemes1, fineeta1, TB))
  rec.s <- with(idea, date_cm(annoiniz, meseiniz, etainiz, TB))
  rec.f <- with(idea, date_cm(annofin, mesedis, etadis, TB))
  rec.open <- !is.na(idea$annofin) & idea$annofin >= 3000
  rec.f[rec.open] <- TI

  episode <- function(sel, ts, tf, ev, noj, ctr)
    data.frame(id = idea$id[sel], TSTART = ts[sel], TFIN = tf[sel],
               EVENT = ev[sel], NOJ = noj, contract = ctr[sel])
  c.cur <- contract_type(idea$lavoro0, idea$contrat0)
  dat <- rbind(
    episode(occ & idea$primola0 %in% 1, cur.s, rep(TI, n), rep(0, n), 1, c.cur),
    episode(occ & idea$primola0 %in% 2, f0.s, f0.f, rep(1, n), 1,
            contract_type(idea$primola1, idea$contrpa0)),
    episode(occ & idea$primola0 %in% 2, cur.s, rep(TI, n), rep(0, n), 2, c.cur),
    episode(non, f1.s, f1.f, rep(1, n), 1,
            contract_type(idea$primola2, idea$contrpa1)),
    episode(non & idea$recelav %in% 1 & idea$primlav %in% 2, rec.s, rec.f,
            as.numeric(!rec.open), 2, contract_type(idea$lavoro1, idea$contrat1)))
  dat <- dat[order(dat$id, dat$NOJ), ]

  ## entry into the labour market = start of the first job
  TE <- with(subset(dat, NOJ == 1), setNames(TSTART, id))
  dat$TE <- TE[as.character(dat$id)]
  dat <- merge(dat, idea[, c("id", "sesso", "livistr", "cleta", "rip_geo", "TB")],
               by = "id")
  dat <- subset(dat, !is.na(TSTART) & !is.na(TFIN) & !is.na(TE) &
                  TFIN >= TSTART & TSTART >= TE & (TE - TB) / 12 >= 14)

  dat$DUR <- dat$TFIN - dat$TSTART + 1
  dat$female <- as.numeric(dat$sesso == 2)
  dat$EDU <- c(19, 18, 16, 13, 11, 8, 5)[dat$livistr]   # years of schooling
  dat$cohort <- idea_cohort(dat$cleta)
  dat$area <- idea_area(dat$rip_geo)
  dat$lfx <- dat$TSTART - dat$TE                        # experience (months)
  dat$age0 <- (dat$TSTART - dat$TB) / 12                # age at start
  dat$contract <- relevel(factor(dat$contract), ref = "permanent")
  dat <- subset(dat, !is.na(EDU) & !is.na(contract))
  rownames(dat) <- NULL
  dat[, c("id", "NOJ", "TSTART", "TFIN", "DUR", "EVENT", "female", "EDU",
          "cohort", "area", "lfx", "age0", "contract")]
}

## --- Leaving the parental home (Lab 3) --------------------------------------
## One row per respondent: age at first leaving (or censoring) and reason.
## Sample selection: drop missing/inconsistent date or reason, exits before
## age 14, missing covariates; administrative censoring at age `max.age`.
## Returns the data with the attribute "selection" (counts of dropped cases).
build_idea_leaving_home <- function(idea, max.age = 28) {
  TB <- idea$TB; TI <- idea$TI[1]
  ## annolasc/meselasc: date of leaving (3000 = not left); etalasc: age at
  ## leaving if the date is not remembered; motlasc2: reason
  yr <- idea$annolasc
  yr[!is.na(yr) & yr >= 3000] <- NA
  TL <- date_cm(yr, idea$meselasc, idea$etalasc, TB)
  left <- !is.na(idea$motlasc2) | !is.na(yr) | !is.na(idea$etalasc)

  drop1 <- left & (is.na(TL) | is.na(idea$motlasc2) | TL >= TI)
  age <- ifelse(left, TL - TB, TI - TB) / 12
  drop2 <- !drop1 & left & age < 14

  ## mother's education (titmadre): 1-3 university, 4-5 upper secondary,
  ## 6-9 lower secondary or less
  medu <- cut(idea$titmadre, breaks = c(0, 3, 5, 9),
              labels = c("high", "medium", "low"))
  ## number of siblings, top-coded at 4
  nsib <- ifelse(idea$fratsore == 2, 0, pmin(idea$quanfrat, 4))
  drop3 <- !drop1 & !drop2 & (is.na(medu) | is.na(nsib))
  keep <- !drop1 & !drop2 & !drop3

  reasons <- c("marriage", "cohabitation", "work", "study",
               "independence", "other")
  dat <- data.frame(id = idea$id, age = age,
                    cause = ifelse(left, idea$motlasc2, 0),
                    female = as.numeric(idea$sesso == 2),
                    cohort = idea_cohort(idea$cleta),
                    area = idea_area(idea$rip_geo),
                    medu = factor(medu, levels = c("low", "medium", "high")),
                    nsib = nsib)[keep, ]

  adm.left <- dat$cause > 0 & dat$age > max.age
  adm.home <- dat$cause == 0 & dat$age > max.age
  dat$cause[dat$age > max.age] <- 0
  dat$age <- round(pmin(dat$age, max.age), 4)
  dat$reason <- factor(c("censored", reasons)[dat$cause + 1],
                       levels = c("censored", reasons))
  rownames(dat) <- NULL
  dat <- dat[, c("id", "age", "cause", "reason", "female", "cohort",
                 "area", "medu", "nsib")]

  attr(dat, "selection") <- c(
    respondents = nrow(idea), missing.date.reason = sum(drop1),
    left.before.14 = sum(drop2), missing.covariates = sum(drop3),
    final = nrow(dat), censored.left.after.max = sum(adm.left),
    censored.home.at.max = sum(adm.home))
  dat
}

## ---------------------------------------------------------------------------
## NLSY79: marriage durations (divorce_NLSY.csv)
## ---------------------------------------------------------------------------

## One row per marriage. Adds the event indicator, two-year birth cohorts and
## the timing of children; sets impossible values to NA. The raw variable
## names are kept, so the code of the book chapter works unchanged.
build_nlsy_divorce <- function(file = "data/raw/divorce_NLSY.csv") {
  d <- read.csv(file, header = TRUE, sep = ",")

  d$event <- 1 - d$CENSOR                       # 1 = separation/divorce
  d$BIRTY2 <- cut(d$BIRTHYY, breaks = c(56, 58, 60, 62, 64),
                  labels = c("1957-58", "1959-60", "1961-62", "1963-64"))

  ## -99 = missing
  for (v in c("R0006500", "POVERTY", "time2", "numkid2", "time3", "numkid3"))
    d[[v]][d[[v]] == -99] <- NA

  ## age at marriage: 39 values above 60 (up to 23,483) are data errors;
  ## AGE_DIFF is corrupted in the same rows
  bad <- d$AGEMAR > 60
  d$AGEMAR[bad] <- NA
  d$AGE_DIFF[bad] <- NA

  ## children: time1, time2, time3 are the ends of the intervals with 0, 1, 2
  ## children (years since marriage); numint = number of intervals. The last
  ## interval can end after MARDUR, so births after the end of the marriage
  ## are not counted.
  d$tchild1 <- ifelse(d$numint >= 2, d$time1, NA)   # birth of first child
  d$tchild2 <- ifelse(d$numint == 3, d$time2, NA)   # birth of second child
  d$nkids <- (!is.na(d$tchild1) & d$tchild1 < d$MARDUR) +
             (!is.na(d$tchild2) & d$tchild2 < d$MARDUR)
  d
}

## ---------------------------------------------------------------------------
## Winter Olympics 1968-2014 (WinterOlympics.csv)
## ---------------------------------------------------------------------------

## Person-period data for the time to the first gold medal in an event.
## Spell = athlete (ID) x event; period = Olympic appearance in that event.
## Appearances after the first gold are dropped (no longer at risk).
## fix.1984 = TRUE codes Yugoslavia (YUG) as the host of Sarajevo 1984
## (the raw file uses BIH, so no athlete is "at home" in 1984).
build_olympics_first_gold <- function(file = "data/raw/WinterOlympics.csv",
                                      fix.1984 = TRUE) {
  d <- read.csv(file, header = TRUE)
  d <- d[!is.na(d$ID), ]                         # 105 empty rows
  if (fix.1984) d$Nation[d$Year == 1984] <- "YUG"
  d$AtHome <- as.integer(d$NOC == d$Nation)

  ## spell identifier: ID x event (Name x Event merges 7 pairs of namesakes)
  d$spell <- paste(d$ID, d$Event, sep = ":")
  d <- d[order(d$spell, d$Year), ]
  ## period = appearance number in the event. It is taken from the raw file,
  ## where it was computed on all the Games since 1924: spells whose first
  ## observed appearance is > 1 started before 1968 (left truncation)
  d$period <- d$appearances
  ## the raw counts merge namesakes (e.g. the two short-track skaters named
  ## Yang Yang): where the numbers of a spell are not consecutive, renumber
  ## the appearances 1, 2, ... (these athletes all started after 1968)
  bad <- ave(d$period, d$spell, FUN = function(p)
    any(diff(p) != 1)) == 1
  d$period[bad] <- ave(d$Year[bad], d$spell[bad], FUN = seq_along)
  d$entry <- ave(d$period, d$spell, FUN = min)   # first observed appearance
  d$gold <- as.integer(!is.na(d$Medal) & d$Medal == "Gold")

  ## drop appearances after the first gold medal
  prevgold <- ave(d$gold, d$spell, FUN = function(x) cumsum(x) - x)
  d <- d[prevgold == 0, ]

  d$female <- as.integer(d$Sex == "F")
  d$age10  <- (d$Age - 25) / 10                  # age centred at 25, in decades
  d$app    <- factor(pmin(d$period, 4), levels = 1:4,
                     labels = c("1", "2", "3", "4+"))
  rownames(d) <- NULL
  d[, c("spell", "ID", "Name", "Sex", "female", "Age", "age10", "NOC", "Team",
        "Year", "City", "Sport", "Event", "Medal", "AtHome", "entry", "period",
        "app", "gold")]
}

## One row per spell (for Kaplan-Meier): first observed appearance (entry),
## last observed appearance (period) and event indicator
olympics_spells <- function(pp) {
  last <- !duplicated(pp$spell, fromLast = TRUE)
  s <- pp[last, c("spell", "ID", "Sex", "female", "NOC", "Sport", "Event",
                  "entry", "period", "gold")]
  rownames(s) <- NULL
  s
}

## ---------------------------------------------------------------------------
## Italy's penalty takers at Zenica, 2026 (zenica_penalties.csv)
## ---------------------------------------------------------------------------

## Career penalty records before the match, with the observed proportion
## scored (MLE, undefined for players without penalties)
build_zenica <- function(file = "data/raw/zenica_penalties.csv") {
  Z <- read.csv(file, header = TRUE, stringsAsFactors = FALSE)
  stopifnot(all(Z$taken == Z$scored + Z$missed))
  Z$status <- factor(Z$status, levels = c("on the pitch", "substituted", "sent off"))
  Z$has_data <- Z$taken > 0
  Z$mle <- ifelse(Z$has_data, Z$scored / Z$taken, NA)
  Z
}

## James-Stein estimates of binomial proportions with unequal n (normal
## approximation, standardised scale), shrinking towards the pooled
## proportion; players without data receive the pooled proportion.
## Returns the estimates with the attributes p.team, S and c.
james_stein_prop <- function(y, n) {
  ok <- n > 0
  k <- sum(ok)
  p <- y[ok] / n[ok]
  p.team <- sum(y[ok]) / sum(n[ok])              # target: pooled proportion
  sigma2 <- p.team * (1 - p.team) / n[ok]         # variance of each MLE
  S <- sum((p - p.team)^2 / sigma2)
  c <- if (S > 0) max(0, 1 - (k - 3) / S) else 0  # positive-part shrinkage
  est <- rep(p.team, length(n))
  est[ok] <- p.team + c * (p - p.team)
  structure(est, p.team = p.team, S = S, c = c)
}

## ---------------------------------------------------------------------------
## US presidential election 2016: ANES survey, results, post-stratification
## ---------------------------------------------------------------------------

## Reads the three files and codes the categories identically in the survey
## and in the post-stratification table. z12 = logit of the Obama 2012
## two-party share (state-level predictor). Returns a list.
build_election2016 <- function(dir = "data/raw") {
  anes <- read.csv(file.path(dir, "anes2016_mrp.csv"))
  res  <- read.csv(file.path(dir, "us_pres_2012_2016_state.csv"))
  ps   <- read.csv(file.path(dir, "poststrat_acs2016.csv"))
  lev <- list(age  = c("18-29", "30-44", "45-64", "65+"),
              race = c("White", "Black", "Hispanic", "Other"),
              educ = c("HS or less", "Some college", "BA", "Postgrad"))
  res$z12 <- qlogis(res$obama12)
  fix_levels <- function(d) {
    for (v in names(lev)) d[[v]] <- factor(d[[v]], levels = lev[[v]])
    d$state <- factor(d$state, levels = res$state)
    d
  }
  anes <- fix_levels(merge(anes, res[, c("state", "z12")], by = "state"))
  ps   <- fix_levels(merge(ps,   res[, c("state", "z12")], by = "state"))
  stopifnot(!anyNA(anes), !anyNA(ps), nlevels(anes$state) == 51)
  list(anes = anes, res = res, ps = ps,
       ## national two-party share 2016 (certified, FEC): 65,853,514 vs 62,984,828
       nat_true = 65853514 / (65853514 + 62984828))
}

## ---------------------------------------------------------------------------
## Veneto: deaths and population by municipality and age class, 2018
## ---------------------------------------------------------------------------

## Age classes CL_ETA2: 0 = age 0, 1 = 1-4, 2 = 5-9, ..., k = 5(k-1) to 5k-1,
## ..., 21 = 100+ (so 14 = 65-69 and 15 = 70-74).
veneto_age_labels <- c("0", "1-4", paste(seq(5, 95, 5), seq(9, 99, 5), sep = "-"),
                       "100+")

## One row per municipality x age class (the file is latin-1 encoded)
read_veneto_mortality <- function(file = "data/raw/Mortality_mun_Veneto_2018.csv") {
  V <- read.csv(file, encoding = "latin1")
  V$Municipality <- iconv(V$Municipality, "latin1", "UTF-8")
  data.frame(municipality = V$Municipality,
             age_class    = V$CL_ETA2,
             age          = factor(veneto_age_labels[V$CL_ETA2 + 1],
                                   levels = veneto_age_labels),
             deaths       = V$T_18,
             pop_m        = V$Tot.Maschi18,
             pop_f        = V$Tot.Femmine18,
             PY           = V$Tot.Maschi18 + V$Tot.Femmine18)  # exposure
}

## One row per municipality: deaths, population, share of elderly people and
## CV class of the crude death rate (Statistics Canada thresholds)
build_veneto_municipalities <- function(v) {
  mun <- aggregate(cbind(deaths, PY) ~ municipality, data = v, FUN = sum)
  p65 <- aggregate(PY ~ municipality, data = subset(v, age_class >= 14), FUN = sum)
  p70 <- aggregate(PY ~ municipality, data = subset(v, age_class >= 15), FUN = sum)
  mun$share65 <- p65$PY[match(mun$municipality, p65$municipality)] / mun$PY
  mun$share70 <- p70$PY[match(mun$municipality, p70$municipality)] / mun$PY
  mun$rate <- mun$deaths / mun$PY                   # crude death rate
  mun$cv <- 1 / sqrt(mun$deaths)                    # CV of a Poisson rate
  mun$cv_class <- cut(mun$cv, c(0, 0.165, 0.333, Inf),
                      labels = c("Acceptable", "Marginal", "Unacceptable"),
                      include.lowest = TRUE)
  mun
}

## ---------------------------------------------------------------------------
## US presidential election 2024: ANES survey and state results
## ---------------------------------------------------------------------------

## Survey (two-party voters by state) and results; z20 = logit of the Biden
## 2020 two-party share (state-level predictor). States without respondents
## (Wyoming) are kept as factor levels. Returns a list.
build_election2024 <- function(dir = "data/raw") {
  anes <- read.csv(file.path(dir, "anes2024_state.csv"))
  res  <- read.csv(file.path(dir, "us_pres_2020_2024_state.csv"))
  res$z20 <- qlogis(res$biden20)
  anes <- merge(anes, res[, c("state", "z20")], by = "state")
  anes$state <- factor(anes$state, levels = res$state)
  list(anes = anes, res = res,
       nat_true = sum(res$dem24) / sum(res$dem24 + res$rep24))
}

## ---------------------------------------------------------------------------
## ESS Round 11: attitudes towards immigrants in European regions
## ---------------------------------------------------------------------------

## Share of foreign citizens in the labour force 15-74 by NUTS region
## (Eurostat LFS 2023, table lfst_r_lfsd2pwn). Returns a data frame with one
## row per geo code: TOTAL, NAT (nationals), FOR (foreigners), for_share.
## When the count of foreigners is suppressed (low reliability) the share is
## computed as (TOTAL - NAT) / TOTAL.
## The ESS uses NUTS 2016/2021 codes, Eurostat NUTS 2024: rows with the old
## codes are added for Portugal (PT16-PT18) and the Netherlands (NL31, NL33).
read_eurostat_foreigners <- function(file = "data/raw/eurostat_foreigners.csv") {
  eu  <- read.csv(file)
  geo <- unique(eu$geo)
  cnt <- function(cit) {
    x <- eu[eu$citizen == cit, ]
    setNames(x$OBS_VALUE, x$geo)[geo]
  }
  w <- data.frame(geo = geo, TOTAL = cnt("TOTAL"), NAT = cnt("NAT"),
                  FOR = cnt("FOR"), row.names = NULL)
  old <- function(new.codes, old.code)
    data.frame(geo = old.code,
               t(colSums(w[w$geo %in% new.codes, c("TOTAL", "NAT", "FOR")])))
  w <- rbind(w,
             old("PT19", "PT16"),                  # Centro
             old(c("PT1A", "PT1B"), "PT17"),       # Lisboa
             old("PT1C", "PT18"),                  # Alentejo
             old("NL35", "NL31"),                  # Utrecht
             old("NL36", "NL33"))                  # Zuid-Holland
  w$for_share <- ifelse(!is.na(w$FOR), w$FOR, w$TOTAL - w$NAT) / w$TOTAL
  w
}

## Share for each ESS region: same code, else NUTS-2 parent, else NUTS-1
## parent. `level` says which one was used (NA: no Eurostat data).
ess_region_share <- function(regions, eu) {
  share <- setNames(eu$for_share, eu$geo)
  s0 <- share[regions]; s2 <- share[substr(regions, 1, 4)]
  s1 <- share[substr(regions, 1, 3)]
  data.frame(region = regions,
             for_share = unname(ifelse(!is.na(s0), s0, ifelse(!is.na(s2), s2, s1))),
             level = ifelse(!is.na(s0), "same", ifelse(!is.na(s2), "NUTS-2 parent",
                     ifelse(!is.na(s1), "NUTS-1 parent", NA))))
}

## Analysis file: native-born respondents aged 18+, attitude score (mean of
## imbgeco, imueclt, imwbcnt, at least two valid items), years of education
## top-coded at 25 and centred at 13, controls, region and its share of
## foreign citizens. Regions without Eurostat data (GB, IL, ME, UA) are
## dropped. Returns a list: d (respondents), regions (region table).
build_ess_attitudes <- function(ess_file = "data/external/ESS11e04_2-subset.csv",
                                eurostat_file = "data/raw/eurostat_foreigners.csv",
                                names_file = "data/codebooks/ess11_region_names.csv") {
  if (!file.exists(ess_file))
    stop("ESS file not found: download it as explained in data/external/README.md")
  ess <- read.csv(ess_file)
  eu  <- read_eurostat_foreigners(eurostat_file)
  regs <- unique(ess[, c("cntry", "region")])
  regs <- cbind(regs["cntry"], ess_region_share(regs$region, eu))
  if (file.exists(names_file)) {
    nm <- read.csv(names_file, encoding = "UTF-8")
    regs$region_name <- nm$region_name[match(regs$region, nm$region)]
  }
  items <- c("imbgeco", "imueclt", "imwbcnt")
  d <- ess[ess$brncntr == 1 & ess$agea >= 18 & ess$agea < 999, ]
  for (v in items) d[[v]][d[[v]] > 10] <- NA          # 77, 88, 99: missing
  n_ok  <- rowSums(!is.na(d[, items]))
  d$att <- ifelse(n_ok >= 2, rowMeans(d[, items], na.rm = TRUE), NA)
  d$eduyrs <- ifelse(d$eduyrs > 50, NA, pmin(d$eduyrs, 25))
  d$edu_c  <- d$eduyrs - 13
  d$female <- as.integer(d$gndr == 2)
  d$age10  <- (d$agea - 50) / 10
  d$urban  <- cut(d$domicil, breaks = c(0, 2, 3, 5),   # 7, 8, 9: missing
                  labels = c("city", "town", "rural"))
  d$reg    <- paste(d$cntry, d$region, sep = "_")
  d <- d[!is.na(d$att) & !is.na(d$eduyrs) & d$gndr %in% 1:2 & !is.na(d$urban), ]
  d <- merge(d, regs[, c("cntry", "region", "for_share")], by = c("cntry", "region"))
  d <- d[!is.na(d$for_share), ]
  d$for10 <- 10 * d$for_share                          # 10-point units
  d <- d[order(d$cntry, d$region, d$idno), ]
  rownames(d) <- NULL
  regs$reg <- paste(regs$cntry, regs$region, sep = "_")
  regs$n   <- as.vector(table(d$reg)[regs$reg]); regs$n[is.na(regs$n)] <- 0
  list(d = d, regions = regs[order(regs$cntry, regs$region), ])
}

## ---------------------------------------------------------------------------
## Contraceptive use dynamics, Indonesia DHS 1997 (Steele et al. 2004)
## ---------------------------------------------------------------------------

## Person-period file (six-month intervals). Returns a list: cc (all records),
## use (state 1, with counts none / disc / switch out of `atrisk` months),
## non (state 2, with the indicator `start`).
build_contracept <- function(file = "data/external/contracept.csv") {
  if (!file.exists(file))
    stop("contracept.csv not found: see data/external/README.md")
  cc <- read.csv(file)
  use <- subset(cc, state == 1)
  use$disc   <- as.integer(use$y == 2)
  use$switch <- as.integer(use$y == 3)
  use$none   <- use$atrisk - use$disc - use$switch   # months without event
  non <- subset(cc, state == 2)
  non$start <- as.integer(non$y == 2)
  list(cc = cc, use = use, non = non)
}

## ---------------------------------------------------------------------------
## VAERS: adverse events after COVID-19 vaccination (2021)
## ---------------------------------------------------------------------------

## Reads the course subset, drops the empty rows (time missing), recodes the
## manufacturer and the dates. Event: life-threatening adverse event (time =
## days from vaccination to onset); otherwise censored at the report (time =
## days from vaccination to the date of the report form).
build_vaers <- function(file = "data/external/VAERS_SUBSET.csv") {
  if (!file.exists(file))
    stop("VAERS_SUBSET.csv not found: see data/external/README.md")
  v <- read.csv(file)
  v <- v[!is.na(v$time), ]
  v$manu <- factor(v$VAX_MANU,
                   levels = c("JANSSEN", "MODERNA", "PFIZER\\BIONTECH", "UNKNOWN MANUFACTURER"),
                   labels = c("Janssen", "Moderna", "Pfizer-BioNTech", "Unknown"))
  for (x in c("VAX_DATE", "ONSET_DATE", "RECVDATE", "TODAYS_DATE"))
    v[[x]] <- as.Date(v[[x]], "%m/%d/%Y")
  v$sex   <- factor(v$SEX, levels = c("F", "M", "U"))
  v$age_c <- cut(v$AGE_YRS, c(0, 40, 65, Inf), right = FALSE,
                 labels = c("<40", "40-64", "65+"))
  rownames(v) <- NULL
  v
}
