# Analysis datasets

## Overview

This directory contains the final recoded dataset and its calibration and validation partition, used in the empirical sections of the article.

## Contents

| File | Source | Contents |
| --- | --- | --- |
| `whoqol_analysis.csv` | [Section 5](../../Article/05_preprocessing.qmd) | 1,243 participants, `ID`, and `Q1`–`Q26`. Q3, Q4, and Q26 are reverse-scored by subtracting each response from 6 |
| `whoqol_cv.csv` | [Section 6](../../Article/06_estimation.qmd) | Same dataset with `missing_flag` and `sample_group` for calibration and validation |

The final dataset retains participants who passed all five screening criteria. The global items Q1 and Q2 remain in the file, and the four-domain models use indicators from Q3–Q26.

The partition is stratified by `missing_flag`. A value of `0` indicates complete responses on the 24 indicators, and `1` indicates at least one missing response.

| `sample_group` | Subsample | Complete | Incomplete | Total |
| --- | --- | ---: | ---: | ---: |
| 0 | Calibration | 591 | 30 | 621 |
| 1 | Validation | 592 | 30 | 622 |

## Usage

The CSVs use semicolon delimiters and `write_csv2()` decimal conventions. Read `ID` as text when its original representation matters.

Section 6 reuses the saved partition and checks it against the current dataset. Use that partition for reproduction and avoid choosing a split based on favorable results. Sections 6–7 use calibration. Section 8 uses validation and includes both subsamples for multigroup invariance tests.

When replacing the input data, review the protocol and partition before rerunning dependent analyses. Section 6 explains the split in an executable callout. The [exclusion log](../../Output/DataAppendixOutput/README.md) documents the preceding screening stage.
