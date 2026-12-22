# <font color='#1d4ed8'>Lecture Script: Bike-Share Rush Hour: Predicting Demand with a Neural Network</font>

---

## <font color='blue'>Topics and LO Levels</font>

> <font color="red">**🎯 Instructor Note**</font> Each learning objective has a Bloom's level. **Level 1 (Remember)**: you show it, one quick check in the room. **Level 2 (Understand)**: learners explain it; no coding task. **Level 3 (Apply)**: learners do it themselves. **Level 4 (Analyse)**: learners reason from evidence to a diagnosis. **Level 5 (Evaluate)**: learners make a decision and defend it with evidence. **Level 6 (Create)**: learners build something new end to end.

| Topic | LO_ID | Learning objective | Level | Type |
|:-:|:--|:--|:-:|:-:|
| 1 | BIKE-LO1 | Identify the target, the input features and the leakage columns in the hourly bike-share data | 1 | Remember |
| 1 | BIKE-LO2 | Explain how rentals depend on the hour and the type of day together, using the rentals-by-hour chart | 2 | Understand |
| 2 | BIKE-LO3 (FEAT-002, FEAT-010) | Prepare the data for a neural network: one-hot encode the time and weather categories and standardise the number columns with a scaler fitted on the training split only | 3 | Apply |
| 3 | BIKE-LO4 (DLFRAME-013, DLFRAME-026, MLEVAL-001) | Build and train a Keras regression network and calculate its test MAE and RMSE in bikes | 3 | Apply |
| 4 | BIKE-LO5 | Differentiate the neural network from the lazy-average guess and linear regression by comparing their errors and the demand patterns each can capture | 4 | Analyse |
| 5 | BIKE-LO6 | Justify why a neural network is the best of the three models for this problem, with two pieces of evidence and one honest cost | 5 | Evaluate |
| 6 | BIKE-LO7 | Produce a staffing plan for a station manager from the trained model for a given scenario | 6 | Create |

> <font color="red">**🎯 Instructor Note**</font> BIKE-LO1 to BIKE-LO7 are session objectives written for this extra TA session; they have no code in the LO bank yet. The codes in brackets are the existing LO-bank objectives each one practises. FEAT-002, FEAT-010 and MLEVAL-001 (RMSE in particular) were the gaps found in Module 2, so this session also closes them.

Not today's LOs, so mention only briefly: random forests as another model that can learn interactions, training-versus-validation curves and overfitting (next IM session), and time-based train/test splits.

---

## <font color='blue'>Agenda</font>

The session runs as six topics. Each topic ends with an **optional** quiz, which is not counted in the planned minutes; use it if time allows. The content below is planned for 100 minutes, including a 5-minute break. The remaining 20 minutes are buffer time, so planned content plus buffer makes the full 120 minutes.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Meet the riders and spot the cheating columns | Identify the target, inputs and leakage columns<br>Explain how hour and type of day work together | 14 |
| 2 | Get the data ready for a network | Prepare the data: one-hot encoding and scaling | 16 |
| 3 | Build and train the demand network | Build and train a Keras regression network; MAE and RMSE in bikes | 24 |
| — | Break | | 5 |
| 4 | Why the network wins | Differentiate the network from the lazy guess and linear regression | 16 |
| 5 | The verdict | Justify the choice of model with evidence and a cost | 8 |
| 6 | The station manager's plan | Produce a staffing plan from the model | 10 |
| — | Closing: Outcome & Summary | | 7 |
| | **Planned content** | | **100** |
| — | Buffer: doubts or extra activities, picked by the faculty | | 20 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: Topic 1 is mostly instructor-led on purpose (levels 1 and 2). Spend the minutes on Topics 3 and 4, where learners build the network and find out why it wins. The 20-minute buffer has no set content. Suggested uses: open doubts, a learning-rate race (0.1 vs 0.001), training on 2011 and testing on 2012, or a quick quiz. If it isn't needed, finish with open doubts.

---

## <font color='blue'>Scenario</font>

A city bike-share company runs stations across Washington DC. Every evening, its operations team moves bikes between stations by truck so that each station has enough bikes for the next day.

| Today | Goal |
|:--|:--|
| The team guesses from experience. Some stations run empty at 8 am while others sit full of unused bikes | A model that predicts how many bikes will be rented in any hour, so trucks can be planned the night before |

> <font color="red">**🎯 Instructor Note**</font> The data is the public UCI Bike Sharing dataset (Capital Bikeshare, Washington DC, 2011–2012, CC BY 4.0): 17,379 hours, one row per hour. It loads straight from the UCI website, so learners need no upload. Learners last built Keras networks for yes/no answers; today the network predicts a **number**.

---

## <font color='blue'>Problem Statement</font>

On a Monday last June, the station next to a big office block ran out of bikes by 8:15 am. Dozens of office workers walked away, and the company lost those rides.

> <font color='purple'>**Can we predict how many bikes people will rent in each hour, well enough to plan the morning rush?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "On an average working day, about how many bikes are rented across the city between 8 and 9 am?" Give learners 30 seconds to answer in chat. Reveal the real figure (477) in the Closing.

---

## <font color='blue'>What We Will Use</font>

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | `pandas`, `zipfile`, `urllib.request`, `matplotlib` | Load the data from the web and draw rentals by hour |
| 2 | `pd.get_dummies`, `train_test_split`, `StandardScaler` | Turn categories into 0/1 columns, hold back a test set, scale the numbers |
| 3 | `keras.Sequential`, `Dense`, `compile`, `fit`, `mean_absolute_error`, `mean_squared_error` | Build, train and score the demand network in bikes |
| 4 | `LinearRegression`, a lazy-average guess, `matplotlib` | Reference points to show what the network does better |
| 5 | The comparison table from Topic 4 | Make and defend the model decision |
| 6 | `model.predict` on new rows | Turn the model into a plan for the station |

> <font color='#b45309'>**Watch out for**</font>
> - `casual + registered = cnt` on every row. Keeping them gives the model the answer: that is **data leakage**.
> - The hour is a **category**, not an amount. Hour 17 is not "17 times" hour 1.
> - For a number target the output layer has **no sigmoid**. We use `softplus`, which never goes below zero, because rentals can't be negative.
> - MAE and RMSE are in **bikes**. Always say them as "off by about N bikes per hour".
> - New rows must go through exactly the same encoding and the same fitted scaler as the training data.

---

## <font color='blue'>How: Walking Through the Rush-Hour Model</font>

```mermaid
flowchart LR
    A["Topic 1<br>Meet the riders"] --> B["Topic 2<br>Get the data ready"]
    B --> C["Topic 3<br>Build and train"]
    C --> D["Topic 4<br>Why the network wins"]
    D --> E["Topic 5<br>The verdict"]
    E --> F["Topic 6<br>Station plan"]
    F --> G["Closing<br>Can we plan the rush?"]
    style A fill:#fef3c7,stroke:#d97706
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#dcfce7,stroke:#16a34a
    style D fill:#dbeafe,stroke:#2563eb
    style E fill:#ede9fe,stroke:#7c3aed
    style F fill:#dcfce7,stroke:#16a34a
    style G fill:#fee2e2,stroke:#dc2626
```

> <font color="red">**🎯 Instructor Note**</font> Amber is levels 1–2 (you show, learners explain). Green is levels 3 and 6 (learners build). Blue is level 4 (learners analyse evidence). Purple is level 5 (learners decide and defend). Red is the Closing.

---

## <font color='blue'>Topic 1: Meet the Riders and Spot the Cheating Columns</font> `14 min`

> **BIKE-LO1 · Level 1, BIKE-LO2 · Level 2.** By the end, every learner should be able to name the target and the two leakage columns, and say in two sentences why working days and weekends have different shapes.

> <font color='purple'>**Last time our network answered yes or no. What changes when the answer is a number, like "how many bikes"?**</font>

### <font color='green'>Example: load two years of rentals from the web</font>

**Predict before running: How many hours of data do two years give us?**

> <font color="red">**🎯 Instructor Note**</font> Run this yourself; learners run it in their own notebook too. Two years is about 17,500 hours; a few hours are missing from the records.

```python
import io, zipfile, urllib.request
import numpy as np
import pandas as pd
import matplotlib.pyplot as plt

URL = "https://archive.ics.uci.edu/static/public/275/bike+sharing+dataset.zip"
with urllib.request.urlopen(URL) as resp:
    zf = zipfile.ZipFile(io.BytesIO(resp.read()))
bikes = pd.read_csv(zf.open("hour.csv"))

print(bikes.shape)
print(bikes[["dteday", "hr", "workingday", "weathersit", "temp", "casual", "registered", "cnt"]].head(3))
```

**Output**

```
(17379, 17)
       dteday  hr  workingday  weathersit  temp  casual  registered  cnt
0  2011-01-01   0           0           1  0.24       3          13   16
1  2011-01-01   1           0           1  0.22       8          32   40
2  2011-01-01   2           0           1  0.22       5          27   32
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1–4** Load the libraries. `zipfile`, `io` and `urllib.request` come with Python.
- **Line 6–8** Download the zip from UCI into memory and open it; nothing is saved to disk.
- **Line 9** Reads `hour.csv`, one row per hour.
- **Line 11–12** Print the size and a few columns of the first three hours.

> <font color='green'>**Result**</font> 17,379 hours and 17 columns. Each row is one hour: its date, the hour, the type of day, the weather, and three counts of riders.

### <font color='green'>Extending it: rentals by hour, working days vs weekends</font>

> <font color='purple'>**When during the day do people rent the most bikes? Is it the same every day?**</font>

**Predict before running: Will working days and weekends have the same busiest hour?**

```python
by_hour = bikes.groupby(["workingday", "hr"])["cnt"].mean().unstack(0)
by_hour.columns = ["Weekend or holiday", "Working day"]
print(by_hour.loc[[3, 8, 12, 17, 23]].round(0))

by_hour.plot(figsize=(9, 4), marker="o", markersize=3)
plt.xlabel("Hour of the day"); plt.ylabel("Average bikes rented")
plt.title("Rentals by hour: working days vs weekends")
plt.xticks(range(0, 24, 2)); plt.grid(alpha=0.3); plt.show()
```

**Output**

```
    Weekend or holiday  Working day
hr                                 
3                 26.0          5.0
8                106.0        477.0
12               366.0        201.0
17               324.0        525.0
23                86.0         89.0
```

<p align="center"><img src="images/01_rentals_by_hour.png" alt="Line chart of average bikes rented per hour, with two sharp peaks at 8 am and 5 to 6 pm on working days and one wide afternoon hump on weekends" width="900"></p>

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Averages `cnt` for every hour, separately for working days and other days, and puts the two as columns.
- **Line 2** Gives the columns readable names.
- **Line 3** Prints five sample hours.
- **Line 5–8** Draws both lines on one chart.

> <font color='green'>**Result**</font> On working days the busiest hours are 8 am (477 bikes) and 5 pm (525), with a dip at midday (201). On weekends 8 am is quiet (106) and midday is busy (366). At 3 am almost nobody rides on either kind of day.

### <font color='green'>Say it in two sentences</font>

| Day type | Shape | Busiest time | Why |
|:--|:--|:--|:--|
| Working day | Two sharp peaks | 8 am and 5–6 pm | People ride to and from the office |
| Weekend or holiday | One wide hump | Around midday to 4 pm | People ride for leisure |

**The explanation learners should be able to give:** "The hour alone does not tell you the demand. 8 am is the busiest hour on a working day but a quiet hour on a weekend, so the hour and the type of day work **together**."

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners to explain the chart in their own words. Listen for "the effect of the hour depends on the day". This idea comes back in Topic 4, where it explains why the network wins.

### <font color='green'>Extending it: the cheating columns</font>

> <font color='purple'>**Look at `casual`, `registered` and `cnt` in the first rows. Notice anything?**</font>

```python
print("casual + registered == cnt on every row:", (bikes["casual"] + bikes["registered"] == bikes["cnt"]).all())

bikes = bikes.drop(columns=["instant", "dteday", "casual", "registered"])
print("Columns left:", list(bikes.columns))
```

**Output**

```
casual + registered == cnt on every row: True
Columns left: ['season', 'yr', 'mnth', 'hr', 'holiday', 'weekday', 'workingday', 'weathersit', 'temp', 'atemp', 'hum', 'windspeed', 'cnt']
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Checks that the two rider counts always add up to the target.
- **Line 3** Drops the row number, the date text and the two leakage columns.
- **Line 4** Lists the 13 columns that remain: 12 inputs and the target `cnt`.

> <font color='green'>**Result**</font> The two rider columns add up to `cnt` on every one of the 17,379 rows. A model that sees them just adds two numbers and looks perfect, but tomorrow morning nobody knows these counts in advance. Dropping them leaves 12 inputs and the target.

> <font color='#b45309'>**Common mistake**</font> Keeping every column "because more data is better". Always ask: *will I know this value before the hour happens?* If not, it is leakage.

> <font color="red">**🎯 Instructor Note**</font> One-line room check for BIKE-LO1: "Name the target and the two cheating columns." Expected: `cnt`; `casual` and `registered`.

### <font color='purple'>Quiz 1 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Why must `registered` be dropped before training?

**Options:**
- A) It has missing values
- B) It is part of the answer, and it is not known before the hour happens
- C) It is a text column that Keras cannot read
- D) It is always zero on weekends

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: the dataset has no missing values.
- **B)** Correct: `casual + registered = cnt`, so keeping it leaks the answer, and in real use it is only known after the hour.
- **C)** Wrong: it is a whole number, not text.
- **D)** Wrong: members ride every day, including weekends.

---

## <font color='blue'>Topic 2: Get the Data Ready for a Network</font> `16 min`

> **BIKE-LO3 · Level 3 (FEAT-002, FEAT-010).** By the end, every learner should have an encoded, scaled training set, with the column count and the scaled means shown.

> <font color='purple'>**The hour is stored as 0 to 23. Is hour 17 really "17 times" hour 1?**</font>

### <font color='green'>Example: one-hot encode the category columns</font>

**Predict before running: The hour has 24 values. How many columns will the data have after encoding all five category columns?**

> <font color="red">**🎯 Instructor Note**</font> Category columns: `season` (4), `mnth` (12), `hr` (24), `weekday` (7) and `weathersit` (4). Five columns are replaced by 51, so 13 − 5 + 51 = 59 columns, including the target.

```python
CATEGORICAL = ["season", "mnth", "hr", "weekday", "weathersit"]
NUMERIC = ["temp", "atemp", "hum", "windspeed"]

bikes_encoded = pd.get_dummies(bikes, columns=CATEGORICAL, dtype=int)
print("Columns before:", bikes.shape[1], "| after:", bikes_encoded.shape[1])
print([c for c in bikes_encoded.columns if c.startswith("hr_")][:6], "...")
```

**Output**

```
Columns before: 13 | after: 59
['hr_0', 'hr_1', 'hr_2', 'hr_3', 'hr_4', 'hr_5'] ...
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** The five columns whose numbers are labels, not amounts.
- **Line 2** The four weather measurements; they are real amounts.
- **Line 4** `get_dummies` gives each category its own 0/1 column.
- **Line 5–6** Show the new column count and the first few hour columns.

> <font color='green'>**Result**</font> The 5 category columns become 51 yes/no columns, so the table grows from 13 to 59 columns, as predicted. Hour 8 is now its own column, `hr_8`, with no fake order.

### <font color='green'>Extending it: split, then scale using the training rows only</font>

**Predict before running: After scaling, what will the average of `temp` be on the training rows?**

```python
from sklearn.model_selection import train_test_split
from sklearn.preprocessing import StandardScaler

X = bikes_encoded.drop(columns="cnt")
y = bikes_encoded["cnt"]
X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2, random_state=42)

scaler = StandardScaler()
X_train_s, X_test_s = X_train.copy(), X_test.copy()
X_train_s[NUMERIC] = scaler.fit_transform(X_train[NUMERIC])
X_test_s[NUMERIC] = scaler.transform(X_test[NUMERIC])

print("Train:", X_train_s.shape, "| Test:", X_test_s.shape)
print(X_train_s[NUMERIC].agg(["mean", "std"]).round(2) + 0.0)
```

**Output**

```
Train: (13903, 58) | Test: (3476, 58)
      temp  atemp  hum  windspeed
mean   0.0    0.0  0.0        0.0
std    1.0    1.0  1.0        1.0
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 4–5** Inputs are every column except `cnt`; the target is `cnt`.
- **Line 6** Holds back 20% of the hours as the test set (the exam).
- **Line 8–11** Learns the mean and spread from the **training** rows only, then applies the same scaling to both sets.
- **Line 13–14** Show the sizes and the scaled means and standard deviations.

> <font color='green'>**Result**</font> 13,903 hours for training and 3,476 for the test, with 58 inputs each. The four weather columns now have mean 0.0 and standard deviation 1.0 on the training rows; the 0/1 columns stay as they are.

> <font color='#b45309'>**Common mistake**</font> Calling `fit_transform` on the test set too. The test set must be scaled with what was learned from training, or the exam leaks into the lessons.

### <font color='green'>Student try</font> `5 min`

One-hot encode only the `weathersit` column of `bikes` into a new DataFrame called `weather_only`, and print its new column names. Then print how many training hours had heavy rain (`weathersit_4`).

> <font color="red">**🎯 Instructor Note**</font> This checks BIKE-LO3 (FEAT-002): one 0/1 column per category, with the original column gone. The heavy-rain count is a good talking point: with so few rainy-storm hours, the model can't learn much about them, so Topic 6 uses light rain. Solution:

```python
weather_only = pd.get_dummies(bikes[["weathersit"]], columns=["weathersit"], dtype=int)
print(list(weather_only.columns))
print("Heavy-rain hours in training:", int(X_train["weathersit_4"].sum()))
```

**Output**

```
['weathersit_1', 'weathersit_2', 'weathersit_3', 'weathersit_4']
Heavy-rain hours in training: 2
```

### <font color='purple'>Quiz 2 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Which line scales the test set correctly?

**Options:**
- A) `X_test_s[NUMERIC] = scaler.fit_transform(X_test[NUMERIC])`
- B) `X_test_s[NUMERIC] = scaler.transform(X_test[NUMERIC])`
- C) `X_test_s[NUMERIC] = StandardScaler().fit_transform(X_test[NUMERIC])`
- D) Scaling is not needed for the test set

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: this re-learns the mean and spread from the test set.
- **B)** Correct: it reuses what the scaler learned from training.
- **C)** Wrong: a brand-new scaler fitted on test data, the same leak as A.
- **D)** Wrong: the model expects the same scale it was trained on.

---

## <font color='blue'>Topic 3: Build and Train the Demand Network</font> `24 min`

> **BIKE-LO4 · Level 3 (DLFRAME-013, DLFRAME-026, MLEVAL-001).** By the end, every learner should have a trained network and its test MAE and RMSE stated in bikes.

> <font color='purple'>**Our heart model ended with a sigmoid that squeezes everything between 0 and 1. Can that work when the answer is 477 bikes?**</font>

### <font color='green'>Example: build the network</font>

**Predict before running: How many weights will the first layer have, with 58 inputs and 64 neurons?**

> <font color="red">**🎯 Instructor Note**</font> 58 × 64 + 64 = 3,776. The output uses `softplus`: a smooth curve that gives 0 for very negative inputs and grows like a straight line for positive ones, so the prediction can be any number of bikes but never below zero.

```python
import tensorflow as tf
from tensorflow import keras

tf.keras.utils.set_random_seed(42)
n_inputs = X_train_s.shape[1]

model = keras.Sequential([
    keras.Input(shape=(n_inputs,)),
    keras.layers.Dense(64, activation="relu", name="hidden_1"),
    keras.layers.Dense(32, activation="relu", name="hidden_2"),
    keras.layers.Dense(1, activation="softplus", name="bikes"),
])
model.compile(optimizer=keras.optimizers.Adam(learning_rate=0.001),
              loss="mse", metrics=["mae"])

print("Inputs:", n_inputs)
for layer in model.layers:
    print(f"{layer.name:<9} weights = {layer.count_params()}")
print("Total:", model.count_params())
```

**Output**

```
Inputs: 58
hidden_1  weights = 3776
hidden_2  weights = 2080
bikes     weights = 33
Total: 5889
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 4** Fixes the random start so everyone gets the same numbers.
- **Line 7–12** Stacks the layers: 58 inputs, 64 then 32 relu neurons, and one `softplus` output for the number of bikes.
- **Line 13–14** Mean squared error (`mse`) is the loss for numbers; mean absolute error (`mae`) is printed alongside because it is easy to read in bikes.
- **Line 16–19** Print the weights in each layer.

> <font color='green'>**Result**</font> 58 × 64 + 64 = 3,776 weights in the first layer, 2,080 in the second and 33 in the output: 5,889 in total.

### <font color='green'>Extending it: train and watch the error fall</font>

**Predict before running: After 30 epochs, will the network's average miss be closer to 150 bikes or 30 bikes?**

```python
history = model.fit(X_train_s.to_numpy("float32"), y_train.to_numpy("float32"),
                    epochs=30, batch_size=64, validation_split=0.2, verbose=0)

for epoch in [1, 10, 20, 30]:
    print(f"Epoch {epoch:>2}: MAE = {history.history['mae'][epoch - 1]:6.1f} bikes, "
          f"validation MAE = {history.history['val_mae'][epoch - 1]:6.1f} bikes")

plt.figure(figsize=(8, 3.6))
plt.plot(range(1, 31), history.history["mae"], label="training")
plt.plot(range(1, 31), history.history["val_mae"], label="validation")
plt.xlabel("Epoch"); plt.ylabel("Average miss (bikes)")
plt.title("The network's error falls as it trains"); plt.legend(); plt.grid(alpha=0.3); plt.show()
```

**Output**

```
Epoch  1: MAE =  164.7 bikes, validation MAE =  110.4 bikes
Epoch 10: MAE =   52.5 bikes, validation MAE =   53.1 bikes
Epoch 20: MAE =   35.5 bikes, validation MAE =   36.3 bikes
Epoch 30: MAE =   29.6 bikes, validation MAE =   31.1 bikes
```

<p align="center"><img src="images/02_training_mae.png" alt="Line chart of training and validation mean absolute error falling over 30 epochs" width="900"></p>

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1–2** Trains for 30 passes over the data, 64 hours at a time, keeping 20% of the training hours aside for validation.
- **Line 4–6** Print the average miss in bikes at four points.
- **Line 8–12** Plot both error curves.

> <font color='green'>**Result**</font> The average miss falls from 164.7 bikes in the first epoch to 29.6 bikes by epoch 30. The validation error (31.1) stays close to the training error, so the network is learning, not just memorising. Colab hardware can change the decimals slightly.

### <font color='green'>Extending it: the exam on hours it has never seen</font>

**Predict before running: Will RMSE be bigger or smaller than MAE?**

```python
from sklearn.metrics import mean_absolute_error, mean_squared_error

nn_pred = model.predict(X_test_s.to_numpy("float32"), verbose=0).ravel()
nn_mae = mean_absolute_error(y_test, nn_pred)
nn_rmse = mean_squared_error(y_test, nn_pred) ** 0.5

print(f"Test MAE:  {nn_mae:.1f} bikes")
print(f"Test RMSE: {nn_rmse:.1f} bikes")
print("Lowest prediction:", round(float(nn_pred.min()), 1))
```

**Output**

```
Test MAE:  30.6 bikes
Test RMSE: 47.8 bikes
Lowest prediction: 0.0
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** Predicts the bikes for every test hour.
- **Line 4** MAE: the average size of the miss, in bikes.
- **Line 5** RMSE: the square root of the average squared miss. Squaring punishes big misses, such as a badly predicted rush hour.
- **Line 9** Checks that no prediction is below zero.

> <font color='green'>**Result**</font> On 3,476 hours the network has never seen, it is off by about 31 bikes per hour on average (MAE 30.6). RMSE is larger (47.8) because a few hours are missed by a lot, and squaring makes those count more. No prediction is below zero, thanks to `softplus`.

> <font color='#b45309'>**Common mistake**</font> Ending a number-predicting network with `sigmoid`. Every prediction would be squeezed between 0 and 1 bike, and the loss would stay huge.

### <font color='green'>Student try</font> `6 min`

Build a smaller network called `small_model` with one hidden layer of 16 relu neurons and the same `softplus` output. Train it the same way (30 epochs, batch size 64, validation split 0.2, seed 42), and print its test MAE in bikes. Is it better or worse than the 64-32 network?

> <font color="red">**🎯 Instructor Note**</font> This checks BIKE-LO4: the learner builds, compiles, fits and reports MAE in bikes, using new variable names so `model` is untouched. Solution:

```python
tf.keras.utils.set_random_seed(42)
small_model = keras.Sequential([
    keras.Input(shape=(n_inputs,)),
    keras.layers.Dense(16, activation="relu"),
    keras.layers.Dense(1, activation="softplus"),
])
small_model.compile(optimizer=keras.optimizers.Adam(learning_rate=0.001), loss="mse", metrics=["mae"])
small_model.fit(X_train_s.to_numpy("float32"), y_train.to_numpy("float32"),
                epochs=30, batch_size=64, validation_split=0.2, verbose=0)
small_pred = small_model.predict(X_test_s.to_numpy("float32"), verbose=0).ravel()
print(f"Small network test MAE: {mean_absolute_error(y_test, small_pred):.1f} bikes")
```

**Output**

```
Small network test MAE: 63.2 bikes
```

> <font color="red">**🎯 Instructor Note**</font> The single-layer 16-neuron network misses by 63.2 bikes on average, about twice the 64-32 network's 30.6. With this much data and these patterns, a bigger network pays off.

### <font color='purple'>Quiz 3 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Our network's test MAE is about 31 bikes. What does that mean for the station team?

**Options:**
- A) The model is right 31% of the time
- B) On average, each hourly prediction is off by about 31 bikes
- C) Every prediction is off by exactly 31 bikes
- D) The model predicts 31 bikes for every hour

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: MAE is an error in bikes, not a percentage of correct answers.
- **B)** Correct: MAE is the average size of the miss, in the target's own unit.
- **C)** Wrong: some hours are off by more and some by less; MAE is the average.
- **D)** Wrong: that would be the lazy guess, not an error measure.

---

## <font color='blue'>Break</font> `5 min`

> <font color="red">**🎯 Instructor Note**</font> Before the break, ask: "Do you think a simple straight-line model could do just as well? Keep your guess." Answer it straight after the break.

---

## <font color='blue'>Topic 4: Why the Network Wins</font> `16 min`

> **BIKE-LO5 · Level 4.** By the end, every learner should be able to point at the evidence (overall error, rush-hour error, negative predictions and the weekday/weekend shapes) and say which demand pattern each model misses.

> <font color='purple'>**We built one model. How do we know a neural network was needed at all?**</font>

### <font color='green'>Example: two reference points in three lines</font>

**Predict before running: Which will have the bigger rush-hour error: the lazy guess or linear regression? And can linear regression predict negative bikes?**

> <font color="red">**🎯 Instructor Note**</font> Linear regression and the lazy average are not new models to teach; they are reference points learners already know from Module 2. Keep this quick and spend the time on reading the evidence.

```python
from sklearn.linear_model import LinearRegression

lazy_pred = np.full(len(y_test), y_train.mean())
lin_pred = LinearRegression().fit(X_train_s, y_train).predict(X_test_s)

rush = ((X_test["workingday"] == 1) & X_test[["hr_7", "hr_8", "hr_17", "hr_18"]].any(axis=1)).to_numpy()

def report(pred):
    return [round(mean_absolute_error(y_test, pred), 1),
            round(mean_squared_error(y_test, pred) ** 0.5, 1),
            round(mean_absolute_error(y_test[rush], pred[rush]), 1),
            int((pred < 0).sum())]

comparison = pd.DataFrame({"Lazy average": report(lazy_pred),
                           "Linear regression": report(lin_pred),
                           "Neural network": report(nn_pred)},
                          index=["MAE (bikes)", "RMSE (bikes)", "Rush-hour MAE (bikes)", "Negative predictions"], dtype=object)
print("Rush-hour test hours:", int(rush.sum()))
print(comparison)
```

**Output**

```
Rush-hour test hours: 402
                      Lazy average Linear regression Neural network
MAE (bikes)                  140.1              74.1           30.6
RMSE (bikes)                 178.0             100.4           47.8
Rush-hour MAE (bikes)        266.3             121.8           55.2
Negative predictions             0               319              0
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** The lazy guess: the training average for every hour.
- **Line 4** Linear regression on exactly the same prepared inputs.
- **Line 6** Marks the test hours that are 7–9 am or 5–7 pm on working days.
- **Line 8–12** For any set of predictions: MAE, RMSE, rush-hour MAE and the count of impossible negative predictions.
- **Line 14–19** Put the three side by side and print them.

> <font color='green'>**Result**</font> The lazy guess misses by 140 bikes on average and by 266 at rush hour. Linear regression halves that (74.1 overall), but it still misses rush hours by 121.8 bikes and predicts **negative** rentals for 319 test hours. The network cuts the overall error to 30.6 and the rush-hour error to 55.2, with no negative predictions.

### <font color='green'>Extending it: what shape does each model draw?</font>

> <font color='purple'>**Topic 1 showed two peaks on working days and one hump at weekends. Does each model reproduce that?**</font>

```python
shapes = pd.DataFrame({"hr": X_test[[f"hr_{h}" for h in range(24)]].to_numpy().argmax(axis=1),
                       "workingday": X_test["workingday"].to_numpy(),
                       "Actual": y_test.to_numpy(), "Linear regression": lin_pred, "Neural network": nn_pred})

fig, axes = plt.subplots(1, 2, figsize=(11, 3.8), sharey=True)
for ax, (flag, title) in zip(axes, [(1, "Working days"), (0, "Weekends and holidays")]):
    shapes[shapes["workingday"] == flag].groupby("hr")[["Actual", "Linear regression", "Neural network"]].mean().plot(ax=ax)
    ax.set_title(title); ax.set_xlabel("Hour"); ax.grid(alpha=0.3)
axes[0].set_ylabel("Average bikes (test hours)"); plt.tight_layout(); plt.show()

print(shapes[shapes["workingday"] == 0].groupby("hr")[["Actual", "Linear regression", "Neural network"]].mean().loc[[8, 14]].round(0))
```

**Output**

```
    Actual  Linear regression  Neural network
hr                                           
8     97.0              346.0           110.0
14   385.0              246.0           371.0
```

<p align="center"><img src="images/03_model_shapes.png" alt="Two line charts comparing actual and predicted rentals by hour; on working days and weekends the neural network follows the actual curve closely while linear regression draws the same two-peak shape on weekends too" width="900"></p>

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1–3** For each test hour, recovers the hour number from the one-hot columns and keeps the actual and both predictions.
- **Line 5–8** Draws the average by hour, one panel for working days and one for weekends.
- **Line 11** Prints the weekend averages at 8 am and 2 pm.

> <font color='green'>**Result**</font> On working days both models find the peaks, but linear regression flattens them. On weekends the difference is clear: at 8 am the real average is 97 bikes, the network says 110 and linear regression says 346. Linear regression draws the commuter peak on weekends too, because it adds the same 8 am effect every day. At 2 pm on weekends it is 139 bikes too low, while the network is within 14.

### <font color='green'>Say it as evidence</font>

| Pattern in the bike data | Linear regression | Neural network |
|:--|:--|:--|
| Hour and type of day work together | Adds the hour effect and the day effect separately, so every day gets the same shape | Hidden layers learn "this hour on this kind of day" by themselves |
| Rain hurts more at busy hours | Removes the same number of bikes at every hour | Can learn that the drop depends on the hour |
| Rentals can't be negative | Predicts negative bikes for some night hours | `softplus` output never goes below zero |

### <font color='green'>Student try</font> `5 min`

Calculate the MAE of linear regression and of the network for **weekend afternoons only** (`workingday == 0` and hours 12 to 16). Which model misses the weekend hump more, and in one line, why?

> <font color="red">**🎯 Instructor Note**</font> This checks BIKE-LO5: learners reason from evidence to a diagnosis. A strong answer: "Linear regression misses weekend afternoons by far more bikes, because it can only add one hour effect for all days, so it can't draw a different shape for weekends." Solution:

```python
weekend_pm = ((X_test["workingday"] == 0) & X_test[[f"hr_{h}" for h in range(12, 17)]].any(axis=1)).to_numpy()
print("Weekend-afternoon test hours:", int(weekend_pm.sum()))
print(f"Linear regression MAE: {mean_absolute_error(y_test[weekend_pm], lin_pred[weekend_pm]):.1f} bikes")
print(f"Neural network MAE:    {mean_absolute_error(y_test[weekend_pm], nn_pred[weekend_pm]):.1f} bikes")
```

**Output**

```
Weekend-afternoon test hours: 212
Linear regression MAE: 123.6 bikes
Neural network MAE:    58.2 bikes
```

> <font color="red">**🎯 Instructor Note**</font> Linear regression misses weekend afternoons by 123.6 bikes on average, more than twice the network's 58.2. Both find these hours harder than average, because leisure riding depends strongly on the weather.

### <font color='purple'>Quiz 4 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Why can't linear regression draw two peaks on working days and one hump on weekends, even with the hour one-hot encoded?

**Options:**
- A) It has too few rows to learn from
- B) It adds one fixed effect per hour for every day, so the hour's effect can't change with the type of day
- C) It can't read one-hot columns
- D) It always predicts the average

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: it has the same 13,903 training hours as the network.
- **B)** Correct: each input gets one weight, so "8 am" adds the same amount on a Monday and on a Sunday. Learning a different shape per day type needs interactions, which hidden layers provide.
- **C)** Wrong: one-hot columns are ordinary 0/1 numbers.
- **D)** Wrong: that is the lazy guess.

---

## <font color='blue'>Topic 5: The Verdict</font> `8 min`

> **BIKE-LO6 · Level 5.** By the end, every learner should have written a recommendation that names the model, gives two pieces of evidence and states one honest cost.

> <font color='purple'>**The operations head says: "Linear regression is simpler to explain. Why not just use that?" What do you answer?**</font>

### <font color='green'>Example: put the evidence next to the cost</font>

**Predict before running: How many times smaller is the network's rush-hour error than linear regression's?**

```python
lin_rush = comparison.loc["Rush-hour MAE (bikes)", "Linear regression"]
nn_rush = comparison.loc["Rush-hour MAE (bikes)", "Neural network"]
print(f"Rush-hour error: linear regression {lin_rush} vs network {nn_rush} bikes "
      f"({lin_rush / nn_rush:.1f} times smaller)")
print("Negative predictions: linear regression",
      comparison.loc["Negative predictions", "Linear regression"], "vs network",
      comparison.loc["Negative predictions", "Neural network"])
print("Network weights to train:", model.count_params(), "| linear regression weights:", n_inputs + 1)
```

**Output**

```
Rush-hour error: linear regression 121.8 vs network 55.2 bikes (2.2 times smaller)
Negative predictions: linear regression 319 vs network 0
Network weights to train: 5889 | linear regression weights: 59
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1–2** Read the rush-hour errors from the Topic 4 table.
- **Line 3–4** Show how many times smaller the network's rush-hour error is.
- **Line 5–7** Show the impossible negative predictions.
- **Line 8** The cost side: how many weights each model learns.

> <font color='green'>**Result**</font> The network's rush-hour error is 2.2 times smaller (55.2 vs 121.8 bikes), and it makes no impossible negative predictions, against 319 for linear regression. The cost: 5,889 weights to learn instead of 59, a few seconds more training, and no single weight per input that a manager can read.

### <font color='green'>Student try</font> `4 min`

Write a three-line recommendation to the operations head: the model you choose, **two** pieces of evidence from the tables above, and **one** honest cost of your choice.

> <font color="red">**🎯 Instructor Note**</font> This checks BIKE-LO6: a decision defended with evidence. Strong answer: "Use the neural network. It misses the morning rush by 55.2 bikes instead of 121.8, and it never predicts impossible negative rentals (linear regression made 319). The cost: 5,889 weights instead of 59, a little longer to train, and harder to explain line by line." Reject answers that only say "the network has better accuracy" (no numbers), that use training error as evidence, or that give no cost. Accept a fair challenge: "A random forest might also learn these patterns; we haven't tested it." That shows good judgement.

### <font color='purple'>Quiz 5 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** In the heart-disease lab, logistic regression beat the neural network. Here the network wins easily. What is the best explanation?

**Options:**
- A) Neural networks only work on bikes
- B) The heart data was small (about 300 rows) with doctor-chosen features; the bike data is large (about 17,000 rows) and full of interactions between hour, day and weather
- C) We trained the heart network for too few epochs
- D) Linear regression is always worse than logistic regression

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: networks work on any numeric data.
- **B)** Correct: networks pay off when there is enough data and the patterns combine in ways a straight line can't express.
- **C)** Wrong: more epochs would not fix a small, simple dataset.
- **D)** Wrong: they solve different tasks (numbers vs yes/no).

---

## <font color='blue'>Topic 6: The Station Manager's Plan</font> `10 min`

> **BIKE-LO7 · Level 6.** By the end, every learner should have turned the model into a plan: predicted bikes for a clear and a rainy Monday morning, the drop caused by rain, and a one-line recommendation.

> <font color='purple'>**It is Sunday evening. The trucks leave at 6 am. How many bikes should the team plan for at 8 am on Monday?**</font>

### <font color='green'>Example: a helper that predicts any hour</font>

**Predict before running: For a clear Monday in June at 8 am, will the model predict more or fewer bikes than the 477 average for that hour?**

> <font color="red">**🎯 Instructor Note**</font> In this dataset, June is season 2 for most days, `yr = 1` is 2012, and `temp` is scaled: °C = `temp` × 47 − 8, so 0.62 is about 21 °C. The new row goes through the **same** `get_dummies`, column order and fitted scaler as the training data.

```python
def predict_bikes(conditions):
    row = pd.DataFrame([conditions])
    row = pd.get_dummies(row, columns=CATEGORICAL, dtype=int).reindex(columns=X.columns, fill_value=0)
    row[NUMERIC] = scaler.transform(row[NUMERIC])
    return float(model.predict(row.to_numpy("float32"), verbose=0)[0, 0])

monday_clear = {"season": 2, "yr": 1, "mnth": 6, "hr": 8, "holiday": 0, "weekday": 1,
                "workingday": 1, "weathersit": 1, "temp": 0.62, "atemp": 0.59,
                "hum": 0.55, "windspeed": 0.19}
print(f"Monday 8 am, clear: {predict_bikes(monday_clear):.0f} bikes")
```

**Output**

```
Monday 8 am, clear: 644 bikes
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** Turns the conditions into a one-row table.
- **Line 3** One-hot encodes it and adds any missing 0/1 columns, in the training column order.
- **Line 4** Scales the weather numbers with the scaler fitted on training data.
- **Line 5** Returns the predicted bikes.
- **Line 7–10** A clear, mild Monday in June 2012 at 8 am.

> <font color='green'>**Result**</font> The model predicts 644 bikes, well above the 477 average for 8 am on working days, because June 2012 was a busy, mild month. For reference, the real counts on June 2012 working-day mornings at 8 am were mostly between 600 and 720.

### <font color='green'>Student try</font> `6 min`

Create the station plan. Copy `monday_clear` into `monday_rain` with light rain (`weathersit` 3, `hum` 0.94, `temp` 0.56, `atemp` 0.53), and into `saturday_clear` with `weekday` 6 and `workingday` 0. Predict all three, calculate how many fewer bikes the rain brings, and write a one-line plan for the truck team.

> <font color="red">**🎯 Instructor Note**</font> This checks BIKE-LO7. Acceptance check: three predictions, the rain drop in bikes and as a percentage, and a plan stated in bikes (for example "stock about N bikes; if rain is forecast, move about M of them to the next station"). Light rain is used instead of heavy rain on purpose: heavy rain appears in only 3 of the 17,379 hours, too few to learn from. Solution:

```python
monday_rain = {**monday_clear, "weathersit": 3, "hum": 0.94, "temp": 0.56, "atemp": 0.53}
saturday_clear = {**monday_clear, "weekday": 6, "workingday": 0}

plan = {name: round(predict_bikes(c)) for name, c in
        [("Monday 8 am, clear", monday_clear), ("Monday 8 am, light rain", monday_rain),
         ("Saturday 8 am, clear", saturday_clear)]}
for name, bikes_needed in plan.items():
    print(f"{name:<24} {bikes_needed:>4} bikes")
drop = plan["Monday 8 am, clear"] - plan["Monday 8 am, light rain"]
print(f"Rain cuts demand by {drop} bikes ({drop / plan['Monday 8 am, clear']:.0%})")
```

**Output**

```
Monday 8 am, clear        644 bikes
Monday 8 am, light rain   439 bikes
Saturday 8 am, clear      259 bikes
Rain cuts demand by 205 bikes (32%)
```

> <font color="red">**🎯 Instructor Note**</font> Clear Monday: 644 bikes. Light rain: 439, a drop of 205 bikes (32%). Clear Saturday: 259. Example plan: "Stock about 650 bikes for Monday 8 am. If light rain is forecast, plan for about 450 and move the other 200 to busier stations."

### <font color='purple'>Quiz 6 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Why does `predict_bikes` call `scaler.transform` and not `scaler.fit_transform`?

**Options:**
- A) `fit_transform` does not work on one row
- B) The new row must be scaled with the mean and spread learned from training data
- C) `transform` is faster
- D) There is no difference

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: it runs, but it would learn a new mean from a single row, which is meaningless.
- **B)** Correct: the model only understands inputs scaled the way it was trained.
- **C)** Wrong: speed is not the reason.
- **D)** Wrong: refitting changes every scaled value.

---

## <font color='blue'>Closing: Outcome & Summary</font> `7 min`

Back to the problem: can we predict the hourly demand well enough to plan the morning rush? We answer it using each topic once.

> <font color='purple'>**1. What does the data say about demand?**</font>

Demand depends on the hour **and** the type of day together: two commuter peaks on working days, one leisure hump at weekends. `casual` and `registered` had to go, because they leak the answer.

> <font color='purple'>**2. How good is the network, in bikes?**</font>

```python
print(f"Neural network on {len(y_test)} unseen hours: MAE {nn_mae:.1f} bikes, RMSE {nn_rmse:.1f} bikes")
print(comparison.loc[["MAE (bikes)", "Rush-hour MAE (bikes)", "Negative predictions"]])
```

**Output**

```
Neural network on 3476 unseen hours: MAE 30.6 bikes, RMSE 47.8 bikes
                      Lazy average Linear regression Neural network
MAE (bikes)                  140.1              74.1           30.6
Rush-hour MAE (bikes)        266.3             121.8           55.2
Negative predictions             0               319              0
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Restates the network's test errors from Topic 3.
- **Line 2** Restates the three key rows of the Topic 4 comparison.

### <font color='green'>Outcome</font>

| | Lazy average | Linear regression | Neural network |
|:--|:-:|:-:|:-:|
| Average miss, MAE (bikes) | 140.1 | 74.1 | **30.6** |
| Big-miss measure, RMSE (bikes) | 178.0 | 100.4 | **47.8** |
| Rush-hour miss (bikes) | 266.3 | 121.8 | **55.2** |
| Negative predictions | 0 | 319 | **0** |
| Weekend 8 am average (actual 97) | 191 (always the training average) | 346 | **110** |
| Weights learned | 1 | 59 | 5,889 |

> <font color='green'>**Therefore,**</font> the neural network is the model to plan the morning rush with. It misses a typical hour by about 31 bikes and the rush hour by about 55, less than half of linear regression's errors, and it never predicts impossible negative rentals. Its cost is more weights and less explainability, a fair price here because the station team cares about bikes on the street, not about reading coefficients. A random forest would be a fair next challenger to test.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll: on an average working day, **477** bikes are rented between 8 and 9 am (from the Topic 1 table). Compare it with learners' guesses and with the model's Monday prediction from Topic 6.

### <font color='green'>Summary</font>

| Learning objective | Level | Takeaway |
|:--|:-:|:--|
| Identify target and leakage (BIKE-LO1) | 1 | `cnt` is the target; `casual` and `registered` add up to it, so they are leakage |
| Hour and day work together (BIKE-LO2) | 2 | Working days have two commuter peaks, weekends one leisure hump |
| Prepare the data (BIKE-LO3; FEAT-002, FEAT-010) | 3 | One-hot the 5 category columns (13 → 59 columns); scale with a scaler fitted on training rows only |
| Build and train the network (BIKE-LO4; DLFRAME-013, DLFRAME-026, MLEVAL-001) | 3 | 64 → 32 → 1 `softplus`, `mse` loss; report MAE and RMSE in bikes |
| Differentiate the models (BIKE-LO5) | 4 | Linear regression gives every day the same shape and predicts negative bikes; the network learns the interactions |
| Justify the network (BIKE-LO6) | 5 | Two numbers of evidence plus one honest cost; "best" means best of the models we tested |
| Produce a station plan (BIKE-LO7) | 6 | New rows go through the same encoding and scaler; turn predictions into bikes on the truck |
| **Practical value** | | A model is useful when its error is small in the business's own unit (bikes at rush hour) and it can be turned into tomorrow's plan |

**Path forward:** Next session is **Training and Evaluating a Deep Learning Model**. Our training and validation errors were close today, but that is not always true. Next time you will read these curves properly, spot overfitting and fix it with dropout.

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
