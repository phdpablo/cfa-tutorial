#!/usr/bin/env bash
set -euo pipefail

test -d /export/docs || { echo "Missing export directory: /export/docs" >&2; exit 1; }
test -f /workspace/_quarto.yml || { echo "Missing project checkout: /workspace" >&2; exit 1; }

# Stage the checkout, including local additions, without host caches or outputs.
project_dir="$(mktemp -d /home/rstudio/audit.XXXXXXXX)"
trap 'rm -rf -- "$project_dir"' EXIT
tar -C /workspace \
  --exclude='.git' --exclude='.quarto' --exclude='_freeze' \
  --exclude='.Rproj.user' --exclude='.Rhistory' --exclude='.RData' --exclude='.Ruserdata' \
  --exclude='.venv' --exclude='.Renviron' --exclude='.env' --exclude='.env.*' \
  --exclude='*_cache' --exclude='./Article/*_files' \
  --exclude='./docs' --exclude='./_book' --exclude='./_site' --exclude='./_temp' \
  --exclude='./_springer' --exclude='./.springer' --exclude='./_quarto-springer.yml' \
  --exclude='./ADM' --exclude='./adm' --exclude='./PLAN.md' --exclude='./context.md' \
  --exclude='./.agents' --exclude='./.codex' --exclude='./.vscode' --exclude='./docker/cache' \
  --exclude='./renv/library' --exclude='./renv/staging' --exclude='./renv/cache' \
  --exclude='./renv/sandbox' --exclude='./renv/source' --exclude='./renv/python' \
  -cf - . |
  tar -C "$project_dir" -xf -
chown -R rstudio:rstudio "$project_dir"
cd "$project_dir"

# Refuse to launch expensive simulations because an expected RDS is absent.
for result in popmodel_101to400 h1model_101to400 popmodel_200 h1model_200 \
  sim_h0_empirical sim_h1_empirical dfi_adjusted perm_metric; do
  test -s "Data/IntermediateData/$result.rds" || {
    echo "Missing distributed result: $result.rds" >&2
    exit 1
  }
done

echo "CFA Tutorial: executing the article with the eight distributed RDS files."
echo "Rendering HTML, PDF and Word using the distributed simulations."
runuser -u rstudio -- quarto render --to all --execute

# Export only after all three document formats have been produced successfully.
test -s docs/index.html
test -s docs/cfa-tutorial.pdf
test -s docs/cfa-tutorial.docx
runuser -u rstudio -- Rscript - <<'RSCRIPT'
for (source in list.files("Article", "[.]qmd$", full.names = TRUE)) {
  lines <- readLines(source, warn = FALSE)
  labels <- grep("^(#|//)[|] label: fig-", lines, value = TRUE)
  labels <- sub("^(#|//)[|] label: *", "", labels)
  if (!length(labels)) next
  page <- file.path("docs", "Article", paste0(tools::file_path_sans_ext(basename(source)), ".html"))
  document <- xml2::read_html(page)
  for (label in labels) {
    figure <- xml2::xml_find_first(document, sprintf("//*[@id='%s']", label))
    if (inherits(figure, "xml_missing")) stop("Missing figure in HTML: ", label)
    files <- list.files("docs/Output/Results/Figures")
    if (!any(startsWith(files, paste0(label, ".")) |
             grepl(paste0("^", label, "-[0-9]+[.]"), files))) {
      stop("Missing exported figure: ", label)
    }
    resources <- xml2::xml_attr(xml2::xml_find_all(figure, ".//img"), "src")
    if (any(!file.exists(file.path(dirname(page), URLdecode(resources))))) {
      stop("Missing HTML image resource: ", label)
    }
  }
}
cat("All article figures and exported images are present.\n")
RSCRIPT
{
  echo "CFA Tutorial: HTML, PDF and Word render completed successfully."
  echo "Completed (UTC): $(date -u +%FT%TZ)"
  echo "Mode: article execution with eight distributed RDS files."
  quarto --version
  Rscript --vanilla -e 'cat(R.version.string, "\n")'
} > docs/audit-summary.txt
sha256sum _quarto.yml renv.lock index.qmd cover.jpg Article/*.qmd \
  Article/word-reference.docx \
  Article/references.bib Article/apa7ed.csl \
  Scripts/DataAppendixScripts/*.R Data/IntermediateData/*.rds \
  > docs/audit-inputs.sha256

cp -R docs/. /export/docs/
chown -R "${AUDIT_UID:-1000}:${AUDIT_GID:-1000}" /export/docs
echo "Audit completed successfully. Results exported to docs/."
