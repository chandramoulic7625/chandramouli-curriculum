# <font color='#1d4ed8'>Lecture Script: Time Series Forecasting Basics</font>

---

## <font color='blue'>Topics and LO Levels</font>

> <font color="red">**🎯 Instructor Note**</font> The level of each LO comes from the LO bank. **Level 5 (Evaluate)**: learners compare a forecast with a baseline and defend a verdict. **Level 3 (Apply)**: learners write and run the code themselves today. **Level 2 (Understand)**: learners explain in their own words; no coding task.

| Topic | LO_ID | Learning objective | Level | Type |
|:-:|:--|:--|:-:|:-:|
| 1 | TS-001 | Describe a time series as trend, seasonality, cycle and noise components | 2 | Understand |
| 2 | TS-002 | Explain why time series data breaks the independence assumption behind a random train/test split | 2 | Understand |
| 3 | TS-027 | Split a time series into train and test sets preserving time order | 3 | Apply |
| 4 | FEAT-023 | Construct lag and rolling-window features from a time-indexed column | 3 | Apply |
| 5 | TS-022 | Build a seasonal-naive baseline forecast | 3 | Apply |
| 6 | TS-030 | Evaluate a forecast against a seasonal-naive baseline on held-out periods | 5 | Evaluate |

Not today's LOs, so mention only briefly: ARIMA and Prophet, stationarity tests, forecasting many days ahead in one go, and holiday effects.

---

## <font color='blue'>Agenda</font>

The lecture runs as six topics. Each topic ends with an **optional** quiz, which is not counted in the planned minutes; use it if time allows. The content below is planned for 104 minutes (about 87%). The remaining 16 minutes are buffer time, so planned content plus buffer makes the full 120 minutes.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | What is inside a time series? | Describe a time series as trend, seasonality, cycle and noise components | 12 |
| 2 | Why a random split cheats | Explain why time series data breaks the independence assumption behind a random train/test split | 12 |
| 3 | Split by date, not by luck | Split a time series into train and test sets preserving time order | 14 |
| 4 | Turn the past into features | Construct lag and rolling-window features from a time-indexed column | 20 |
| 5 | The forecast to beat: same day last week | Build a seasonal-naive baseline forecast | 14 |
| 6 | Did the model earn its place? | Evaluate a forecast against a seasonal-naive baseline on held-out periods | 20 |
| — | Closing: Outcome & Summary | | 12 |
| | **Planned content** | | **104** |
| — | Buffer: edge cases and doubts, picked by the IM | | 16 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: Topics 1 and 2 are level 2 and short: you run the code and learners explain. Topics 3 to 6 are hands-on. Learners repeat every step on a second column, `kankarbagh_orders`, and reach a **different verdict** from yours in Topic 6. Don't give that away early. The 16-minute buffer has no set content. Use it for edge cases and doubts you choose, as they come up during the session. If it isn't needed, finish with open doubts.

---

## <font color='blue'>Scenario</font>

The Patna food app needs to know how many riders to book each day. `data/patna_daily_orders.csv` holds one row per day from 1 June to 29 November 2026 (182 days): the whole city's orders, and the orders from one area, Kankarbagh.

| Today | Goal |
|:--|:--|
| The operations head books riders by feel: "Saturdays are busy" | A next-day forecast for the city, tested on 4 weeks it has never seen, with proof that it beats a simple rule |

> <font color="red">**🎯 Instructor Note**</font> This is a new, invented daily dataset. It isn't the 120-order file from Sessions 20 to 23, which has no dates. Outputs are from pandas 2.3 and scikit-learn 1.10. `LinearRegression` and MAE are the same as in Session 19.

---

## <font color='blue'>Problem Statement</font>

A teammate shuffles the 182 days, trains a model on 80% of them and reports a small error. In the first live week, the forecasts are clearly worse than reported.

> <font color='purple'>**How do we forecast tomorrow's orders, and test the forecast in a way that matches real life?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "Which will forecast better: a trained regression model, or simply repeating last week's number for the same day?" Options: The model, always / Last week's number, always / It depends on the data. Give learners 30 seconds. Reveal in the Closing (it depends; the model wins for the city and loses for Kankarbagh).

---

## <font color='blue'>What We Will Use</font>

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | `rolling(7)`, `groupby` on the weekday | See the trend and the weekly pattern apart |
| 2 | `train_test_split`, only to show the problem | A shuffled split trains on days that come after the test days |
| 3 | A cut-off date | Everything before it is training; everything from it on is test |
| 4 | `.shift()`, `.rolling().mean()` | Yesterday, last week and last week's average as columns |
| 5 | `.shift(7)` | Forecast = the same weekday last week |
| 6 | `LinearRegression`, `mean_absolute_error` | Same test days, two forecasts, one verdict |

> <font color='#b45309'>**Watch out for**</font>
> - Sort by date **before** any shift or rolling calculation. `shift(1)` means "the row above", not "the day before".
> - A rolling mean includes today unless you shift first. Today's orders are what we're trying to predict.
> - Never shuffle: not in the split, and not in cross-validation.
> - "MAE is 7.7" means little alone. Better or worse **than what**?

---

## <font color='blue'>How: From a Daily Table to a Defended Forecast</font>

```mermaid
flowchart LR
    A["Topic 1<br>Four components"] --> B["Topic 2<br>Random split leaks"]
    B --> C["Topic 3<br>Split by date"]
    C --> D["Topic 4<br>Lags and rolling mean"]
    D --> E["Topic 5<br>Seasonal-naive baseline"]
    E --> G["Topic 6<br>Model vs baseline"]
    G --> F["Closing<br>How many riders next week?"]
    style A fill:#fef3c7,stroke:#d97706
    style B fill:#fef3c7,stroke:#d97706
    style C fill:#dcfce7,stroke:#16a34a
    style D fill:#dcfce7,stroke:#16a34a
    style E fill:#dcfce7,stroke:#16a34a
    style G fill:#ede9fe,stroke:#7c3aed
    style F fill:#fee2e2,stroke:#dc2626
```

> <font color="red">**🎯 Instructor Note**</font> Amber is level 2 (explain only), green is level 3 (learners code it), and purple is level 5 (learners judge the forecast and defend the verdict).

---

## <font color='blue'>Topic 1: What is inside a time series?</font> `12 min`

> **TS-001 · Level 2.** Learners must be able to name trend, seasonality, cycle and noise with an example of each, and say how seasonality differs from a cycle.

> <font color='purple'>**"Orders are going up." Is that growth, a busy weekend, or just a lucky day?**</font>

> <font color="red">**🎯 Instructor Note**</font> Run this yourself; learners only watch and describe what they see.

**Predict before running: Which weekday will be the busiest?**

```python
import pandas as pd
import matplotlib.pyplot as plt

daily = pd.read_csv("data/patna_daily_orders.csv", parse_dates=["date"]).sort_values("date")
print(daily.shape, daily["date"].min().date(), "to", daily["date"].max().date())
print(daily.head(3))

plt.figure(figsize=(9, 4))
plt.plot(daily["date"], daily["orders"], color="#93c5fd", label="Daily orders")
plt.plot(daily["date"], daily["orders"].rolling(7, center=True).mean(), color="#1d4ed8", linewidth=2.5, label="7-day average")
plt.title("Patna: orders per day")
plt.ylabel("Orders")
plt.legend()
plt.show()
```

<p align="center"><img src="images/01_daily_orders.png" alt="Line chart of daily Patna orders from June to November 2026, zigzagging every week around a rising 7-day average" width="800"></p>

**Output**

```
(182, 3) 2026-06-01 to 2026-11-29
        date  orders  kankarbagh_orders
0 2026-06-01      94                 34
1 2026-06-02      83                 31
2 2026-06-03      78                 33
```

```python
order = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"]
by_day = daily.groupby(daily["date"].dt.day_name())["orders"].mean().reindex(order).round(0)
print(by_day.to_string())
```

**Output**

```
date
Monday       125.0
Tuesday      117.0
Wednesday    123.0
Thursday     132.0
Friday       146.0
Saturday     164.0
Sunday       160.0
```

#### <font color='#c2410c'>Code Explanation</font>

- **First block, line 4** `parse_dates` reads real dates, and `sort_values` puts them in order. Every later step depends on this.
- **First block, line 10** Averaging any 7 days in a row covers each weekday once, so the weekly zigzag cancels and the slow movement remains.
- **Second block, line 2** The average for each weekday shows the pattern that repeats every week.

### <font color='green'>Say it in two sentences</font>

| Component | Meaning | In our orders | Another example |
|:--|:--|:--|:--|
| **Trend** | The long-run direction | From about 106 a day in June to about 174 in November | A new shop's sales growing over a year |
| **Seasonality** | A pattern that repeats on a **fixed** calendar | Saturday and Sunday high, Tuesday low, every week | Ice-cream sales every summer |
| **Cycle** | Slow rises and falls with **no fixed length** | The gentle waves in the 7-day average | House prices over several years |
| **Noise** | What's left: unpredictable ups and downs | One Tuesday 11 orders above the last | A sudden office party |

> <font color='green'>**The explanation learners should be able to give**</font> A daily series is the sum of a long-run direction (trend), a pattern that repeats on a fixed calendar (seasonality), slow waves without a fixed length (cycle), and random leftovers (noise). Seasonality has a known period, such as 7 days, so I can say when it comes back; a cycle doesn't, so I can't.

> <font color="red">**🎯 Instructor Note**</font> Room check: name each one aloud and ask 2 or 3 learners which component it is. (1) School-bag sales jump every June: seasonality. (2) A shop's monthly sales double over three years: trend. (3) Car sales fall for two years, then recover over the next three: cycle. (4) Tea sales dip on one random Wednesday: noise. Push for the fixed calendar when they separate (1) from (3).

> <font color='#b45309'>**Common mistake**</font> Calling every repeating rise and fall "seasonal". If you can't say when it will come back, it's a cycle.

### <font color='purple'>Quiz 1 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Hotel bookings in Goa rise every December and fall every June. Which component is this?

**Options:**
- A) Trend
- B) Seasonality
- C) Cycle
- D) Noise

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: a trend is one long-run direction, not a yearly up and down.
- **B)** Correct: it repeats on a fixed calendar, every 12 months.
- **C)** Wrong: a cycle has no fixed length; this one returns every year.
- **D)** Wrong: noise can't be predicted; this can.

---

## <font color='blue'>Topic 2: Why a random split cheats</font> `12 min`

> **TS-002 · Level 2.** Learners must be able to explain what leaks in a shuffled split and in shuffled k-fold: information from the future enters training.

> <font color='purple'>**In Sessions 17 to 22 we always shuffled before splitting. Why is that wrong today?**</font>

> <font color="red">**🎯 Instructor Note**</font> Run this yourself; learners only watch.

**Predict before running: If we shuffle the days, how many test days will have a **later** day sitting in the training set?**

```python
from sklearn.model_selection import train_test_split

train_bad, test_bad = train_test_split(daily, test_size=0.2, random_state=42)
print("test days:", len(test_bad))
print("test days with a later day in training:", (test_bad["date"] < train_bad["date"].max()).sum())
next_day = test_bad["date"] + pd.Timedelta(days=1)
print("test days whose very next day is in training:", next_day.isin(train_bad["date"]).sum())
```

**Output**

```
test days: 37
test days with a later day in training: 37
test days whose very next day is in training: 27
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** The usual shuffled 80/20 split.
- **Line 5** Counts the test days that come before the last training day. For those days, the model has already seen the future.
- **Line 6–7** Checks the closest leak: is **tomorrow** in the training set?

> <font color='green'>**Result**</font> Every test day has later days in training. In real life, on 10 October we don't have the orders of 11 October. The shuffled test lets the model use them.

### <font color='green'>Say it in two sentences</font>

| Setup | What leaks | Why the score looks too good |
|:--|:--|:--|
| Shuffled train/test split | Days **after** the test day are in training | The model fills a gap between known days instead of forecasting |
| Shuffled k-fold (Session 22) | The same, in **every** fold | All 5 scores are too good, so the average is too |

> <font color='green'>**The explanation learners should be able to give**</font> A random split assumes rows are independent, so it doesn't matter which row goes where. Days aren't independent: today looks like yesterday and like the same day last week. If later days are in training, the model learns from the future, and the test score is better than real life will be.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners, "What exactly leaks when we shuffle?" The answer must say **future** information enters **training**. "The data gets mixed up" isn't enough. Then ask, "Does shuffled 5-fold fix it?" (No, it repeats the leak five times.)

> **Brief mention (1 min).** scikit-learn has `TimeSeriesSplit` for cross-validation that always trains on the past and tests on what follows.

### <font color='purple'>Quiz 2 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Why was a shuffled split fine for the cancelled-orders data but not here?

**Options:**
- A) The cancelled-orders data had fewer rows
- B) There, we treated each order as separate; here, neighbouring days carry information about each other
- C) Shuffling only works for classification
- D) Dates can't be shuffled in pandas

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: size isn't the reason.
- **B)** Correct: the independence assumption holds roughly for separate orders, but not for days in sequence.
- **C)** Wrong: we shuffled for regression in Session 19 as well.
- **D)** Wrong: they can, which is why the mistake is so easy to make.

---

## <font color='blue'>Topic 3: Split by date, not by luck</font> `14 min`

> **TS-027 · Level 3.** Every learner splits a dated table at a cut-off date and proves that no test-period date appears in training.

> <font color='purple'>**If we can't shuffle, how do we get a fair test? Copy real life: learn from the past, test on what came after.**</font>

### <font color='green'>Example: hold out the last four weeks</font>

**Predict before running: Our data ends on Sunday 29 November. Which date starts the last 28 days?**

```python
cutoff = pd.Timestamp("2026-11-02")
train = daily[daily["date"] < cutoff]
test = daily[daily["date"] >= cutoff]
print("train:", train["date"].min().date(), "to", train["date"].max().date(), len(train), "days")
print("test: ", test["date"].min().date(), "to", test["date"].max().date(), len(test), "days")
print("training ends before the test starts:", train["date"].max() < test["date"].min())
```

**Output**

```
train: 2026-06-01 to 2026-11-01 154 days
test:  2026-11-02 to 2026-11-29 28 days
training ends before the test starts: True
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** One **cut-off date** decides everything. It's written once, so train and test can't overlap.
- **Line 2** `<` for training and `>=` for test: 2 November goes to test only.
- **Line 6** The proof: the last training day comes before the first test day.

> <font color='green'>**Result**</font> 154 days to learn from, and 28 days (4 full weeks, so every weekday appears 4 times) to test on.

> <font color='#b45309'>**Common mistake**</font> Using `<=` in one line and `>=` in the other. The cut-off day then sits in both sets.

### <font color='green'>Student try</font> `5 min`

Your manager wants a **two-week** test instead. Choose the cut-off date, create `try_train` and `try_test`, print both date ranges and sizes, and prove that no test date is in training.

> <font color="red">**🎯 Instructor Note**</font> This checks TS-027: marked on no test-period date appearing in training. New names keep `train` and `test` safe. Solution:

```python
try_cutoff = pd.Timestamp("2026-11-16")
try_train = daily[daily["date"] < try_cutoff]
try_test = daily[daily["date"] >= try_cutoff]
print(try_train["date"].max().date(), len(try_train), "|", try_test["date"].min().date(), len(try_test))
print("dates in both:", try_test["date"].isin(try_train["date"]).sum())
```

**Output**

```
2026-11-15 168 | 2026-11-16 14
dates in both: 0
```

### <font color='purple'>Quiz 3 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** You have daily sales for all of 2026 and want to test a forecast on the last month. Which split is right?

**Options:**
- A) `train_test_split(df, test_size=31)`
- B) Train on January to November, test on December
- C) Train on December, test on January to November
- D) Every 12th day as test

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: it shuffles by default, so December days land in training.
- **B)** Correct: training ends before the test begins.
- **C)** Wrong: this predicts the past from the future.
- **D)** Wrong: every test day has later days in training.

---

## <font color='blue'>Topic 4: Turn the past into features</font> `20 min`

> **FEAT-023 · Level 3.** Every learner builds lag and rolling-mean columns on a sorted date column, with no present or future value inside any window.

> <font color='purple'>**`LinearRegression` needs columns of features. We have one column of orders. Where do the features come from?**</font>

### <font color='green'>Example: yesterday, last week, and the week's average</font>

**Predict before running: In the first row (1 June), what will "yesterday's orders" be?**

```python
feat = daily[["date", "orders"]].copy()
feat["lag_1"] = feat["orders"].shift(1)
feat["lag_7"] = feat["orders"].shift(7)
feat["lag_14"] = feat["orders"].shift(14)
feat["roll_7"] = feat["orders"].shift(1).rolling(7).mean().round(1)
print(feat.iloc[[0, 1, 7, 14, 15]])
```

**Output**

```
         date  orders  lag_1  lag_7  lag_14  roll_7
0  2026-06-01      94    NaN    NaN     NaN     NaN
1  2026-06-02      83   94.0    NaN     NaN     NaN
7  2026-06-08      80  128.0   94.0     NaN   101.4
14 2026-06-15     109  123.0   80.0    94.0   106.3
15 2026-06-16      95  109.0   94.0    83.0   110.4
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** `shift(1)` moves the column down one row, so each day sees **yesterday's** orders. That's a **lag feature**.
- **Line 3–4** The same weekday one and two weeks ago. These carry the weekly pattern.
- **Line 5** Read it from left to right: first shift by 1, **then** average 7 rows. The window ends yesterday, so today's orders are never inside it.
- **Line 6** The first rows have `NaN`: there is no history to look back on.

> <font color='green'>**Result**</font> Each row now says: "Here's what we knew by last night, and here's what happened today." That is a normal table for regression.

### <font color='green'>Extending it: check one window by hand</font>

> <font color="red">**🎯 Instructor Note**</font> Run this yourself. It shows the leak that a missing `shift` causes.

```python
row = 19  # Saturday 20 June
print("today's orders:", feat["orders"].iloc[row])
print("the 7 days before today:", feat["orders"].iloc[row - 7:row].tolist())
print("roll_7 with shift:   ", feat["roll_7"].iloc[row])
print("roll_7 without shift:", feat["orders"].rolling(7).mean().round(1).iloc[row])
```

**Output**

```
today's orders: 143
the 7 days before today: [141, 123, 109, 95, 91, 105, 112]
roll_7 with shift:    110.9
roll_7 without shift: 111.1
```

> <font color='green'>**Result**</font> With `shift(1)`, the average uses only the 7 days before today. Without it, this busy Saturday's own orders are part of the "feature", so the answer leaks into the question.

> <font color='#b45309'>**Common mistake**</font> Writing `rolling(7).mean()` without `shift(1)` first. The model looks better in testing and can't work in real life, because tonight's total isn't known this morning.

### <font color='green'>Student try</font> `8 min`

Build the same four features for `kankarbagh_orders` in a new table called `kfeat`, then drop the rows with missing values. Print how many rows are lost, and prove for one row that `roll_7` doesn't include that day.

> <font color="red">**🎯 Instructor Note**</font> This checks FEAT-023: marked on a sorted date column and on no future or same-day row inside any window. Solution:

```python
kfeat = daily[["date", "kankarbagh_orders"]].copy()
kfeat["lag_1"] = kfeat["kankarbagh_orders"].shift(1)
kfeat["lag_7"] = kfeat["kankarbagh_orders"].shift(7)
kfeat["lag_14"] = kfeat["kankarbagh_orders"].shift(14)
kfeat["roll_7"] = kfeat["kankarbagh_orders"].shift(1).rolling(7).mean()
before = len(kfeat)
kfeat = kfeat.dropna()
print("rows lost:", before - len(kfeat), " rows left:", len(kfeat))
day = pd.Timestamp("2026-06-20")
window = daily[(daily["date"] >= day - pd.Timedelta(days=7)) & (daily["date"] < day)]["kankarbagh_orders"]
print(round(window.mean(), 2), "=", round(kfeat.loc[kfeat["date"] == day, "roll_7"].iloc[0], 2))
```

**Output**

```
rows lost: 14  rows left: 168
40.29 = 40.29
```

> <font color="red">**🎯 Instructor Note**</font> Ask why exactly 14 rows are lost: the longest lag is 14, so the first 14 days have no value for it.

### <font color='purple'>Quiz 4 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Orders on Monday to Thursday are 10, 20, 30 and 40. What is `orders.shift(1).rolling(3).mean()` on Thursday?

**Options:**
- A) 30
- B) 20
- C) 25
- D) NaN

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: that's the average of 20, 30 and 40, which includes Thursday itself.
- **B)** Correct: after the shift, the window holds Monday, Tuesday and Wednesday: (10 + 20 + 30) / 3.
- **C)** Wrong: that averages all four days.
- **D)** Wrong: three past values are available by Thursday.

---

## <font color='blue'>Topic 5: The forecast to beat: same day last week</font> `14 min`

> **TS-022 · Level 3.** Every learner builds a forecast that repeats the value from one season ago, **before** fitting any model.

> <font color='purple'>**Before training anything: what would a sensible person guess for next Saturday? Probably last Saturday's number.**</font>

### <font color='green'>Example: the seasonal-naive forecast</font>

**Predict before running: Will "same as last week" be off by about 1, 10 or 50 orders a day?**

```python
from sklearn.metrics import mean_absolute_error

feat = feat.dropna()
train = feat[feat["date"] < cutoff]
test = feat[feat["date"] >= cutoff].copy()
test["naive"] = test["lag_7"]
naive_mae = mean_absolute_error(test["orders"], test["naive"])
print(len(train), "training days,", len(test), "test days")
print(test[["date", "orders", "naive"]].head(3).to_string(index=False))
print("seasonal-naive MAE:", round(naive_mae, 2))
```

**Output**

```
140 training days, 28 test days
      date  orders  naive
2026-11-02     161  158.0
2026-11-03     155  145.0
2026-11-04     159  154.0
seasonal-naive MAE: 9.68
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3–5** Drop the 14 rows without full history, then split at the **same** cut-off as in Topic 3.
- **Line 6** The **seasonal-naive** forecast: the value from one season (7 days) ago. There's nothing to train.
- **Line 7** MAE, from Session 19: on average, how many orders the forecast is off by.

> <font color='green'>**Result**</font> Repeating last week is off by about 10 orders a day, on days with around 174. That's the number any model has to beat.

> <font color='#b45309'>**Common mistake**</font> Building the model first and adding a baseline later, if at all. Without the baseline, nobody knows whether the model's error is good. Baseline first, always.

### <font color='green'>Student try</font> `5 min`

Build the seasonal-naive forecast for Kankarbagh on the same 28 test days and print its MAE. Name your tables `ktrain` and `ktest`. Don't train any model yet.

> <font color="red">**🎯 Instructor Note**</font> This checks TS-022: marked on the baseline predicting the value from one season ago, and on it running before any model is fitted. Solution:

```python
ktrain = kfeat[kfeat["date"] < cutoff]
ktest = kfeat[kfeat["date"] >= cutoff].copy()
ktest["naive"] = ktest["lag_7"]
k_naive_mae = mean_absolute_error(ktest["kankarbagh_orders"], ktest["naive"])
print("Kankarbagh seasonal-naive MAE:", round(k_naive_mae, 2))
```

**Output**

```
Kankarbagh seasonal-naive MAE: 6.18
```

### <font color='purple'>Quiz 5 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Monthly umbrella sales peak every July. What is the seasonal-naive forecast for July 2027?

**Options:**
- A) Sales in June 2027
- B) The average of all months
- C) Sales in July 2026
- D) Zero, until a model is trained

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: that's the last value, a plain naive forecast that misses the season.
- **B)** Wrong: this flattens the July peak.
- **C)** Correct: one full season (12 months) ago.
- **D)** Wrong: the baseline needs no model.

---

## <font color='blue'>Topic 6: Did the model earn its place?</font> `20 min`

> **TS-030 · Level 5.** Every learner measures the model and the baseline on the same held-out days and states the verdict **relative to the baseline**.

> <font color='purple'>**The baseline is off by about 10 orders a day. Does a trained model do better on the same 28 days?**</font>

### <font color='green'>Example: linear regression on the lag features</font>

**Predict before running: Will the model beat "same as last week"?**

```python
from sklearn.linear_model import LinearRegression

columns = ["lag_1", "lag_7", "lag_14", "roll_7"]
model = LinearRegression().fit(train[columns], train["orders"])
test["model"] = model.predict(test[columns])
model_mae = mean_absolute_error(test["orders"], test["model"])
print("seasonal-naive MAE:", round(naive_mae, 2))
print("model MAE:         ", round(model_mae, 2))
print("improvement:       ", f"{1 - model_mae / naive_mae:.0%}")
```

**Output**

```
seasonal-naive MAE: 9.68
model MAE:          7.68
improvement:        21%
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 4** The Session 19 model, trained only on days before 2 November.
- **Line 5** Each test day is forecast from what was known the night before. This is a **next-day** forecast.
- **Line 9** The verdict in one number: how much smaller the model's error is than the baseline's.

```python
plt.figure(figsize=(9, 4))
plt.plot(test["date"], test["orders"], color="#111827", marker="o", label="Actual")
plt.plot(test["date"], test["naive"], color="#f59e0b", linestyle="--", label="Seasonal naive")
plt.plot(test["date"], test["model"], color="#16a34a", label="Model")
plt.title("City orders: 4 held-out weeks")
plt.ylabel("Orders")
plt.ylim(140, 225)
plt.legend(loc="upper left", ncol=3)
plt.show()
```

<p align="center"><img src="images/02_forecast_vs_baseline.png" alt="Line chart of actual city orders over 28 held-out days with the seasonal-naive forecast and the model forecast following the weekly pattern" width="800"></p>

> <font color='green'>**Result**</font> On the same 28 unseen days, the model is off by 7.68 orders a day against 9.68 for the baseline: about 21% better. The city model has earned its place.

> <font color='#b45309'>**Common mistake**</font> Reporting only "our model's MAE is 7.68". The verdict must be relative: better or worse than the baseline, on the **same** days.

> **Brief mention (1 min).** To forecast a whole week ahead you wouldn't have yesterday's orders for day 5, so `lag_1` and `roll_7` couldn't be used as they are. Today's test is for next-day forecasts only.

### <font color='green'>Student try</font> `8 min`

Do the same for Kankarbagh with `ktrain` and `ktest`. Report both MAEs, and write a verdict of two sentences for the operations head: which forecast should Kankarbagh use, and what are your two numbers?

> <font color="red">**🎯 Instructor Note**</font> This checks TS-030: marked on the verdict being stated relative to the baseline, on the same held-out days. Solution:

```python
k_model = LinearRegression().fit(ktrain[columns], ktrain["kankarbagh_orders"])
ktest["model"] = k_model.predict(ktest[columns])
k_model_mae = mean_absolute_error(ktest["kankarbagh_orders"], ktest["model"])
print("seasonal-naive MAE:", round(k_naive_mae, 2))
print("model MAE:         ", round(k_model_mae, 2))
print("training average:", round(ktrain["kankarbagh_orders"].mean(), 1), " test average:", round(ktest["kankarbagh_orders"].mean(), 1))
print("model's average forecast:", round(ktest["model"].mean(), 1))
```

**Output**

```
seasonal-naive MAE: 6.18
model MAE:          7.35
training average: 40.3  test average: 50.3
model's average forecast: 43.6
```

> <font color="red">**🎯 Instructor Note**</font> Here the model **loses**. A strong verdict: "Use the same-day-last-week rule for Kankarbagh. On the 4 held-out weeks it was off by 6.18 orders a day, against 7.35 for the model." The last two lines show why: Kankarbagh's orders climbed in November to a level the model had never seen in training, and it kept forecasting too low. The naive rule catches up within a week. Reject "the model is better because it's machine learning", and reject a verdict with only one number.

### <font color='purple'>Quiz 6 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** A sales model has an MAE of 12 on the last 8 weeks. The seasonal-naive forecast has an MAE of 9 on the same weeks. What should you do?

**Options:**
- A) Ship the model; 12 is a low error
- B) Use the seasonal-naive forecast for now and look into why the model loses
- C) Test the model on the training weeks instead
- D) Shuffle the weeks and test again

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: low compared with what? The simple rule does better.
- **B)** Correct: on the same held-out weeks, the baseline is more accurate.
- **C)** Wrong: that only shows how well it remembers.
- **D)** Wrong: shuffling leaks the future and hides the problem.

---

## <font color='blue'>Closing: Outcome & Summary</font> `12 min`

Back to the problem: how do we forecast tomorrow's orders, and test the forecast in a way that matches real life? We answer it using each topic once.

> <font color='purple'>**1. What's in the data, and how do we test fairly? (Topics 1, 2 and 3)**</font>

A rising trend, a weekly pattern, slow waves and noise. Shuffling lets the future into training, so we hold out the last 28 days by date.

> <font color='purple'>**2. What does the model learn from? (Topic 4)**</font>

Only the past: yesterday, the same day one and two weeks ago, and the average of the last 7 days, shifted so today is never included.

> <font color='purple'>**3. Is the model worth using? (Topics 5 and 6)**</font>

For the city, yes. For Kankarbagh, not yet.

```python
verdict = pd.DataFrame({
    "naive_mae": [naive_mae, k_naive_mae],
    "model_mae": [model_mae, k_model_mae],
}, index=["City", "Kankarbagh"]).round(2)
verdict["use"] = ["model" if m < b else "same day last week" for m, b in zip(verdict["model_mae"], verdict["naive_mae"])]
print(verdict)
```

**Output**

```
            naive_mae  model_mae                 use
City             9.68       7.68               model
Kankarbagh       6.18       7.35  same day last week
```

### <font color='green'>Outcome</font>

| Series | Baseline error | Model error | Decision |
|:--|:-:|:-:|:--|
| City | 9.68 | 7.68 | Use the model: about 21% less error on 4 unseen weeks |
| Kankarbagh | 6.18 | 7.35 | Use "same day last week"; retrain when the model has seen the new level |

> <font color='green'>**Therefore,**</font> the operations head gets a forecast with proof, not a promise. For the city, the model is off by about 8 orders a day instead of 10. For Kankarbagh, the simple rule is safer. The test was honest because it used only days after the training period, and the verdict is clear because each forecast was measured against the same baseline.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll next to the Outcome table: "It depends on the data". Both answers appeared in one session. This closes Module 2: our models predict numbers and labels. From the next session, models read and write language.

### <font color='green'>Summary</font>

| Learning objective | Level | Takeaway |
|:--|:-:|:--|
| Components of a series (TS-001) | 2 | Trend, seasonality (fixed period), cycle (no fixed period), noise |
| Why random splits fail (TS-002) | 2 | Days aren't independent; shuffling puts the future in training |
| Split by time (TS-027) | 3 | One cut-off date: `<` for train, `>=` for test |
| Lag and rolling features (FEAT-023) | 3 | Sort, `shift(1)` first, then `rolling(7).mean()` |
| Seasonal-naive baseline (TS-022) | 3 | `shift(7)`: the same weekday last week, before any model |
| Judge against the baseline (TS-030) | 5 | Same held-out days, both errors, one relative verdict |
| **Practical value** | | Riders booked from a forecast that has proved it beats a simple rule |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
