# Exported tables

## Overview

This directory contains the table and residual CSVs exported by Sections 4–8 of the article.

## Contents

| File | Contents | Section |
| --- | --- | --- |
| `tbl-analytical-power.csv` | Analytical sample-size planning results | 4 |
| `tbl-power-cutoff-realistic.csv` | Power and cutoffs for N = 150 | 4 |
| `tbl-power-cutoff-fixed.csv` | Power and cutoffs for N = 200 | 4 |
| `tbl-power-traditional.csv` | Power at conventional cutoffs for N = 200 | 4 |
| `tbl-hurdle-summary.csv` | Flag counts for the five C/IER criteria | 5 |
| `tbl-indicator-cutoffs.csv` | Cutoffs for statistical screening indicators | 5 |
| `tbl-analysis-sample-summary.csv` | Sample sizes from raw records to final analysis | 5 |
| `tbl-item-description.csv` | Item descriptive statistics | 5 |
| `tbl-estimation-parameters.csv` | Parameter estimates for the original models | 6 |
| `tbl-estimation-checks.csv` | Estimation checks | 6 |
| `tbl-model-fit-global.csv` | Global fit of the original models | 7 |
| `tbl-domain-reliability.csv` | Score reliability for the original models | 7 |
| `tbl-empirical-power-cutoffs.csv` | Cutoffs and power from the empirical simulations | 7 |
| `tbl-modification-indices-top20.csv` | The 20 largest MIs with unstandardized and standardized EPCs | 7 |
| `residual-correlations-h0.csv` | Observed minus model-implied correlations under H0 | 7 |
| `tbl-adjusted-parameters.csv` | Modified model parameters in validation | 8 |
| `tbl-adjusted-model-fit-global.csv` | Global fit of the modified model | 8 |
| `tbl-adjusted-domain-reliability.csv` | Reliability of the retained scores | 8 |
| `tbl-adjusted-dfi-cutoffs.csv` | DDDFI cutoffs for Close, Fair, and Mediocre fit | 8 |
| `tbl-adjusted-modification-indices-top20.csv` | MIs and EPCs for the modified model | 8 |
| `residual-correlations-adjusted.csv` | Correlation residuals for the modified model | 8 |
| `tbl-invariance-tests.csv` | Invariance model tests and robust difference tests | 8 |
| `tbl-invariance-fit-changes.csv` | Fit indices and changes across invariance levels | 8 |
| `tbl-invariance-permutation.csv` | Observed differences and metric invariance permutation p-values | 8 |

## Usage

The CSVs use semicolon delimiters. The QMDs use `write_csv2()` for numeric tables and `write_excel_csv2()` for some presentation tables. These presentation files can contain numbers formatted as text with decimal points. Check the columns before importing for calculation.

Sections 6–7 use calibration. Section 8 fits the modified model in validation and uses both subsamples for multigroup tests. Use the [article sources](../../../Article/README.md) to interpret the CSVs.

The inventory lists the current exports. `tbl-power-assumptions` (Section 4) and `tbl-whoqol-modification-evidence` (Section 8) appear in the article without separate CSV exports here. Power assumptions are defined in code. The literature synthesis is read from `Data/InputData/whoqol_modification_evidence.csv`. Simulated-power CSVs retain unrounded values. The Section 4 exports use the `Measure` column to label rows.
