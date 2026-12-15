# Exported results

## Overview

This directory holds tables and the exclusion log written by the QMDs, plus figures exported by the QMDs or the post-render hook. Quarto writes the rendered article and its web and PDF resources to `docs/`.

## Contents

| Directory | Contents |
| --- | --- |
| [Results/](Results/README.md) | Article tables and figures under `Tables/` and `Figures/` |
| [DataAppendixOutput/](DataAppendixOutput/README.md) | C/IER exclusion log in `Tables/exclusion_log.csv` |

## Usage

These files are derived outputs. To change a result, update the procedure and regenerate the output from its source QMD. The 15 numbered figures are exported as 16 files. Two tables have no separate CSV here. The power analysis assumptions are defined in code, and the literature synthesis uses `Data/InputData/whoqol_modification_evidence.csv` as its source.

Cached simulation and permutation results are in [Data/IntermediateData/](../Data/IntermediateData/README.md). The QMDs can reuse those RDS files when rendering the article and refreshing presentation CSVs and figures.
