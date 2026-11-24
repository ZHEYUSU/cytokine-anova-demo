# Entirely synthetic data: no laboratory measurements or study results are used.
# Run through run.R from the project root. Only base R is required.

generate_synthetic_data <- function(output_dir = "data") {
  # ---- Design assumptions (not empirical estimates) ----
  treatments <- c("Hypothetical_Control", "Hypothetical_Treatment_A",
                  "Hypothetical_Treatment_B")
  concentration_levels <- c("Low", "Medium", "High")
  concentration_units <- c(Low = 1, Medium = 2, High = 4)
  n_per_cell <- 12L
  residual_sd <- 0.4

  # Rows are treatments; columns are concentrations. Values are log2 means.
  cell_means <- matrix(
    c(0.00,  0.00,  0.00,
     -0.10, -0.25, -0.40,
     -0.05, -0.55, -1.05),
    nrow = 3, byrow = TRUE,
    dimnames = list(treatments, concentration_levels)
  )

  # ---- Generate one independent observation per hypothetical biological unit ----
  simulate <- function(experiment, concentrations, seed) {
    design <- expand.grid(
      treatment = treatments, concentration = concentrations,
      replicate = seq_len(n_per_cell),
      KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE
    )
    means <- cell_means[cbind(match(design$treatment, treatments),
                             match(design$concentration, concentration_levels))]

    # Fixed seeds and RNG settings make regeneration reproducible.
    # Never search for seeds that produce a desired p-value.
    set.seed(seed, kind = "Mersenne-Twister", normal.kind = "Inversion",
             sample.kind = "Rejection")
    z <- rnorm(nrow(design), mean = means, sd = residual_sd)
    data <- data.frame(
      experiment_id = experiment,
      unit_id = sprintf("%s_%03d", experiment, seq_len(nrow(design))),
      treatment = design$treatment,
      concentration = design$concentration,
      concentration_relative_units = unname(concentration_units[design$concentration]),
      expression_relative = 2^z,
      log2_expression = z
    )

    # Check structure and valid values, not significance or sample ordering.
    stopifnot(
      nrow(data) == length(treatments) * length(concentrations) * n_per_cell,
      !anyDuplicated(data$unit_id), !anyNA(data),
      all(table(data$treatment, data$concentration) == n_per_cell),
      all(is.finite(data$expression_relative)), all(data$expression_relative > 0),
      all(is.finite(data$log2_expression))
    )
    data
  }

  # ---- Generate separately, then save without rounding observations ----
  datasets <- list(
    oneway = simulate("oneway", "Medium", seed = 202601),
    factorial = simulate("factorial", concentration_levels, seed = 202602)
  )
  dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)
  for (name in names(datasets)) {
    path <- file.path(output_dir, paste0(name, "_synthetic.csv"))
    write.csv(datasets[[name]], path, row.names = FALSE)
    message("Saved ", path, " (", nrow(datasets[[name]]), " synthetic observations).")
  }
  invisible(datasets)
}
