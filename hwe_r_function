hwe_test <- function(n_AA, n_AB, n_BB) {

  total <- n_AA + n_AB + n_BB

  if(total == 0)
    stop("Total sample size is zero.")

  p_A <- (2*n_AA + n_AB)/(2*total)
  p_B <- 1 - p_A

  expected <- c(
    AA = total * p_A^2,
    AB = total * 2*p_A*p_B,
    BB = total * p_B^2
  )

  observed <- c(
    AA = n_AA,
    AB = n_AB,
    BB = n_BB
  )

  if(any(expected < 5))
    warning("Some expected counts are < 5; exact HWE test may be preferable.")

  chisq <- sum((observed - expected)^2 / expected)

  pval <- pchisq(chisq, df = 1, lower.tail = FALSE)

  list(
    observed = observed,
    expected = expected,
    chi_squared = chisq,
    p_value = pval,
    allele_frequency_A = p_A,
    allele_frequency_B = p_B
  )
}
