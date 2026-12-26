#' @title Calculate Standard Error of Intraclass Correlation
#' @seealso [anova.lsasimcluster()]
#' @param rho intraclass correlation
#' @param n_j number of elements in class j
#' @param N number of classes j
#' @references
#' Donner, A. (1986). A review of inference procedures for the intraclass
#'   correlation coefficient in the one-way random effects model. International
#'   Statistical Review, 54(1), 67-82.
#'
#' Snijders, T. A. B., & Bosker, R. J. (1999). Multilevel
#'   Analysis. Sage Publications.
calc_se_rho <- function(rho, n_j, N) {
  if (stats::var(n_j) == 0) {
    n <- unname(n_j[1])
    se_rho <- (1 - rho) * (1 + (n - 1) * rho) *
      sqrt(2 / (n * (n - 1) * (N - 1)))
  } else {
    M <- sum(n_j)
    n0 <- calc_n_tilde(M, N, n_j)
    term_a <- (1 + rho * (n0 - 1))^2 / (M - N)
    term_b <- (1 - rho) * (1 + rho * (2 * n0 - 1)) / (N - 1)
    sum_n2 <- sum(n_j^2)
    sum_n3 <- sum(n_j^3)
    term_c <- rho^2 * (sum_n2 - 2 * sum_n3 / M + sum_n2^2 / M^2) /
      (N - 1)^2
    se_rho <- sqrt((2 * (1 - rho)^2 / n0^2) * (term_a + term_b + term_c))
  }
  se_rho
}
