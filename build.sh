#!/usr/bin/env bash
# Compile every .tex file and copy the PDFs into pdf/
set -e
cd "$(dirname "$0")"
mkdir -p pdf
for dir in fall-2026 past-exams final-prediction; do
  for tex in "$dir"/*.tex; do
    name=$(basename "$tex" .tex)
    (cd "$dir" && pdflatex -interaction=nonstopmode -halt-on-error "$name.tex" >/dev/null \
                && pdflatex -interaction=nonstopmode -halt-on-error "$name.tex" >/dev/null)
    cp "$dir/$name.pdf" "pdf/$dir-$name.pdf"
    echo "built pdf/$dir-$name.pdf"
  done
done
