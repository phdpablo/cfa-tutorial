# Shared scripts

## Overview

Quarto executes the documents in [Article/](../Article/README.md) in the order set in `_quarto.yml`. The shared scripts provide model specifications, parameters, presentation functions, and persistence for saved results.

## Contents

| Directory | Purpose |
| --- | --- |
| [DataAppendixScripts/](DataAppendixScripts/README.md) | Models, helpers, caching, and pre-render and post-render hooks |
| [ProcessingScripts/](ProcessingScripts/README.md) | Directory reserved for processing scripts. Section 5 contains preprocessing code |
| [AnalysisScripts/](AnalysisScripts/README.md) | Directory reserved for analysis scripts. Sections 4 and 6–8 contain the analyses |

Quarto coordinates execution across the documents. Each section loads its own scripts and inputs, so reproduction can start in a fresh R session.

## Usage

Paths resolve from the root through `here::here()` and `execute-dir: project`. This documentation explains file roles. The scripts document their function arguments alongside the code. See the [main README](../README.md) to install dependencies and run the project.
