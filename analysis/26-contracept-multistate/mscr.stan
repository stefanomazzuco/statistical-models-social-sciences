// mscr.stan
// Multilevel multistate competing risks model (Steele, Goldstein and Browne
// 2004) for contraceptive use dynamics, in discrete time.
//
// State 1 (use): multinomial logit with two competing events,
//   discontinuation and switch to another method (reference: no event).
// State 2 (non-use): binary logit for the start of use.
// Each woman has three correlated frailties, one per transition, shared by
// all her episodes:  u_k = diag(tau) * L_Omega * z_k,  z_k ~ N_3(0, I)
// (non-centred parameterisation).
//
// Exposure: the monthly hazards are constant within each six-month interval.
// An interval with e months at risk ending with event r contributes
// h0^(e-1) * h_r, an interval without events h0^e.
//
// The first column of Xu and Xn must be the intercept. The other columns are
// centred inside the program; the coefficients on the original scale are
// returned in b_disc, b_switch, b_start (generated quantities).

data {
  int<lower=1> K;                      // women
  int<lower=0> Nu;                     // intervals of use episodes
  int<lower=0> Nn;                     // intervals of non-use episodes
  int<lower=1> pu;                     // columns of Xu (intercept included)
  int<lower=1> pn;                     // columns of Xn (intercept included)
  matrix[Nu, pu] Xu;
  matrix[Nn, pn] Xn;
  array[Nu] int<lower=0, upper=2> yu;  // 0 none, 1 discontinuation, 2 switch
  array[Nn] int<lower=0, upper=1> yn;  // 0 none, 1 start of use
  array[Nu] int<lower=1> eu;           // months at risk
  array[Nn] int<lower=1> en;
  array[Nu] int<lower=1, upper=K> wu;  // woman of each interval
  array[Nn] int<lower=1, upper=K> wn;
}

transformed data {
  // centred covariates (without the intercept column)
  int qu = pu - 1;
  int qn = pn - 1;
  matrix[Nu, qu] Xuc;
  matrix[Nn, qn] Xnc;
  row_vector[qu] mu_u;
  row_vector[qn] mu_n;
  for (j in 1:qu) {
    mu_u[j] = mean(Xu[, j + 1]);
    Xuc[, j] = Xu[, j + 1] - mu_u[j];
  }
  for (j in 1:qn) {
    mu_n[j] = mean(Xn[, j + 1]);
    Xnc[, j] = Xn[, j + 1] - mu_n[j];
  }
  // event indicators
  vector[Nu] yd;
  vector[Nu] ys;
  vector[Nu] eu_v = to_vector(eu);
  for (i in 1:Nu) {
    yd[i] = yu[i] == 1;
    ys[i] = yu[i] == 2;
  }
}

parameters {
  real a_disc;                         // intercepts (centred covariates)
  real a_switch;
  real a_start;
  vector[qu] g_disc;                   // slopes
  vector[qu] g_switch;
  vector[qn] g_start;
  vector<lower=0>[3] tau;              // SDs of the frailties
  cholesky_factor_corr[3] L_Omega;     // Cholesky factor of their correlations
  matrix[3, K] z;                      // standardised frailties
}

transformed parameters {
  // u[1, k]: discontinuation, u[2, k]: switch, u[3, k]: start of use
  matrix[3, K] u = diag_pre_multiply(tau, L_Omega) * z;
}

model {
  vector[Nu] eta_d = a_disc + Xuc * g_disc + u[1, wu]';
  vector[Nu] eta_s = a_switch + Xuc * g_switch + u[2, wu]';
  vector[Nn] eta_n = a_start + Xnc * g_start + u[3, wn]';

  // priors
  a_disc ~ normal(-4, 5);
  a_switch ~ normal(-4, 5);
  a_start ~ normal(-4, 5);
  g_disc ~ normal(0, 5);
  g_switch ~ normal(0, 5);
  g_start ~ normal(0, 5);
  tau ~ normal(0, 2);                  // half-normal (tau > 0)
  L_Omega ~ lkj_corr_cholesky(2);
  to_vector(z) ~ std_normal();

  // use episodes: log(h0^(e - y) * h_r^y), y = 0/1 event indicator
  // log(1 + exp(eta_d) + exp(eta_s)) = -log h0 (safe: eta is far below 700)
  target += dot_product(yd, eta_d) + dot_product(ys, eta_s)
            - dot_product(eu_v, log1p(exp(eta_d) + exp(eta_s)));
  // non-use episodes: binomial with e trials
  yn ~ binomial_logit(en, eta_n);
}

generated quantities {
  // coefficients on the original scale: intercept first, as in Xu and Xn
  vector[pu] b_disc = append_row(a_disc - mu_u * g_disc, g_disc);
  vector[pu] b_switch = append_row(a_switch - mu_u * g_switch, g_switch);
  vector[pn] b_start = append_row(a_start - mu_n * g_start, g_start);
  corr_matrix[3] Omega = multiply_lower_tri_self_transpose(L_Omega);
  vector[3] sigma2 = square(tau);
}
