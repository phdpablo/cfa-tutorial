# Article tables and figures

## Overview

This directory contains the article's analytical outputs organized into tables and figures.

## Contents

| Directory | Contents |
| --- | --- |
| [Tables/](Tables/README.md) | CSVs for screening, parameters, fit, reliability, power, 3DFI, and invariance |
| [Figures/](Figures/README.md) | Figures from Sections 2–8, including the decision map, models, power, Likert responses, residuals, 3DFI, and permutation plots |

The source documents are in [Article/](../../Article/README.md). The QMDs export figures directly or through the HTML post-render hook. Table exports are defined in the QMDs. The table inventory identifies which outputs have separate CSVs.

## Usage

Presentation exports can contain rounded values and display labels. Render the English sources to refresh generated labels for this branch. For numerical analysis, use the original data or analysis objects at full precision.
