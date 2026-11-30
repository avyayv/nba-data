# nba-data

Raw NBA player-tracking (SportVU) data for the 2015-16 regular season, and play-by-play
for 2013-14 to 2019-20. The code that uses it lives in
[nba-projects](https://github.com/avyayv/nba-projects), which downloads what it needs
from here automatically, or reads a local clone of this repo.

The tracking data comes from [sealneaward/nba-movement-data](https://github.com/sealneaward/nba-movement-data),
converted from JSON to CSV and re-uploaded here, 7-zipped.

**Size:** about 6 GB to clone (about 90 GB if you unzip everything, which you don't need to).

## Contents

| Path | What it is |
|---|---|
| `trackingzipped/` | One `.csv.7z` per game (632 games, e.g. `0021500001.csv.7z`): x/y positions of the ball and all ten players, and the ball's height, 25 times a second |
| `pbpzipped/pbp.7z` | Play-by-play JSON for every regular-season game from 2013-14 to 2019-20 (8,494 games), from [py_ball](https://github.com/basketballrelativity/py_ball) |
| `DataPreprocessing.ipynb` | Rebuilds the shot and last-pass datasets from this data using nba-projects |
| `setup.sh` | Clones nba-projects next to this repo and installs it |

## Usage

Most people don't need to clone this: nba-projects fetches single games on demand.
To run the full extraction from a local copy:

```sh
git clone https://github.com/avyayv/nba-data.git
cd nba-data
bash setup.sh
uv run --project ../nba-projects --with jupyter jupyter notebook DataPreprocessing.ipynb
```

or, without the notebook:

```sh
cd ../nba-projects
NBA_DATA_DIR=../nba-data uv run python -m nbaprojects.shotmodel --rebuild
NBA_DATA_DIR=../nba-data uv run python -m nbaprojects.lastpass --rebuild
```

## History

Until 2026 the notebook here held its own extraction code, which fed the
[CMSAC 2020 poster](http://www.stat.cmu.edu/cmsac/poster2020/posters/Varadarajan-NBAShotProb.pdf).
That code found the wrong moment for most shots (its release detector counted an index
from the wrong end of its window) and measured the right-hand hoop 3.75 ft out of place.
The notebook explains the fixes; the old version is in this repo's history.
