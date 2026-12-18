# Planning and evaluation of confirmatory factor analysis models

*A reproducible tutorial with R and Quarto*

[![Preprint at SciELO Preprints](https://img.shields.io/badge/Preprint-SciELO%20Preprints-blue)](https://doi.org/10.1590/SciELOPreprints.19312) [![TIER Protocol 4.0](https://img.shields.io/badge/TIER%20Protocol-4.0-green)](https://www.projecttier.org/tier-protocol/protocol-4-0/) [![GitHub Pages](https://img.shields.io/badge/GitHub%20Pages-Article-blue)](https://phdpablo.github.io/cfa-tutorial/) [![License](https://img.shields.io/badge/License-CC%20BY--NC%204.0-lightgrey.svg)](https://creativecommons.org/licenses/by-nc/4.0/) [![R](https://img.shields.io/badge/R-4.5.2-orange)](https://www.r-project.org/) [![Quarto](https://img.shields.io/badge/Quarto-1.9.37-orange)](https://quarto.org/) [![Docker](https://img.shields.io/badge/Docker-Compose-orange)](docker/README.md) [![renv](https://img.shields.io/badge/renv-1.2.4-orange)](https://rstudio.github.io/renv/)

Pablo Rogers and Sérgio Murilo Georgeto

**Português** · [Repositório](https://github.com/phdpablo/cfa-tutorial/tree/pt_version) · [Artigo em HTML](https://phdpablo.github.io/cfa-tutorial/pt/index.html) · [Artigo no SciELO Preprints](https://doi.org/10.1590/SciELOPreprints.18867)

This repository contains an article tutorial, data, and computational procedures for applying confirmatory factor analysis (CFA) to the WHOQOL-Bref. The workflow covers model selection, power analysis, response screening, MLR/FIML estimation, global and local fit, theory-informed model modifications, and measurement invariance across calibration and validation subsamples.

The HTML includes expandable explanations and code. The PDF presents the article as a continuous narrative. The materials use [ARTE 2.0](https://github.com/phdpablo/arte) (Article Reproducibility Template & Environment) and follow the TIER Protocol's separation of sources, data, scripts, and outputs.

### Main features

- Methodological guidance for CFA, with a rationale for each decision and a WHOQOL-Bref application.
- Executable Quarto article with R analyses and models fitted with `lavaan`.
- HTML and PDF outputs, with explanations and code in HTML callouts.
- Saved simulation and permutation results that can be reused or deliberately recalculated.
- Documented renv and Docker environments with recorded versions and scope.
- Separate directories for sources, inputs, derived data, and outputs.

## About the article

1. Organize literature-based decisions for planning, assessing, and reporting CFA models.
2. Demonstrate those decisions in an empirical application with R code integrated into tables and figures.
3. Provide data, procedures, and a file structure for inspecting, reproducing, and adapting the workflow.

**Topics.** Measurement model selection and rationale, analytical and Monte Carlo power, C/IER screening and missing data, MLR/FIML estimation, global and local fit, reliability, model modification, calibration, validation, and measurement invariance.

**Keywords.** Confirmatory factor analysis, structural equation modeling, internal structure validity, open science, reproducibility, Quarto, and `lavaan`.

## Materials

| Resource | Description | Access |
| --- | --- | --- |
| English preprint (SciELO Preprints) | Accepted | [DOI](https://doi.org/10.1590/SciELOPreprints.19312) |
| Project website | English edition | [HTML](https://phdpablo.github.io/cfa-tutorial/) and [PDF](https://phdpablo.github.io/cfa-tutorial/cfa-tutorial.pdf) |
| Docker | Published audit environment for HTML, PDF, and Word | [Docker Hub](https://hub.docker.com/r/phdpablo/cfa-tutorial) and [instructions](docker/README.md) |
| Article sources | Abstract, sections, references, and citation style | [Article/](Article/README.md) |
| Data and results | Inputs, derived data, simulations, and exports | [Data/](Data/README.md) and [Output/](Output/README.md) |
| Shared code | Models, helpers, and cached results | [Scripts/](Scripts/README.md) |

The website hosts the English edition at its root and the Portuguese edition under /pt/.

## Repository structure

```text
cfa-tutorial/
├── index.qmd                 # Abstract heading and inclusion of Article/00_abstract.qmd
├── _quarto.yml               # Chapter order, formats, and project paths
├── Article/                  # Abstract, Sections 01–09, references, BibTeX, and CSL
├── Data/
│   ├── InputData/            # Input data and Metadata/
│   ├── IntermediateData/     # Screening stages and eight RDS results
│   └── AnalysisData/         # Analysis data and calibration/validation partition
├── Scripts/
│   ├── DataAppendixScripts/  # Models, helpers, and result caching
│   ├── ProcessingScripts/    # Reserved directory for processing scripts
│   └── AnalysisScripts/      # Reserved directory for analysis scripts
├── Output/
│   ├── Results/              # Tables/ and Figures/ exported by the article
│   └── DataAppendixOutput/   # Exclusion log in Tables/
├── renv.lock                 # R package versions
├── renv/                     # R environment activation and configuration
├── .Rprofile                 # Activates renv when R starts at the project root
├── cfa-tutorial.Rproj        # RStudio/Positron project
├── docker/                   # Dockerfile, Compose, and audit launchers
├── pt/                       # Rendered Portuguese edition for GitHub Pages
└── cover.png                 # Cover and favicon
```

The root `index.qmd` is the landing page. The remaining article sources are in `Article/`, with processing and analysis code in the QMD files.

The `pt/` directory contains the rendered Portuguese article and its supporting files. Quarto copies it into the site as a static resource. To render only the English edition in a local copy, remove or comment out the `- pt/` entry under `resources:` in `_quarto.yml`. You can also delete the `pt/` directory from that copy.

## Quick start

### Read the deployed article

Open the [HTML](https://phdpablo.github.io/cfa-tutorial/) or [PDF](https://phdpablo.github.io/cfa-tutorial/cfa-tutorial.pdf). The HTML includes expandable code and explanations.

### Choose a reproduction level

[ARTE 2.0](https://github.com/phdpablo/arte) distinguishes three levels of computational reproduction. The deployed article is available without setting up an environment.

| Level | Approach | Preparation |
| --- | --- | --- |
| Minimum | Run the source files in a local R environment | Download the ZIP or clone the project and install the dependencies |
| Adequate | Restore the R package versions recorded in the project | Use R 4.5.2, Quarto 1.9.37, and `renv::restore()` |
| Maximum | Audit the article in the environment packaged in the Docker image | Install and start Docker and run `audit.bat` or `audit.sh` |

All three approaches can reuse the eight included RDS files. Rerunning every simulation is a separate operation.

### Minimum reproduction in a local environment

On GitHub, select **Code → Download ZIP** and extract the files, or clone the repository.

```bash
git clone https://github.com/phdpablo/cfa-tutorial.git
cd cfa-tutorial
```

For the English sources, select `en_version` before downloading the ZIP or run `git switch en_version` after cloning. Open `cfa-tutorial.Rproj` and work from the project root. This approach requires R, Quarto, the packages used in the QMDs and `Scripts/DataAppendixScripts/helpers.R`, and LaTeX for PDF output. The project's `.Rprofile` activates `renv`. If the library is missing, restore it as described below. Installing different package versions can change results or cause execution failures.

### Adequate reproduction with renv

Install R 4.5.2 and Quarto 1.9.37. To work in RStudio, open `cfa-tutorial.Rproj`. Run the following from the project root.

```bash
Rscript -e "renv::restore(prompt = FALSE)"
quarto --version
```

`.Rprofile` activates the project environment. `renv::restore()` installs the package versions recorded in the lockfile. Depending on the operating system, it may require internet access and build tools. Install R and Quarto separately. See the [renv restore documentation](https://pkgs.rstudio.com/renv/reference/restore.html).

PDF output requires a LaTeX distribution. To use TinyTeX, run the following command.

```bash
quarto install tinytex --no-prompt
```

To inspect the configuration without running the chunks, use:

```bash
quarto inspect
```

To render the article:

```bash
quarto render --to html
quarto render --to pdf
```

For an editable Word copy, run `quarto render --to docx`. The resulting `docs/cfa-tutorial.docx` contains the continuous article text. The teaching callouts marked as HTML-only are omitted. Before making manual submission edits, save a renamed copy outside `docs` because subsequent renders can overwrite generated files.

To render all three formats, use `quarto render --to all`. Open the generated `index.html` and `cfa-tutorial.pdf` in the output directory set in `_quarto.yml`. Use a render to check that analyses run as expected. `quarto inspect` checks configuration.

Quarto renders the QMDs in `book.chapters` order. `execute-dir: project` and `here::here()` resolve R paths from the project root. The `pre_render_cache.R` hook prepares `Data/IntermediateData/` and rewrites the definition of `cache_load_existing()`. Simulations and RDS loading occur only when called.

Some callouts contain executable, foldable chunks. Examples marked `eval: false` illustrate routines already run elsewhere and can be read without rerunning them.

### Maximum reproduction with Docker

Download or clone the project, install Docker with Linux container support, and start it. Run the launcher from the project root.

```powershell
.\docker\audit.bat
```

On Linux or macOS, use `bash docker/audit.sh`. See the [Docker instructions](docker/README.md).

## Docker environment

The CFA Tutorial uses `phdpablo/cfa-tutorial:4.5.2`, based on `rocker/r-ver:4.5.2`, with Quarto 1.9.37, the dependencies from `renv.lock`, and TinyTeX with TeX Live 2026. The `audit` service copies the current checkout into an isolated container directory and exports HTML, PDF, Word, and related resources to the host's `docs` directory.

The launchers reuse a local image or pull `phdpablo/cfa-tutorial:4.5.2` from [Docker Hub](https://hub.docker.com/r/phdpablo/cfa-tutorial) if needed. The container is removed after the audit and the image remains available. Building from the Dockerfile is a separate operation described in the [Docker instructions](docker/README.md). This project uses ARTE 2.0 for a one-run audit that renders the article, checks the outputs, and exits.

The Docker service uses the sources and data in the folder containing the launcher, including local edits. `docs/audit-summary.txt` records the run and `docs/audit-inputs.sha256` identifies the checked inputs.

## Reproduction scope and versions

| Component | Version or configuration recorded in this checkout |
| --- | --- |
| R | 4.5.2, as recorded in `renv.lock` and `docker/Dockerfile` |
| Quarto | 1.9.37, required by `_quarto.yml` and pinned in the Dockerfile |
| renv | 1.2.4 |
| lavaan | 0.6-21 |
| semTools | 0.5-7 |
| semPower | 2.1.3 |
| simsem | 0.5-17 |
| dynamic | 1.1.0 |
| PDF | LaTeX. Quarto can install TinyTeX |
| PDF diagrams | Chrome Headless Shell, installed during the main Docker build |

See [renv.lock](renv.lock) for the full dependency inventory. Docker uses the R version in the lockfile. The TeX configuration uses a package repository without pinning a dated snapshot.

## Saved results, rendering, and recalculation

The project uses two independent mechanisms.

- **Quarto freeze.** With `freeze: auto`, project-wide renders can reuse results when the QMD source has not changed. Changes to external data or scripts may require explicitly rendering the affected QMDs. Rendering a single document runs its code regardless of freeze. [Managing Execution](https://quarto.org/docs/projects/code-execution.html)
- **RDS persistence.** `cache_or_run()` first looks for the named object in the session, then for the RDS file in `Data/IntermediateData/`. If neither exists, it evaluates the expression and saves the result. This mechanism still applies when Quarto reruns the document.

The eight included RDS files allow reuse of the most time-consuming results. Rendering with them can still run screening, estimation, table creation, and exports. See the [stage-by-stage inventory](Data/IntermediateData/README.md).

The shared settings in `helpers.R` are `REP = 10`, `SEQ = rep(101:400, each = REP)`, `SIM = 1000`, `N_TARGET = 200`, and `SEED = 123321`. Section 4 uses 3,000 replications per condition across variable sample sizes and 1,000 per condition at fixed N. The empirical simulations in Section 7 and the 3DFI calibration and metric invariance test in Section 8 also request 1,000 replications or permutations. The permutation uses 28 processes. Adjust `ncpus` to the machine before rerunning it.

To deliberately recalculate a stage:

1. Identify the result, data, and settings in the QMD. Back up the previous RDS outside `Data/IntermediateData/` and record its configuration.
2. Start a clean R session or remove the corresponding cached objects. Move only the RDS files for that stage out of `Data/IntermediateData/`. Parameter changes do not automatically invalidate saved files or session objects.
3. Run the relevant QMD with its upstream dependencies in place. For variable or fixed N, use matching settings for both conditions.
4. Check the result and render dependent documents. Report any short trial run separately from the article configuration.

For example, `quarto render Article/04_pa.qmd --to html` runs the section and reuses the RDS files if available. `--no-cache` leaves `cache_or_run()` and the saved files in place. The calibration and validation partition is also saved. Use the saved partition for reproduction and avoid selecting a split based on favorable results.

## Data and analysis workflow

Preprocessing starts with 1,546 records. The initial eligibility check leaves 1,323, and the five C/IER screening criteria leave 1,243. Section 6 retrieves the partition stratified by missingness on the 24 indicators, with 621 participants in calibration and 622 in validation. These counts describe the current files. The article generates its sample summary directly from the data.

Sections 6–7 estimate and assess the original models in calibration. Section 8 assesses the modified 21-indicator model in validation and tests measurement invariance across the two subsamples. The split assesses internal stability. Interpretation should account for prior item selection using the full original dataset. See the article for methodological interpretation and limitations.

The CSV files use semicolon delimiters. In R, read them with `readr::read_csv2()`. Numeric exports follow `write_csv2()` or `write_excel_csv2()` conventions. See [Metadata/](Data/InputData/Metadata/README.md) for provenance and variable definitions.

## Reusing the project structure

Start with the input data and metadata, model specifications in `models.R`, and shared settings in `helpers.R`. Review the response screening decisions, items, population conditions, identification, and validation strategy for the new study. Recalculate dependent results and revise the narrative and examples. Reuse an RDS file only when its data, model, and settings match the analysis.

[helpers.R](Scripts/DataAppendixScripts/helpers.R) documents its functions alongside the code. The directory READMEs explain the role of each file. `ProcessingScripts/` and `AnalysisScripts/` are reserved directories. The QMDs contain the active processing and analysis code.

## Alternative environments and publishing

With [Docker](docker/README.md), use the published environment or build it locally. Run the launcher from the checkout you want to audit.

To publish the article to GitHub Pages, run the following from the source branch.

```bash
quarto publish gh-pages
```

The repository must be hosted on GitHub, with authentication and push access configured. In **Settings → Pages**, select **Deploy from a branch**, the **gh-pages** branch, and **/ (root)**. The first Quarto publication can create the branch if necessary. Confirm the settings on GitHub afterward. Run publication from the branch containing the source files.

The command renders and pushes the published output to `gh-pages`. Publishing is separate from committing the source files. [Quarto instructions for GitHub Pages](https://quarto.org/docs/publishing/github-pages.html)

## Declaration of generative AI use

The authors used generative artificial intelligence tools to develop the repository for the confirmatory factor analysis tutorial and its accompanying manuscript. They used these tools for the following purposes.

- **Repository documentation.** Drafting, organizing, and reviewing `README.md` files and instructions for running and reproducing the analyses.
- **Programming and computational analysis.** Writing, refactoring, and debugging R scripts and functions, including executable code chunks in Quarto documents (`.qmd`).
- **Software engineering and publishing.** Setting up and troubleshooting the computational environment, including managing dependencies with `renv` and configuring Docker containers. The tools also assisted with configuring Quarto rendering and adjusting the HTML and CSS of the online tutorial.
- **Editing and translation.** Reviewing the language and style of the Portuguese manuscript and translating it into academic English.

The authors supervised the AI-assisted work, reviewed the resulting text, code, and configuration files, and verified the analysis results. The authors designed the tutorial, made the methodological decisions, interpreted the results, and take responsibility for the integrity and final content of the repository and manuscript.

## Citation

To cite the article deposited in SciELO Preprints:

> Rogers, P., & Georgeto, S. M. (2026). *Planning and evaluation of confirmatory factor analysis models: A reproducible tutorial with R and Quarto* [Preprint]. SciELO Preprints. [https://doi.org/10.1590/SciELOPreprints.19312](https://doi.org/10.1590/SciELOPreprints.19312).

```bibtex
@misc{rogers2026,
  author       = {Rogers, Pablo and Georgeto, Sérgio Murilo},
  title        = {Planning and evaluation of confirmatory factor analysis models: A reproducible tutorial with R and Quarto},
  year         = {2026},
  publisher    = {SciELO Preprints},
  note         = {Preprint},
  doi          = {10.1590/SciELOPreprints.19312},
  url          = {https://doi.org/10.1590/SciELOPreprints.19312}
}
```

To identify the computational version used, also record the commit of the repository and the reference of the Docker image, when applicable.

The project infrastructure uses ARTE. Rogers, P., & Limongi, R. (2025). Open Science in Three Acts: Foundations, Practice, and Implementation — Third Act. *BAR — Brazilian Administration Review*, 22(3), e250162. [DOI](https://doi.org/10.1590/1807-7692bar2025250162)

## License

The project is distributed under [CC BY-NC 4.0](LICENSE). When reusing the materials, acknowledge the data source and the literature used.
