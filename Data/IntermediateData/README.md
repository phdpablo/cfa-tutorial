# Intermediate data and saved results

## Overview

This directory contains the screening CSVs and eight RDS files for the most computationally intensive steps. The files are versioned with the project. The article can be reproduced using these saved simulation results.

## Contents

### Screening stages

| File | Contents | Source |
| --- | --- | --- |
| `whoqol_eligible.csv` | Records remaining after initial checks for identifiers and missing responses | Section 5, `data-preparation` |
| `whoqol_procedural.csv` | Items, completion time, attention checks, and procedural flags | Section 5 |
| `whoqol_indicators.csv` | Longstring, IRV, Mahalanobis distance, and their flags by ID | Section 5 |
| `whoqol_preprocessed.csv` | Combined indicators, failed criteria, the `exclude` decision, and `evidence` | Section 5 |

These files precede reverse scoring in the final dataset. [Section 5](../../Article/05_preprocessing.qmd) documents the criteria and their order. The final dataset is in `Data/AnalysisData/`.

### RDS inventory

| File | Object used in the QMD | Source and requested configuration |
| --- | --- | --- |
| `popmodel_101to400.rds` | `popmodel_varying` | Section 4 reference model, N from 101 to 400, ten replications per N |
| `h1model_101to400.rds` | `h1model_varying` | Section 4 alternative with cross-loadings, same N sequence |
| `popmodel_200.rds` | `popmodel_fixed` | Section 4 reference model, N = 200, 1,000 replications |
| `h1model_200.rds` | `h1model_fixed` | Section 4 alternative, N = 200, 1,000 replications |
| `sim_h0_empirical.rds` | `sim_h0_empirical` | Section 7 empirical H0 condition in calibration, 1,000 replications |
| `sim_h1_empirical.rds` | `sim_h1_empirical` | Section 7 empirical H1 condition in calibration, 1,000 replications |
| `dfi_adjusted.rds` | `dfi_adjusted` | Section 8 DDDFI calibration of the modified model in validation, 1,000 replications |
| `perm_metric.rds` | `perm_metric` | Section 8 stratified metric versus configural permutation test, 1,000 permutations |

The settings describe the current calls. During a reproduction audit, check that the saved contents match the settings that generated them. `dfi_adjusted.rds` retains indices and cutoffs while omitting the large `simulated_data` component.

## Usage

`cache_or_run()` looks first for an object by its cache name in the session and then for the RDS file. It computes and saves the result only when neither is available. In Section 4, for example, the cache name `popmodel_200` differs from the presentation object `popmodel_fixed`. Restart R before recalculation to avoid unintended reuse of session objects.

Sourcing `cache_loader.R` defines the loader. Calling `cache_load_existing()` explicitly reads all available RDS files and derives object names from their filenames. The loader assumes that the data, models, and parameters match.

To rerun one stage, back up the old RDS files outside this directory, remove only the affected results, and run the relevant section in a clean session. Changes to data or models can also require regenerating downstream results. Removing the entire directory can trigger several simulations and the 28-process permutation test. See the [main README](../../README.md#saved-results-rendering-and-recalculation).
