# Reproducing CFA Tutorial with Docker

## Overview

The audit image uses `rocker/r-ver:4.5.2`, Quarto 1.9.37, packages from `renv.lock`, and HTML and PDF tools. The service renders the article revision packaged in the image and exports the documents to the local project's `docs` directory. The analysis can reuse the eight included RDS files.

## Contents

| File | Purpose |
| --- | --- |
| `Dockerfile` | Builds the environment and copies the article files into the image |
| `docker-compose.yml` | Defines the `audit` service and the local `docs` output destination |
| `audit.bat` | Runs the audit on Windows |
| `audit.sh` | Runs the audit on Linux or macOS |
| `audit-render.sh` | Renders, checks, and exports the article inside the image |

The root [`.dockerignore`](../.dockerignore) filters the build context. Choose the launcher for your operating system.

## Usage

Install and start Docker with Linux container support. Run the launcher from the project root.

```powershell
.\docker\audit.bat
```

On Linux or macOS:

```bash
bash docker/audit.sh
```

The launchers locate the Compose file in their own directory. The default image is `phdpablo/cfa-tutorial:4.5.2`. Set `CFA_IMAGE` to select another compatible reference. The launcher reuses a local image with that tag or pulls it from [Docker Hub](https://hub.docker.com/r/phdpablo/cfa-tutorial).

The service renders HTML and PDF in the container and exports `docs` after rendering and verification succeed. The main outputs are `docs/index.html`, `docs/cfa-tutorial.pdf`, `docs/audit-summary.txt`, and `docs/audit-inputs.sha256`. The export can overwrite files in `docs`. If the run fails, check the terminal output. Files from prior runs may still be present.

The launcher removes the container when the audit ends and leaves the image available for later runs. The audit runs to completion from the launcher without opening RStudio or Jupyter. The image contains the article sources used by the audit. Build with the following command to include local article changes.

Run this optional build from the project root.

```bash
docker build --platform linux/amd64 --progress=plain -f docker/Dockerfile -t phdpablo/cfa-tutorial:4.5.2 .
```

The build needs internet access and restores the lockfile. Image building and publishing are separate from running the audit launcher.
