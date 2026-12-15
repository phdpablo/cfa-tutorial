# Input data metadata

## Overview

This directory contains the input variable dictionary as a semicolon-delimited CSV.

## Contents

### Variable dictionary

`codebook.csv` documents the 108 columns in [data.csv](../data.csv), with one row per variable.

| Field | Contents |
| --- | --- |
| `position_in_data` | Column position in the raw file |
| `code_name` | Original variable name |
| `variable_label` | Variable description |
| `measure_level` | Recorded measurement level |
| `value_labels` | Response codes and labels, where provided |

The codebook describes the input data. The QMDs and derived-data directories document processing variables, exclusions, and validation groups. See the [InputData README](../README.md) for data provenance.

## Usage

Keep the dictionary consistent with the names and order of the raw columns. Record derived variables and decisions at the corresponding processing stages.
