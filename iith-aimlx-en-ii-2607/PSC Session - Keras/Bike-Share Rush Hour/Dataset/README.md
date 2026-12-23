# Dataset — Bike-Share Rush Hour

The UCI **Bike Sharing Dataset**, used in this Keras hands-on session: hourly and daily bike rental counts from the Capital Bikeshare system (Washington D.C.), 2011–2012, together with weather and calendar information.

| File | Rows × Columns | What one row is | Used in the session |
|---|---|---|---|
| [hour.csv](hour.csv) | 17,379 × 17 | one hour | ✅ main file |
| [day.csv](day.csv) | 731 × 16 | one day | optional extra practice |
| [Readme.txt](Readme.txt) | — | original column descriptions from UCI | reference |

## Load it

**Straight from this repo (Colab / Jupyter):**

```python
import pandas as pd

URL = "https://raw.githubusercontent.com/chandramoulic7625/chandramouli-curriculum/main/iith-aimlx-en-ii-2607/PSC%20Session%20-%20Keras/Bike-Share%20Rush%20Hour/Dataset/hour.csv"
bikes = pd.read_csv(URL)
print(bikes.shape)   # (17379, 17)
```

**From a downloaded copy:** put `hour.csv` next to your notebook (in Colab, upload it from the Files panel) and run `pd.read_csv("hour.csv")`.

The lecture script loads the same file from the UCI website. Use the repo link above if the UCI site is slow or blocked.

## Columns in hour.csv

| Column | Meaning |
|---|---|
| `instant` | row number |
| `dteday` | date |
| `season` | 1 spring, 2 summer, 3 fall, 4 winter |
| `yr` | 0 = 2011, 1 = 2012 |
| `mnth` | month (1–12) |
| `hr` | hour of the day (0–23) |
| `holiday` | 1 if the day is a public holiday |
| `weekday` | day of the week (0 = Sunday) |
| `workingday` | 1 if neither weekend nor holiday |
| `weathersit` | 1 clear, 2 mist/cloudy, 3 light rain/snow, 4 heavy rain/snow |
| `temp` | temperature, scaled 0–1 (divided by 41 °C) |
| `atemp` | "feels like" temperature, scaled 0–1 (divided by 50 °C) |
| `hum` | humidity, scaled 0–1 |
| `windspeed` | wind speed, scaled 0–1 |
| `casual` | rentals by non-registered riders |
| `registered` | rentals by registered riders |
| `cnt` | total rentals (`casual + registered`) — the value the model predicts |

> `casual` and `registered` add up to `cnt`, so never use them as model inputs when predicting `cnt` — that would leak the answer.

## Source and licence

- Source: [UCI Machine Learning Repository — Bike Sharing](https://archive.ics.uci.edu/dataset/275/bike+sharing+dataset)
- Licence: CC BY 4.0
- Citation: Fanaee-T, H. & Gama, J. (2013). *Event labeling combining ensemble detectors and background knowledge.* Progress in Artificial Intelligence, 1–15.
