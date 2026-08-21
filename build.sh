#!/usr/bin/env bash
set -euo pipefail

project_dir="$(cd "$(dirname "$0")" && pwd)"
build_dir="$project_dir/build"

mkdir -p "$build_dir"

pdflatex -interaction=nonstopmode -halt-on-error -file-line-error \
  -output-directory="$build_dir" "$project_dir/main.tex"
pdflatex -interaction=nonstopmode -halt-on-error -file-line-error \
  -output-directory="$build_dir" "$project_dir/main.tex"

if rg -n -F \
  -e "There were undefined references" \
  -e "Label(s) may have changed" \
  -e "Overfull \\hbox" \
  -e "Overfull \\vbox" \
  "$build_dir/main.log"; then
  echo "Build completed with layout or reference warnings; review the lines above." >&2
  exit 2
fi

echo "Built $build_dir/main.pdf"
