#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
for source in manuscript.md modules/*/manuscript.md; do
 out="$(dirname "$source")/Research_Paper.pdf"
 pandoc "$source" -f markdown+tex_math_dollars -o "$out" --pdf-engine=tectonic --resource-path=. -V geometry:margin=0.8in -V fontsize=10pt -V papersize=letter -V colorlinks=true -V urlcolor=blue -V documentclass=article -H publication/layout.tex
done
