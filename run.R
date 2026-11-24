# Use Source or Rscript run.R from the project root.
# Current workflow: generate data, then render both ANOVA analyses.

if (!file.exists("R/simulate_data.R")) {
  stop("Set the working directory to cytokine-anova-demo, then run this script.")
}

# ---- Check report dependencies ----
packages <- c("knitr", "rmarkdown", "ggplot2", "emmeans", "mvtnorm", "sandwich")
missing <- packages[!vapply(packages, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing)) stop("Install these R packages first: ", paste(missing, collapse = ", "))

quarto <- Sys.which("quarto")
if (!nzchar(quarto)) quarto <- Sys.getenv("RSTUDIO_QUARTO")
if (dir.exists(quarto)) quarto <- file.path(quarto, "bin", "quarto")
if (!nzchar(quarto) || !file.exists(quarto)) {
  # RStudio on macOS bundles Quarto even when it is absent from PATH.
  quarto <- "/Applications/RStudio.app/Contents/Resources/app/quarto/bin/quarto"
}
if (!file.exists(quarto)) stop("Install Quarto and make its command available on PATH.")

# ---- Generate data and execute the report ----
source("R/simulate_data.R")
generate_synthetic_data("data")
status <- system2(quarto, c("render", "report.qmd", "--to", "html", "--no-cache"))
if (status != 0) stop("Report rendering failed; inspect the error above.")
message("Completed: open report.html for both ANOVA analyses.")
