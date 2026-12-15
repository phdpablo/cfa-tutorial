# Input data

## Overview

`data.csv` is the raw data file for the application. It contains 1,546 records and 108 columns, including participant identifiers, timestamps, sociodemographic variables, other questionnaire instruments, three attention checks (`CQ1`–`CQ3`), and the WHOQOL-Bref items `Q1`–`Q26`.

The data source is Rogers, P., Barbosa, F., Peixoto, F., & Silva, D. R. (2024), *Data for “Asset diversification, financial well-being, quality of life, and mental health: a study in Brazil” published by Revista de Contabilidade & Finanças*, Mendeley Data, V2. The raw record count applies to this project. Other studies may report counts from preprocessed datasets. [DOI](https://doi.org/10.17632/xvzsd8gk63.2)

## Contents

| File | Purpose |
| --- | --- |
| `data.csv` | Section 5 input before eligibility checks, screening, and reverse scoring |
| `Metadata/codebook.csv` | Definitions of the 108 variables in raw file order |
| [whoqol_modification_evidence.csv](whoqol_modification_evidence.csv) | Literature synthesis used to justify model modifications |

### Evidence for model modifications

[whoqol_modification_evidence.csv](whoqol_modification_evidence.csv) is an author-reviewed literature synthesis used in [Article/08_model_comparison.qmd](../../Article/08_model_comparison.qmd). It contains one row per item or relationship and three columns for priority in the literature, item or relationship, and summary of evidence. High, Moderate, and Isolated are qualitative categories. Row order within a category has no ranking significance.

## Usage

The CSV uses a semicolon delimiter. [Section 5](../../Article/05_preprocessing.qmd) uses `read_csv2()`, computes completion time from `CREATED` and `MODIFIED`, determines eligibility, and applies five C/IER criteria. The analysis writes transformed data outside this directory. To correct an analytical output, update the relevant processing step and regenerate it.

See [Metadata/](Metadata/README.md) for the codebook schema.

The literature synthesis is compiled from published sources independently of the sample modification indices. The article lists the sources and interpretation notes alongside the table. Review the synthesis before editing the table for another use.
