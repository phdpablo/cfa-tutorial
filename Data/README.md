# Data

## Overview

This directory documents the workflow from raw inputs to the CFA analysis datasets. The CSVs use semicolon delimiters. In R, read them with `readr::read_csv2()`.

## Contents

| Directory | Purpose | Documentation |
| --- | --- | --- |
| `InputData/` | Preserved input data and metadata | [Contents and provenance](InputData/README.md) |
| `IntermediateData/` | Screening stages and saved simulation and permutation results | [Inventory and recalculation](IntermediateData/README.md) |
| `AnalysisData/` | Recoded dataset and calibration and validation partition | [Analysis datasets](AnalysisData/README.md) |

[Section 5](../Article/05_preprocessing.qmd) reads `InputData/data.csv`, records eligibility and screening in `IntermediateData/`, and writes `AnalysisData/whoqol_analysis.csv`. [Section 6](../Article/06_estimation.qmd) retrieves or creates the partition in `AnalysisData/whoqol_cv.csv`. Later sections explicitly select the calibration and validation subsamples.

Presentation outputs go to [Output/](../Output/README.md). The RDS files stay here as analytical inputs that avoid repeating costly computations. Reproduction also relies on the datasets and QMD sources.

## Usage

Preserve the input data. If data, items, or models change, review the corresponding intermediate products, partition, and saved results. The cache does not detect those changes automatically. See the [recalculation procedure](../README.md#saved-results-rendering-and-recalculation).
