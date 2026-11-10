## summarize all cn estimates to single tsv file of 3 cols: ID FLANK TE

read_delim("/path/to/summary.tsv", delim = "\t", col_names = TRUE) -> dat_filtered

bands <- list(
  c(1, 1.5),
  c(1.1, 1.6),
  c(1.2, 1.7),
  c(1.3, 1.8),
  c(1.4, 1.9),
  c(1.5, 2),
  c(1.2, 1.6),
  c(1.3, 1.7),
  c(1.4, 1.8),
  c(1.5, 1.9),
  c(1.2, 1.5),
  c(1.3, 1.6),
  c(1.4, 1.7),
  c(1.5, 1.8),
  c(1.3, 1.5),
  c(1.4, 1.6),
  c(1.5, 1.7)
)

results <- lapply(bands, function(band){

  lower <- band[1]
  upper <- band[2]

  geno <- case_when(
    dat_filtered$TE < 0.1 ~ "AA",
    dat_filtered$TE >= lower &
      dat_filtered$TE <= upper ~ NA_character_,
    dat_filtered$TE < lower ~ "AB",
    TRUE ~ "BB"
  )

  keep <- !is.na(geno)

  n_AA <- sum(geno[keep] == "AA")
  n_AB <- sum(geno[keep] == "AB")
  n_BB <- sum(geno[keep] == "BB")

  hwe <- hwe_test(n_AA, n_AB, n_BB)

  data.frame(
    lower = lower,
    upper = upper,
    excluded = sum(!keep),
    p_value = hwe$p_value,
    chisq = hwe$chi_squared
  )
})

results <- dplyr::bind_rows(results)
results
