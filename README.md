# Biomedical ANOVA in R: A Synthetic Cytokine Expression Study

Open [report.html](report.html) for the readable report or [report.qmd](report.qmd) for the source. Expand “Show R code” to inspect a report section.

## Project overview

This project is an independent statistical demonstration inspired by my prior experience contributing to statistical analysis in a biomedical laboratory. It uses two hypothetical cell-based experiments to illustrate one-way and two-way ANOVA for simulated cytokine expression, including treatment-group comparisons and treatment-by-concentration interactions. These examples demonstrate statistical methods relevant to my contributions during that experience.

> [!NOTE]
> All data and code in this repository were independently developed after the laboratory experience. No original laboratory data, code, study-specific details, or findings are reproduced. This project is a methodological demonstration and should not be interpreted as a reconstruction of the original study or evidence of real treatment efficacy.

## Research questions

1. **One-way:** at the fixed Medium concentration, do the three treatment groups differ in mean log2 cytokine expression? The response is `log2_expression`; the factor is `treatment`.
2. **Two-way:** do treatment differences change across Low, Medium, and High concentration? The response is `log2_expression`; the factors are `treatment` and categorical `concentration`, including their interaction.

## Data provenance

All observations were generated in R from an explicitly documented stochastic model with fixed random seeds. All treatment labels are fictional and have no mapping to real compounds.

The CSV files are generated directly by the simulation script. The data-generating parameters are illustrative assumptions rather than estimates calibrated to laboratory data.

## Simulation design

| Component | One-way example | Two-way example |
|---|---|---|
| Factors | Three hypothetical treatments | Three treatments × three concentration levels |
| Independent units | 12 per group; 36 total | 12 per combination; 108 total |
| Response | Simulated relative cytokine expression | Same definition |
| Analysis scale | log2 expression | log2 expression |
| Main question | Treatment-group differences | Treatment × concentration interaction |

The two datasets were generated separately using fixed seeds. Each row represents one hypothetical independent biological experimental unit, not a technical replicate. See [report.qmd](report.qmd) for the model specifications and [data/README.md](data/README.md) for the data dictionary.

## Workflow

Document assumptions → generate synthetic observations → save CSV files → fit models → estimate contrasts and uncertainty → inspect diagnostics → render the report.

The analysis emphasizes effect estimates, confidence intervals, explicitly defined multiple-comparison families, and interpretation. Results are reported regardless of statistical significance.

### Reproducing the analysis

The analysis requires R, Quarto, and the R packages knitr, rmarkdown, ggplot2, emmeans, mvtnorm, and sandwich.

From the project root, run Rscript run.R or source run.R in RStudio to regenerate the synthetic datasets, result tables, figures, and HTML report.

Package versions are documented in the rendered report.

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
│   ├── figures/              # Generated figures
│   └── tables/               # Generated tables
└── .gitignore
```

## Limitations

The data-generating mechanism is a simplified representation of cell-based experiments. It does not account for shared batches, technical measurement error, detection limits, or missingness. Statistical conclusions are conditional on the specified simulation assumptions.
