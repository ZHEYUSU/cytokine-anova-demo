# Biomedical ANOVA in R: A Synthetic Cytokine Expression Study

**Status: both ANOVA analyses completed.** Both synthetic datasets are available. The report includes descriptive summaries, one-way and two-way ANOVA, prespecified comparisons, interaction interpretation, residual diagnostics, and HC3 sensitivity checks.

Open [report.html](report.html) for the readable report or [report.qmd](report.qmd) for the source. Expand “Show R code” to inspect a report section.

## Project overview

This project is an independent statistical demonstration inspired by my prior experience contributing to statistical analysis in a biomedical laboratory. To respect confidentiality and privacy, it uses entirely synthetic data and does not disclose laboratory data or study-specific details. Two hypothetical cell-based experiments are designed to illustrate one-way and two-way ANOVA for simulated cytokine expression, including treatment-group comparisons and treatment-by-concentration interactions. These examples demonstrate methods relevant to my contributions during that experience. The simulation code was developed independently afterward, and the analysis workflow was also developed independently. Neither reconstructs the original study's data or findings.

## Research questions

1. **One-way:** at the fixed Medium concentration, do the three treatment groups differ in mean log2 cytokine expression? The response is `log2_expression`; the grouping factor is `treatment`.
2. **Two-way:** do treatment differences change across Low, Medium, and High concentration? The response is `log2_expression`; the factors are `treatment` and categorical `concentration`, including their interaction.

Identifiers are not predictors. `expression_relative` is the original-scale version of the same response, not an additional independent variable. See [data/README.md](data/README.md) for definitions and [report.qmd](report.qmd) for the questions, hypotheses, and model specifications before the analysis code.

## Experience and project boundaries

- **Spring 2024 — prior experience:** I contributed to a part of the statistical analysis and interpretation of a biomedical research project, including one-way and two-way ANOVA, selected treatment-group comparisons, and interpretation of quantitative findings.
- **2026 — independent portfolio project:** This repository demonstrates related methods through new simulation code, a reproducible R workflow, diagnostics, and original visualizations.

New work in this repository should not be attributed to the earlier laboratory experience. This project does not establish treatment efficacy or validate a biomedical discovery.

## Data provenance

All observations were generated in R from an explicitly documented stochastic model with fixed random seeds. No laboratory records, unpublished measurements, laboratory code, digitized figure values, or numerical findings from a specific study were used to construct the datasets. All treatment labels refer to fictional entities with no mapping to real compounds.

The CSV files are outputs of the simulation script, not downloaded or manually entered experimental records. Their generation parameters are educational assumptions, not estimates calibrated to laboratory data.

## Simulation design

| Component | One-way example | Two-way example |
|---|---|---|
| Factors | Three hypothetical treatments | Three treatments × three concentration levels |
| Independent units | 12 per group; 36 total | 12 per combination; 108 total |
| Response | Simulated relative cytokine expression | Same definition |
| Analysis scale | log2 expression | log2 expression |
| Main question | Treatment-group differences | Treatment × concentration interaction |

The two datasets were generated separately using fixed seeds. Each row represents one hypothetical independent biological experimental unit, not a technical replicate. See `report.qmd` for the model specifications and `data/README.md` for the data dictionary.

## Workflow

Document assumptions → generate synthetic observations → save CSV files → fit models → estimate contrasts and uncertainty → inspect diagnostics → render the report.

The analysis emphasizes effect estimates, confidence intervals, explicitly defined multiple-comparison families, and interpretation. Results are reported regardless of statistical significance.

## Files

```text
cytokine-anova-demo/
├── README.md
├── report.qmd                 # Analysis code, figures, and interpretation
├── report.html                # Readable, self-contained analysis report
├── run.R                      # Generates data and renders the report
├── R/
│   └── simulate_data.R        # Base R simulation and basic checks
├── data/
│   ├── README.md              # Provenance and data dictionary
│   ├── oneway_synthetic.csv   # 36 synthetic observations
│   └── factorial_synthetic.csv # 108 synthetic observations
├── outputs/
│   ├── figures/              # Generated figures will go here
│   └── tables/               # Generated tables will go here
└── .gitignore
```

The following files are intentionally deferred until they can be generated correctly:

- `renv.lock`, `renv/activate.R`, and `.Rprofile`: created when the R dependency environment is initialized.
- `LICENSE`: a reuse license to be chosen before public release.

## Run the current workflow

Data generation uses base R. Report execution additionally uses `knitr`, `rmarkdown`, `ggplot2`, `emmeans`, `mvtnorm`, `sandwich`, and Quarto. These were already available on the development machine; package versions are recorded at the end of the rendered report. The workflow was checked with R 4.6.0 and Quarto 1.9.38. A dependency lockfile will be added before public release.

1. Install the listed packages and Quarto if they are not available. RStudio for macOS includes a Quarto executable that `run.R` can locate.
2. Set the working directory to this project folder.
3. Open `run.R` and select **Source** in RStudio, or run `Rscript run.R` from a terminal at the project root.
4. Open `report.html`. Both CSVs, all result tables, and the six figures are rebuilt during the run.

To regenerate only the data, source `R/simulate_data.R` and call `generate_synthetic_data("data")` from the project root. This does not refresh the report.

`report.qmd` is the single analysis source: prose explains the questions and conclusions; R code blocks read data, fit models, and produce results. Quarto executes these blocks and assembles the HTML. Numerical values in the interpretation are inserted from model output; scientific interpretation is written explicitly. Both ANOVA sections execute during rendering.

Do not manually edit generated CSVs or output tables. The data-generation seeds and parameters are unchanged. Fixed integration and plot seeds also make repeated report results reproducible within the recorded environment; the HTML file itself is not required to be byte-identical.

## Limitations

The data-generating mechanism is a simplified teaching scenario. It does not capture all sources of variation in real cell-based experiments, including shared batches, technical measurement error, detection limits, or missingness. Statistical conclusions apply only to the specified synthetic scenario. A simulated expression difference is not evidence of a real treatment effect.
