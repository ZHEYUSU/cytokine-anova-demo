# Synthetic data: description and provenance

Both CSV files contain **entirely synthetic observations** generated in R. No laboratory records, real specimens, unpublished measurements, or digitized figure values are used. Treatment labels are fictional and do not identify real compounds.

## What the two datasets represent

| Dataset | Hypothetical design | Rows | Research question |
|---|---|---:|---|
| `oneway_synthetic.csv` | Three treatments at Medium concentration; 12 independent units per treatment | 36 | Do treatment groups differ in mean log2 cytokine expression at a fixed concentration? |
| `factorial_synthetic.csv` | Three treatments × Low/Medium/High concentration; 12 independent units per combination | 108 | Does the treatment difference in mean log2 expression change with concentration? |

Each row is the summarized endpoint of **one hypothetical independent biological experimental unit**, not an individual technical measurement. All units share the same hypothetical inflammatory context. The control is a reference preparation that can be evaluated at each concentration, not a single untreated sample copied into multiple groups.

The datasets are generated separately. The one-way data use the Medium-concentration generating means but are not a subset of the factorial data. They are separate teaching examples, not independent biological validation of a real effect.

## Variable dictionary

Both CSVs have the same seven columns. Neither contains missing observations.

| Column | Type and values | Meaning and units | Role in analysis |
|---|---|---|---|
| `experiment_id` | Text: `oneway` or `factorial` | Identifies the teaching experiment; no measurement unit | Identifier, not a predictor |
| `unit_id` | Unique text, e.g. `oneway_001` | Identifies one independent synthetic unit; no measurement unit | Record identifier, not a predictor or repeated-measure index |
| `treatment` | Categorical: `Hypothetical_Control`, `Hypothetical_Treatment_A`, `Hypothetical_Treatment_B` | Assigned hypothetical preparation; no numeric scale | Grouping factor in both models; control is the reference level |
| `concentration` | Categorical: `Low`, `Medium`, `High`; only `Medium` in the one-way CSV | Discrete hypothetical concentration level | Fixed condition in one-way; second factor in two-way |
| `concentration_relative_units` | Numeric: Low = 1, Medium = 2, High = 4 | Fictional relative concentration units; not nM or a dosing recommendation | Documents the concentration labels; not included alongside `concentration` as another predictor |
| `expression_relative` | Positive continuous number | Dimensionless simulated cytokine expression relative to a fixed theoretical calibration level | Original-scale response for descriptions and interpretation |
| `log2_expression` | Continuous number; may be negative, zero, or positive | Base-2 logarithm of `expression_relative` | Response used in both ANOVA models |

The report shortens treatment labels to **Control**, **Treatment A**, and **Treatment B** for display; all remain hypothetical.

## How to interpret the expression scale

- `expression_relative = 1` means the theoretical reference level; 0.5 means half of that reference, and 2 means twice that reference.
- `log2_expression = -1`, 0, and 1 correspond to original-scale values 0.5, 1, and 2 respectively. Negative log2 values do not imply negative expression.
- The reference is fixed by definition, not calculated from the sampled control mean. Control observations vary and are not forced to equal 1.
- The two expression columns encode the **same outcome**. Do not put both into the model as separate variables or treat them as independent endpoints.
- A difference between mean log2 values becomes a geometric-mean ratio after exponentiation. This is not an arithmetic-mean difference.

The response is a simplified simulated endpoint, not measured Ct data, protein concentration, or a validated biomarker measurement.

## Generation notes

On the log2 scale, observations are drawn independently from normal distributions with the treatment-by-concentration means below and common residual SD 0.4. Original-scale values are obtained as 2 raised to the generated log2 value.

| Hypothetical treatment | Low | Medium | High |
|---|---:|---:|---:|
| Control | 0.00 | 0.00 | 0.00 |
| Treatment A | -0.10 | -0.25 | -0.40 |
| Treatment B | -0.05 | -0.55 | -1.05 |

These are **generating means on the log2 scale**, not sample means or empirical estimates. They and the sample sizes are educational assumptions, not parameters obtained from a real study.

- Seeds: 202601 for one-way; 202602 for factorial.
- R random-number settings: Mersenne-Twister, Inversion, Rejection.
- No values are selected, removed, or manually adjusted to achieve significance or a desired sample ordering.
- Technical replicates, shared batches, detection limits, and missingness are not modeled.
- CSV labels are stored as text. Analysis code explicitly sets categorical factor levels rather than relying on alphabetical ordering.

## Reproduction and analysis location

The generation code is in [`../R/simulate_data.R`](../R/simulate_data.R). Run `run.R` from the project root to rebuild the CSVs and the current report. Existing generated copies are replaced, using the same fixed seeds and assumptions.

The [project README](../README.md) states the research questions. The [report source](../report.qmd) explains hypotheses and variables before fitting models. Both one-way and two-way analyses are implemented in the report. This file is the data dictionary, not a record of statistical conclusions.
