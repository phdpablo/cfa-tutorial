# Reproducing CFA Tutorial with Docker

## Overview

The audit image uses `rocker/r-ver:4.5.2`, Quarto 1.9.37, packages from `renv.lock`, and tools for HTML, PDF, and Word. At audit time, the service copies the local checkout, including new files and folders, into an isolated container directory. It excludes host caches, previous builds, and private settings. The analysis reuses the eight distributed RDS files.

## Contents

| File | Purpose |
| --- | --- |
| `Dockerfile` | Builds the rendering environment |
| `docker-compose.yml` | Mounts the checkout read-only and exposes the local `docs` output directory |
| `audit.bat` | Runs the audit on Windows |
| `audit.sh` | Runs the audit on Linux or macOS |
| `audit-render.sh` | Runs inside the container to stage, render, verify, and export the article |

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

The service renders HTML, PDF, and Word in the container and exports `docs` after rendering and verification succeed. The main outputs are `docs/index.html`, `docs/cfa-tutorial.pdf`, `docs/cfa-tutorial.docx`, `docs/audit-summary.txt`, and `docs/audit-inputs.sha256`. The export can overwrite files in `docs`. If the run fails, check the terminal output. Files from prior runs may still be present.

The launcher removes the container when the audit ends and leaves the image available for later runs. The audit runs to completion from the launcher without opening RStudio or Jupyter. The same image can render different checkouts. Local source edits are picked up on the next run. To refresh a cached copy of the default image after an update on Docker Hub, run `docker pull phdpablo/cfa-tutorial:4.5.2`.

Run this optional build from the project root.

```bash
docker build --platform linux/amd64 --progress=plain -f docker/Dockerfile -t phdpablo/cfa-tutorial:4.5.2 .
```

The build needs internet access and restores the lockfile. Image building and publishing are separate from running the audit launcher.
