# Exclusion log

## Overview

[Section 5](../../../Article/05_preprocessing.qmd) writes `exclusion_log.csv` after applying the combined screening decision. The current file contains 80 eligible respondents who failed at least one of the five C/IER criteria.

## Contents

The file retains IDs, responses, indicators, the `fail_*` flags, `hurdles_failed`, `exclude`, and `evidence`.

## Usage

A participant can fail several criteria, so the counts by criterion can sum to more than the number of rows in the log.

The log covers eligible respondents. [tbl-analysis-sample-summary.csv](../../Results/Tables/tbl-analysis-sample-summary.csv) documents the full workflow, including the 223 records removed before C/IER screening. Regenerate this semicolon-delimited CSV from its QMD to change its contents.
