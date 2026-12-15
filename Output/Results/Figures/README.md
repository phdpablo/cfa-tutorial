# Exported figures

## Overview

This directory contains the exported figures from Sections 2–8. The 15 numbered figures are stored as 15 PNGs and one SVG because the permutation figure has two panels.

## Contents

| File | Contents | Source |
| --- | --- | --- |
| `fig-cfa-decision-map.svg` | Conceptual map of the CFA workflow | Section 2 |
| `fig-popmodel.png`, `fig-h1model.png` | Population model specifications | Section 3 |
| `fig-analytical-power.png` | Chi-square distributions and analytical power | Section 4 |
| `fig-realistic-power.png`, `fig-realistic-curve.png` | Power by sample size, with and without smoothing | Section 4 |
| `fig-power-fixed.png`, `fig-power-fixed-traditional.png` | Fit-index distributions under fixed N | Section 4 |
| `fig-likert-social.png` | Response distributions for Social Relationships items | Section 5 |
| `fig-empirical-fit-distributions.png` | Empirical distributions of fit indices | Section 7 |
| `fig-residual-correlations.png` | Heatmap of observed minus model-implied correlations under H0 | Section 7 |
| `fig-adjusted-model.png` | Modified model specification | Section 8 |
| `fig-residual-correlations-adjusted.png` | Correlation residuals for the modified model | Section 8 |
| `fig-dfi-adjusted-fair.png` | Simulated CFI and RMSEA distributions and fair fit cutoffs | Section 8 |
| `fig-invariance-permutation-1.png`, `fig-invariance-permutation-2.png` | Metric invariance permutation histograms for CFI and RMSEA | Section 8 |

## Usage

The QMDs in [Article/](../../../Article/README.md) write four PNGs for the Likert plot, residual heatmaps, and DDDFI plot using `ggsave()`. The [export_figures.R](../../../Scripts/DataAppendixScripts/export_figures.R) post-render hook exports the remaining figures from the HTML and synchronizes the files in `docs/Output/Results/Figures`. The four explicit PNGs retain their configured resolution. The remaining figures retain the resolution of the Quarto resources, and the decision map stays in vector SVG format.

To update a figure, adjust its call and render the corresponding section to HTML. To repeat the export from existing HTML in `docs/Article`, run `Rscript Scripts/DataAppendixScripts/export_figures.R` from the project root. The exporter copies existing resources. To reflect changes in analyses or simulations, update the HTML first. A PDF-only render leaves the source HTML unchanged. The 3DFI plot can be redrawn from the indices saved in `dfi_adjusted.rds` without repeating calibration.

The exporter compares content before copying. It writes new or changed files and preserves existing contents and modification times for identical files, including SVGs and copies in `docs/Output/Results/Figures`. The four plots saved by `ggsave()` are written independently by their respective chunks.
