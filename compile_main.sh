#!/usr/bin/env bash
# Build main.tex (Fairmeta preprint). Run from repository root.
set -euo pipefail
cd "$(dirname "$0")"
export TEXINPUTS="$(pwd):${TEXINPUTS:-.//:}"

JOB="main"
pdflatex -interaction=nonstopmode "${JOB}.tex"
bibtex "${JOB}"
pdflatex -interaction=nonstopmode "${JOB}.tex"
pdflatex -interaction=nonstopmode "${JOB}.tex"
