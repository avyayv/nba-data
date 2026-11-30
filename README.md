# nba-data

Raw NBA player-tracking (SportVU) and play-by-play data for the 2015-16 regular season,
plus the notebook that turns it into per-shot features.

The tracking data comes from [sealneaward/nba-movement-data](https://github.com/sealneaward/nba-movement-data),
converted from JSON to CSV and re-uploaded here, 7-zipped.

**Size:** about 6 GB to clone, about 90 GB once unzipped.

## Contents

| Path | What it is |
|---|---|
| `trackingzipped/` | One `.csv.7z` per game (632 games, e.g. `0021500001.csv.7z`): x/y positions of the ball and all ten players, 25 times a second |
| `pbpzipped/pbp.7z` | Play-by-play JSON for the same games, from [py_ball](https://github.com/basketballrelativity/py_ball) |
| `setup.sh` | Unzips both into `trackingunzipped/` and `pbpunzipped/` and installs the tracking helper package |
| `DataPreprocessing.ipynb` | Matches each play-by-play shot to its moment in the tracking data and extracts features: shot distance, closest defender, defender distance, height difference |

## Usage

```sh
git clone https://github.com/avyayv/nba-data.git
cd nba-data
bash setup.sh              # needs 7z; unzips ~90 GB
jupyter notebook DataPreprocessing.ipynb
```

The notebook writes `trainXAll.csv`, `trainYAll.csv` and `bio_data.csv`.

## Related

- [`nba-projects/shot-determinants`](https://github.com/avyayv/nba-projects/tree/main/shot-determinants):
  the XGBoost shot model trained on this notebook's output (CMSAC 2020 poster). Its processed
  data is already committed, so you don't need this repo to run the model.
- [`nba-projects/tracking`](https://github.com/avyayv/nba-projects/tree/main/tracking):
  the helper package for tracking data (shot times, ball handler and defender, court plots).
