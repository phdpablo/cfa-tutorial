# Models, helpers, and saved results

## Overview

This directory contains shared models, parameters, and functions, together with the pre-render and post-render hooks.

## Contents

| File | Purpose |
| --- | --- |
| `models.R` | Defines the population models and the original and modified specifications fitted in the QMDs |
| `helpers.R` | Loads packages and defines shared parameters and functions for extracting, presenting, and plotting results |
| `cache_utils.R` | Defines `cache_or_run()` to reuse a session object or RDS file or compute and save a result |
| `cache_loader.R` | Defines `cache_load_existing()`, which reads the RDS files when called |
| `pre_render_cache.R` | Pre-render hook configured in `_quarto.yml` that creates the intermediate data directory and rewrites the loader definition |
| `export_figures.R` | Post-render hook that exports HTML figures to `Output/Results/Figures` and synchronizes copies in `docs/Output` using existing HTML |
| `format_docx.R` | Word post-render hook that styles data tables and figure and caption groups, with 10-point table text and 18-point spacing around the groups |

The population specifications are used for power planning. The freely estimated specifications are used with the empirical data. Each section loads the files it needs and makes its estimation and simulation calls explicit.

The shared settings in `helpers.R` are `REP = 10`, `SIM = 1000`, `SEQ = rep(101:400, each = REP)`, `N_TARGET = 200`, and `SEED = 123321`. Presentation helpers take existing results as inputs. The source documents the functions, arguments, outputs, and examples, including color and black-and-white diagrams, result tables, and 3DFI plots by reference level.

## Usage

`cache_or_run()` checks the session for the named object and then looks for its RDS file. Changes to data, parameters, or models require reviewing cache validity manually. See [Data/IntermediateData/](../../Data/IntermediateData/README.md) for the eight saved files and their sources and the [main README](../../README.md#saved-results-rendering-and-recalculation) for recalculation instructions.

The pre-render hook prepares the directory and loader. It can overwrite manual edits to the generated loader. Package installation and simulation are separate steps. The `export_figures.R` hook uses `xml2` to export resources from the available HTML, including resources from frozen results. It preserves PNGs written directly by the QMDs and leaves auxiliary files in place. It compares content before copying and skips identical files, including SVGs and copies in `docs`. To update figures, first render the corresponding sections to HTML.
