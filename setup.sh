#!/usr/bin/env bash
# Sets up nba-projects next to this repo; its code reads the archives here directly.
# The old version unzipped all ~90 GB first; that's no longer needed.
set -euo pipefail

if [ ! -d ../nba-projects ]; then
  git clone https://github.com/avyayv/nba-projects.git ../nba-projects
fi
(cd ../nba-projects && uv sync --extra fetch)
echo "Ready. Run: uv run --project ../nba-projects --with jupyter jupyter notebook DataPreprocessing.ipynb"
