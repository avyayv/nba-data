#!/usr/bin/env bash
# Unzips the 2015-16 tracking and play-by-play data (about 90 GB unzipped)
# and installs the tracking helper package from nba-projects.
set -euo pipefail

if ! command -v 7z >/dev/null; then
  echo "7z not found. Install it first: 'brew install p7zip' (macOS) or 'apt-get install p7zip-full' (Linux)." >&2
  exit 1
fi

mkdir -p trackingunzipped pbpunzipped
for file in trackingzipped/*.7z; do
  7z e -y "$file" -otrackingunzipped >/dev/null
done
7z e -y pbpzipped/pbp.7z -opbpunzipped >/dev/null

pip install "git+https://github.com/avyayv/nba-projects.git#subdirectory=tracking"
