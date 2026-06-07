#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
source venv/bin/activate

jupyter nbconvert --to html notebook/rapor.ipynb \
  --no-input --template lab --theme light \
  --output-dir docs --output index

jupyter nbconvert --to html notebook/rapor.ipynb \
  --no-input --template lab --theme light \
  --output-dir docs/ozet --output index

python scripts/postprocess_html.py docs/index.html --css-href assets/responsive.css
python scripts/postprocess_html.py docs/ozet/index.html --css-href ../assets/responsive.css

echo "HTML export complete (light theme, no code, responsive)."
