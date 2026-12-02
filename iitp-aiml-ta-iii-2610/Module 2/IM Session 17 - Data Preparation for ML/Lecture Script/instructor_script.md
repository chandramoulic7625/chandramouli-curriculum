# Instructor Reference: Session 9.1 — Data Preparation for ML

Duration: 85 min teaching + 2 × 5-min breaks + 25 min final block (Common Mistakes 10 + Recap 15) = 120 min
Domain: Coding | Tools: Google Colab, pandas, scikit-learn | Prior: ML Workflow, Framing & Baselines | Next: Feature Engineering & Class Imbalance | Visual load: Medium

**Goal:** Turn a raw, messy orders file into clean, numeric, leak-free model inputs — deciding drop vs impute, removing duplicates correctly, one-hot encoding categories, standardising numbers — and lock every step into one scikit-learn Pipeline.

**Student profile:** A learner who has framed an ML task, split data three ways and beaten a mean baseline with a small `SimpleImputer` + `LinearRegression` pipeline, but has not yet dealt with duplicates, text categories or feature scales.

**Key outcome:** Each learner builds a `ColumnTransformer` + `Pipeline` that imputes, scales and one-hot encodes the Patna orders, fits it on the training split only, and compares its MAE with a baseline.

| LO_ID | Learning Outcome | Segment |
|---|---|---|
| ETL-013 | Select between dropping and imputing missing values, justifying by missingness share and mechanism | 1 |
| ETL-018 | Remove duplicate records keyed on a subset of columns, keeping a stated record | 2 |
| FEAT-002 | Encode a nominal categorical column using one-hot encoding | 3 |
| FEAT-010 | Apply standardisation to numeric features | 4 |
| MLFOUND-020 | Explain how fitting a scaler before splitting leaks test information into training | 4 |
| MLFOUND-028 | Build a scikit-learn Pipeline chaining preprocessing steps to an estimator | 5 |

| Block | Minutes | Running total |
|---|---|---|
| Segment 1 — Missing values: drop or impute? | 17 | 17 |
| Segment 2 — Duplicates keyed on a subset | 17 | 34 |
| Break 1 | 5 | 39 |
| Segment 3 — One-hot encoding | 17 | 56 |
| Segment 4 — Standardisation and the leakage guard | 17 | 73 |
| Break 2 | 5 | 78 |
| Segment 5 — One Pipeline for every step | 17 | 95 |
| Segment 6 — Common Mistakes | 10 | 105 |
| Segment 7 — Session Recap and Quiz | 15 | 120 |

**Dataset:** `data/patna_orders_ml.csv` — the same invented Masai FoodFinder Sandbox orders used in Sessions 13–16 (120 Patna-area orders, same order IDs, restaurants, cuisines, cities, values and delivery times), extended for Module 2 with `customer_id`, `order_time`, `delivery_area`, `item_count`, `discount_amount`, `tip_amount`, `is_cancelled` and `refund_amount`. The raw file has **126 rows**: 6 orders were re-sent by the app, and 12 orders were cancelled. All outputs below were produced by running this exact code (pandas 3.x, scikit-learn 1.9).

All code runs top to bottom in **one Colab notebook**; upload the CSV into a `data/` folder in the Colab file pane first.

---

## SEGMENT 1 — Missing Values: Drop or Impute? `(17 min)`

> Instructor note: In "ML Workflow, Framing & Baselines" learners used `SimpleImputer(strategy="mean")` inside a Pipeline. Reference it; today the question is *whether* to impute at all.

**Hook-in** `(30 sec)`
"Last session, `SimpleImputer` quietly filled 14 missing ratings with the mean, and we moved on. But should we always fill a gap? What if 74% of a column is empty — or the gaps all sit on one kind of order?"

**Concept** `(4 min)`
A class register with blank attendance boxes: if one or two boxes are blank at random, you'd fill them with the student's usual pattern. If an entire column is blank because that day was a holiday, filling it would invent attendance that never happened — you'd drop that column instead.

**Handling missing values means deciding, per column, to drop or impute based on two facts: the missingness share (what % is empty) and the mechanism (are values missing at random, or systematically — because of something about those rows).**

Why it matters: imputing a mostly-empty column invents data; imputing a systematic gap hides a real pattern; dropping rows carelessly shrinks your training set.

| Situation | Typical decision |
|---|---|
| Small share (< ~20%), missing looks random | Impute (median for skewed numbers, mean for symmetric) |
| Very large share (> ~60%) | Drop the column |
| Missing for a reason tied to the rows | Understand it first — it may define which rows belong in the model |

**Visual** `(visual only, no extra time)`

```mermaid
flowchart TD
  C["Column with gaps"] --> S{"What share<br/>is missing?"}
  S -- "very large (e.g. 74%)" --> D["Drop the column"]
  S -- "small to moderate" --> M{"Why is it missing?<br/>(mechanism)"}
  M -- "at random" --> I["Impute (median / mean)"]
  M -- "systematic" --> U["Investigate: filter rows,<br/>or keep a 'was missing' signal"]
```

> **Say while pointing:** "Share first at the top diamond, then mechanism at the second diamond — never jump straight to the impute box."

**Implementation / Demonstration** `(7 min)`

Step 1 — measure the share:

```python
import pandas as pd
df = pd.read_csv("data/patna_orders_ml.csv")
print(df.shape)
missing = df.isna().mean().mul(100).round(1)
print(missing[missing > 0])
```

Expected:
```
(126, 15)
rating        23.0
tip_amount    73.8
dtype: float64
```

Step 2 — check the mechanism for `rating`:

```python
print(df.groupby("is_cancelled")["rating"].apply(lambda s: s.isna().mean()).round(2))
```

Expected:
```
is_cancelled
0    0.15
1    1.00
Name: rating, dtype: float64
```

Read it aloud: every cancelled order (1) has no rating — systematic, because you can't rate food you never received. Among delivered orders (0), 15% are missing with no obvious reason — closer to random.

Step 3 — decide:

```python
df = df.drop(columns=["tip_amount"])
print(df.shape)
```

Expected:
```
(126, 14)
```

Decision summary to say aloud:
- `tip_amount`: 73.8% missing → **drop the column**; imputing would invent three-quarters of it.
- `rating`: the cancelled-order gaps are systematic → for today's delivery-time model we'll use **delivered orders only**; the remaining random gaps get **median imputation** inside the Pipeline in Segment 5.

**Key point**
**Decide drop vs impute from the share and the reason — a mostly-empty column gets dropped, a small random gap gets imputed, a systematic gap gets investigated.**

**Room check** `(30 sec)`
> **Ask:** "Why would imputing the mean rating for cancelled orders be misleading?"
> **Answer:** Those orders were never delivered, so no rating could exist; filling them with an average invents customer satisfaction for food that never arrived and hides the cancellation pattern.

**Student try** `(3 min)`
On the raw 126-row file (re-read it), print the % of missing `rating` values among **delivered** orders only (`is_cancelled == 0`), rounded to 1 decimal.
Success: Your cell prints `14.9` (17 of 114 delivered rows).

---

## SEGMENT 2 — Duplicates Keyed on a Subset of Columns `(17 min)`

**Hook-in** `(30 sec)`
"Segment 1 counted 126 rows — but the platform says 120 orders were placed. Six extra rows are hiding. Let's ask pandas to find duplicates and see why the obvious check says zero."

**Concept** `(4 min)`
A wedding RSVP list where a guest replied twice — once in a hurry with no meal choice, once later with "veg". The two replies aren't identical, but they're the same guest. You match on the guest's name, not the whole reply, and keep the latest one.

**De-duplication keyed on a subset means treating rows as duplicates when they match on the columns that identify a record (here `order_id`), then explicitly choosing which copy to keep (`keep="first"` or `keep="last"`).**

Why it matters: duplicate rows double-count orders, bias averages and can put the same record in both training and test sets — a quiet form of leakage.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  A["ORD1001 · 13:15 · rating NaN<br/>(first send)"] --> K{"Same order_id?"}
  B["ORD1001 · 13:15 · rating 4.8<br/>(re-send)"] --> K
  K -- "yes → keep='last'" --> R["ORD1001 · rating 4.8"]
```

> **Say while pointing:** "The two rows on the left differ in one column, so a whole-row check misses them — matching only on order_id catches them, and `keep` decides which survives."

**Implementation / Demonstration** `(7 min)`

```python
print("exact duplicate rows:", df.duplicated().sum())
print("repeated order_id:", df.duplicated(subset=["order_id"]).sum())
print(df[df["order_id"] == "ORD1001"][["order_id", "order_time", "rating"]])
```

Expected:
```
exact duplicate rows: 0
repeated order_id: 6
  order_id        order_time  rating
0  ORD1001  2026-10-01 13:15     NaN
1  ORD1001  2026-10-01 13:15     4.8
```

Explain: the app synced the order first, then re-sent it after the customer rated — so the later copy is more complete. The rule we state: **keep the last record per `order_id`**.

```python
df = df.drop_duplicates(subset=["order_id"], keep="last").reset_index(drop=True)
print(df.shape)
print("rating missing:", df["rating"].isna().sum())
print(df[df["order_id"] == "ORD1001"][["order_id", "rating"]])
```

Expected:
```
(120, 14)
rating missing: 23
  order_id  rating
0  ORD1001     4.8
```

120 rows — matching the platform's order count. 23 missing ratings remain: 12 from cancelled orders plus 11 among the 108 delivered orders.

**Key point**
**Decide what makes a record unique, de-duplicate on those columns, and state which copy you keep and why.**

**Room check** `(30 sec)`
> **Ask:** "Why did `df.duplicated()` return 0 when 6 orders were clearly repeated?"
> **Answer:** It compares every column; the copies differ in `rating`, so they aren't identical rows. You need `subset=["order_id"]`.

**Student try** `(3 min)`
Re-read the raw file, drop `tip_amount`, and de-duplicate on `order_id` with `keep="first"` instead. Print the shape and ORD1001's rating.
Success: You get `(120, 14)` and ORD1001's rating is `NaN` — same row count, but you kept the less complete copy, which is why the keep rule must be stated.

---

## Break 1 `(5 min)`

Re-entry hook: "Our rows are now clean — but `city` says 'Patna' and `cuisine` says 'Tibetan'. `LinearRegression` only does arithmetic. After the break: turning words into numbers without inventing an order that doesn't exist."

---

## SEGMENT 3 — One-Hot Encoding Nominal Categories `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 2 we ended with 120 clean rows. Try fitting `LinearRegression` on the `city` column and you'll get an error — it can't multiply 'Danapur' by a coefficient. Why not just number the cities 1, 2, 3?"

**Concept** `(4 min)`
A light-switch panel in a hall: one switch per room. Kitchen ON means the kitchen light is on; the switches don't rank rooms — kitchen isn't "bigger" than bedroom. Numbering cities 1, 2, 3 would tell the model Bailey Road is "three times" Danapur, which is meaningless.

**One-hot encoding converts a nominal categorical column (categories with no natural order) into one 0/1 column per category, where exactly one column is 1 for each row.**

Why it matters: linear models treat numbers as quantities; one-hot encoding lets them learn a separate effect per category without inventing a fake order.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  C["city = 'Danapur'"] --> O["city_Bailey Road = 0<br/>city_Danapur = 1<br/>city_Patna = 0"]
```

> **Say while pointing:** "One text value on the left becomes three switches on the right — exactly one is on."

**Implementation / Demonstration** `(7 min)`

Example 1 — see it with pandas:

```python
print(df["city"].unique())
city_dummies = pd.get_dummies(df["city"], prefix="city", dtype=int)
print(pd.concat([df["city"], city_dummies], axis=1).head(4))
```

Expected:
```
<StringArray>
['Danapur', 'Patna', 'Bailey Road']
Length: 3, dtype: str
      city  city_Bailey Road  city_Danapur  city_Patna
0  Danapur                 0             1           0
1    Patna                 0             0           1
2    Patna                 0             0           1
3    Patna                 0             0           1
```

Example 2 — the model-ready version with scikit-learn, which *remembers* the categories it learned:

```python
from sklearn.preprocessing import OneHotEncoder
enc = OneHotEncoder(handle_unknown="ignore", sparse_output=False)
enc.fit(df[["cuisine"]])
print(enc.get_feature_names_out())
print(enc.transform(pd.DataFrame({"cuisine": ["Tibetan", "Mexican"]})))
```

Expected:
```
['cuisine_Biryani' 'cuisine_Chinese' 'cuisine_Desserts' 'cuisine_Healthy'
 'cuisine_Italian' 'cuisine_North Indian' 'cuisine_South Indian'
 'cuisine_Tibetan']
[[0. 0. 0. 0. 0. 0. 0. 1.]
 [0. 0. 0. 0. 0. 0. 0. 0.]]
```

Point out: "Mexican" never appeared in training, so with `handle_unknown="ignore"` it becomes all zeros instead of crashing — this is why we use `OneHotEncoder` (fit once, reused at prediction time) rather than `get_dummies` inside a model.

**Key point**
**Nominal categories get one 0/1 column each — never arbitrary numbers that pretend one category is bigger than another.**

**Room check** `(30 sec)`
> **Ask:** "`cuisine` has 8 categories. How many columns does one-hot encoding create for it?"
> **Answer:** 8 — one per category, as `get_feature_names_out()` showed.

**Student try** `(3 min)`
One-hot encode `cuisine` with `pd.get_dummies(..., prefix="cuisine", dtype=int)`. Print the number of new columns and which column is 1 for row 0.
Success: `8` columns, and row 0 (a South Indian order) has `cuisine_South Indian` = 1.

---

## SEGMENT 4 — Standardisation, and Why the Scaler Must Fit on Train Only `(17 min)`

**Hook-in** `(30 sec)`
"Our numeric columns live on wildly different scales: `order_value` runs from ₹120 to ₹4,600, while `item_count` is 1 to 12. Before scaling them, one rule from last session's three-way split matters more than the scaling itself."

**Concept** `(4 min)`
Part A — Converting marks from different exams (out of 50, out of 200) into "how far above or below the class average, in typical-spread units" lets you compare them fairly. That's standardisation.

**Standardisation rescales a numeric feature to `z = (x − mean) ÷ standard deviation`, so it has mean 0 and standard deviation 1, putting features on a comparable scale.**

Part B — Now imagine the teacher computes "the class average" *including the final-exam paper of a student who hasn't sat it yet*. Their score has leaked into the numbers everyone is judged against.

**Data leakage from preprocessing happens when a scaler (or imputer, or encoder) is fitted on the full dataset before splitting — its mean and standard deviation then include test rows, so the training data carries information the model should never see.**

Why it matters: leakage makes test scores look better than reality; the fix is to split first and fit every preprocessing step on the training split only.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  subgraph Wrong["Leaky"]
    A1["All 120 rows"] --> F1["scaler.fit()"] --> S1["then split"]
  end
  subgraph Right["Safe"]
    A2["All 120 rows"] --> S2["split first"] --> F2["scaler.fit(train only)"] --> T2["transform test with<br/>train's mean & std"]
  end
```

> **Say while pointing:** "Same three boxes, different order — in the top row the test rows are inside `fit`, in the bottom row they never touch it."

**Implementation / Demonstration** `(7 min)`

Example 1 — standardise and check the result:

```python
from sklearn.preprocessing import StandardScaler
num = df[["order_value", "item_count"]]
print(num.describe().loc[["mean", "std"]].round(1))
scaler = StandardScaler()
scaled = scaler.fit_transform(num)
print(pd.DataFrame(scaled, columns=num.columns).head(3).round(2))
print(scaled.mean(axis=0).round(2), scaled.std(axis=0).round(2))
```

Expected:
```
      order_value  item_count
mean        527.8         2.7
std         640.2         2.0
   order_value  item_count
0        -0.60       -0.33
1        -0.44       -0.33
2        -0.14       -0.33
[-0.  0.] [1. 1.]
```

Formula on screen for row 0: z = (143 − 527.8) ÷ 640.2 ≈ −0.60. After scaling, both columns have mean 0 and standard deviation 1.

Example 2 — see the leak:

```python
from sklearn.model_selection import train_test_split
X = df[["order_value", "item_count"]]
train, test = train_test_split(X, test_size=0.2, random_state=42)
leaky = StandardScaler().fit(X)
safe = StandardScaler().fit(train)
print("mean used (leaky, all rows):", leaky.mean_.round(1))
print("mean used (safe, train only):", safe.mean_.round(1))
print("max order_value in test:", test["order_value"].max(), "| in train:", train["order_value"].max())
```

Expected:
```
mean used (leaky, all rows): [527.8   2.7]
mean used (safe, train only): [558.2   2.8]
max order_value in test: 987.0 | in train: 4600.0
```

Explain: the leaky scaler's mean (₹527.8) was pulled by the 24 test orders; the safe scaler uses only what training data knows (₹558.2). A ₹30 gap looks small — but every scaled training value now carries information from rows that are supposed to be unseen.

**Key point**
**Standardise to mean 0, std 1 — but split first, and fit the scaler on training rows only.**

**Room check** `(30 sec)`
> **Ask:** "In the leaky version, which rows influenced the mean used to scale the *training* data?"
> **Answer:** All 120 — including the 24 test rows. That's the leak.

**Student try** `(3 min)`
Using the same `train` split, fit a `StandardScaler` on `train[["item_count"]]` only and print its `mean_` rounded to 2 decimals. Compare it with `X["item_count"].mean()` rounded to 2.
Success: Train-only mean `[2.8]` vs all-rows mean `2.67` — two different numbers, proving the test rows changed the leaky mean.

---

## Break 2 `(5 min)`

Re-entry hook: "We've now done four preparation steps by hand: drop, de-duplicate, encode, scale. Doing them by hand in the right order every time is exactly how leaks sneak back in. After the break: one object that does all of it, in order, fitted on train only."

---

## SEGMENT 5 — One Pipeline for Every Preparation Step `(17 min)`

**Hook-in** `(30 sec)`
"Last session's Pipeline had two steps: impute, then model. Today our columns need *different* treatment — numbers get imputed and scaled, text gets one-hot encoded. One Pipeline can still hold all of it."

**Concept** `(4 min)`
A restaurant kitchen line: vegetables go to the chopping station, meat to the grill, and both arrive together at the plating station before the order leaves. Each ingredient type gets its own prep, then everything combines.

**A scikit-learn `Pipeline` chains preprocessing steps and an estimator into one object; a `ColumnTransformer` inside it sends each group of columns to its own preprocessing (numeric → impute + scale; categorical → one-hot) and joins the results, so `fit` learns every step from training data only.**

Why it matters: one `fit` on `X_train` makes the whole sequence leak-proof and repeatable, and one `predict` applies identical preparation to new orders.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  X["X_train"] --> CT["ColumnTransformer"]
  CT --> N["num: order_value, rating<br/>SimpleImputer(median) → StandardScaler"]
  CT --> C["cat: city<br/>OneHotEncoder"]
  N --> J["joined features (5 columns)"]
  C --> J
  J --> M["LinearRegression"]
```

> **Say while pointing:** "Columns split into two lanes in the middle and merge again before the model — and every box learns only from `X_train` on the far left."

**Implementation / Demonstration** `(7 min)`

```python
from sklearn.compose import ColumnTransformer
from sklearn.pipeline import Pipeline
from sklearn.impute import SimpleImputer
from sklearn.linear_model import LinearRegression
from sklearn.dummy import DummyRegressor
from sklearn.metrics import mean_absolute_error

data = df[df["is_cancelled"] == 0]
X = data[["order_value", "rating", "city"]]
y = data["delivery_time_min"]
X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2, random_state=42)

numeric = Pipeline([("impute", SimpleImputer(strategy="median")), ("scale", StandardScaler())])
prep = ColumnTransformer([
    ("num", numeric, ["order_value", "rating"]),
    ("cat", OneHotEncoder(handle_unknown="ignore"), ["city"]),
])
pipe = Pipeline([("prep", prep), ("model", LinearRegression())])
pipe.fit(X_train, y_train)

base = DummyRegressor(strategy="mean").fit(X_train, y_train)
print("rows train/test:", len(X_train), len(X_test))
print("pipeline MAE:", round(mean_absolute_error(y_test, pipe.predict(X_test)), 2))
print("baseline MAE:", round(mean_absolute_error(y_test, base.predict(X_test)), 2))
```

Expected:
```
rows train/test: 86 22
pipeline MAE: 7.83
baseline MAE: 7.96
```

Then open the box to prove it learned from training rows only:

```python
print(pipe.named_steps["prep"].named_transformers_["num"].named_steps["impute"].statistics_)
print(pipe.named_steps["prep"].get_feature_names_out())
```

Expected:
```
[423.    4.2]
['num__order_value' 'num__rating' 'cat__city_Bailey Road'
 'cat__city_Danapur' 'cat__city_Patna']
```

Interpret honestly: the imputer learned the training medians (₹423, rating 4.2); 3 raw columns became 5 model features. The pipeline edges the mean baseline by only 0.13 minutes on this split — the preparation is now correct, but these raw columns carry little signal about delivery time. Finding stronger signals is exactly next session's job.

**Key point**
**Put every preparation step inside one Pipeline and call `fit` only on `X_train` — that's what makes preparation repeatable and leak-proof.**

**Room check** `(30 sec)`
> **Ask:** "When we call `pipe.predict(X_test)`, does the imputer recompute the median from the test rows?"
> **Answer:** No — it reuses the median learned during `fit` on `X_train` (₹423 and 4.2). Only `fit` learns; `predict` applies.

**Student try** `(3 min)`
Add `item_count` to the numeric columns (in both the `X` selection and the `"num"` list), refit, and print the new pipeline MAE.
Success: Your MAE is `7.99` — slightly *worse* than 7.83, showing that adding a column doesn't automatically help; the baseline comparison tells you.

---

## SEGMENT 6 — Common Mistakes `(10 min)`

### Mistake 1: Imputing a mostly-empty column

**Wrong:** `SimpleImputer` on `tip_amount` (73.8% missing).
**Right:** Drop it, or keep only a "tip given: yes/no" flag if the presence itself matters.
**Why it matters:** You'd be training on three-quarters invented values.

### Mistake 2: Whole-row duplicate checks only

**Wrong:** `df.drop_duplicates()` → removes nothing here.
**Right:** `df.drop_duplicates(subset=["order_id"], keep="last")`
**Why it matters:** Near-duplicates double-count orders and can land in both train and test.

### Mistake 3: Fitting the scaler before splitting (live room check)

> **Ask:** "A teammate runs `X_scaled = StandardScaler().fit_transform(X)` and *then* calls `train_test_split(X_scaled, ...)`. What's wrong and how do you fix it?"
> **Answer:** The scaler's mean and std include test rows — leakage. Split first, then fit the scaler (ideally inside a Pipeline) on `X_train` only.

### Mistake 4: Label-encoding a nominal column

**Wrong:** `df["city_code"] = df["city"].map({"Patna": 1, "Danapur": 2, "Bailey Road": 3})` fed to `LinearRegression`.
**Right:** `OneHotEncoder` on `city`.
**Why it matters:** The model treats Bailey Road as "3× Danapur", a fake order with no meaning.

### Mistake 5: Using `get_dummies` separately on train and test

**Wrong:** `pd.get_dummies(X_train)` and `pd.get_dummies(X_test)` — if a city is missing from test, the column sets don't match.
**Right:** `OneHotEncoder(handle_unknown="ignore")` inside the Pipeline, fitted once on train.
**Why it matters:** Mismatched columns crash `predict` or silently misalign features.

### Mistake 6: Preprocessing outside the Pipeline "just this once"

**Wrong:** Imputing the whole DataFrame with `df.fillna(df.median())` before splitting.
**Right:** `SimpleImputer` inside the Pipeline.
**Why it matters:** The median then includes test rows — the same leak as Mistake 3, in a different step.

---

## SEGMENT 7 — Session Recap `(15 min)`

| Learning Outcome | What to Remember |
|---|---|
| Select between dropping and imputing missing values | Check the share and the reason: drop mostly-empty columns, impute small random gaps, investigate systematic ones. |
| Remove duplicate records keyed on a subset of columns | De-duplicate on the identifying columns and state the `keep` rule. |
| Encode a nominal categorical column using one-hot encoding | One 0/1 column per category; `handle_unknown="ignore"` for unseen ones. |
| Apply standardisation to numeric features | z = (x − mean) ÷ std → mean 0, std 1. |
| Explain how fitting a scaler before splitting leaks test information | A scaler fitted on all rows uses test rows' mean and std — split first, fit on train. |
| Build a scikit-learn Pipeline chaining preprocessing steps to an estimator | `ColumnTransformer` per column group + estimator, one `fit` on `X_train`. |

**Quick quiz (cold-call, 5 questions)**
1. `tip_amount` is 73.8% missing. Drop or impute?
2. Why were all cancelled orders missing a rating — random or systematic?
3. Which argument makes `drop_duplicates` match only on `order_id`?
4. What are the mean and standard deviation of a standardised column?
5. In a Pipeline, which call learns the imputer's median — `fit` or `predict`?

**Path forward:**
**Feature Engineering & Class Imbalance** — Our inputs are now clean, numeric and leak-free, but the pipeline barely beat the baseline: raw columns hide the real patterns. Next session we build new features from dates, customers' order history and ratios, learn to spot a feature that leaks the target, encode many-valued columns, and turn to the dispatcher's harder question — the rare cancelled orders.

---

## SECTION 11: Instructor Companion Appendix

### Instructor Notes
- Upload `data/patna_orders_ml.csv` to Colab before class and run the whole notebook once; every Expected block was produced from this file with `random_state=42`.
- Library versions affect display only slightly (e.g. `<StringArray>` from `.unique()` in pandas 3.x; older pandas shows `array([...], dtype=object)`). Numbers are unaffected.
- Be candid about the 0.13-minute margin in Segment 5 — it's a teaching moment, not a failure: correct preparation is necessary but not sufficient, and it motivates Session 9.2.
- Common Q: "Median or mean for `order_value`?" Median — the ₹4,600 outlier pulls the mean up (mean ₹527.8 across all 120 orders, while the pipeline's training median is ₹423).
- Common Q: "Is `keep='last'` always right?" Only when the later record is more complete or correct; state the rule from how the data was produced.

### Materials Checklist
- [ ] `data/patna_orders_ml.csv` (126 rows) uploaded to Colab
- [ ] Fresh notebook titled "9.1 Data Preparation for ML"
- [ ] Session 16's Pipeline cell for reference
- [ ] Zoom poll for the recap quiz

### Timing Contingencies
- If running short: skip the `get_dummies` example in Segment 3 (keep `OneHotEncoder`) and the `named_steps` inspection in Segment 5.
- If ahead: show that `ColumnTransformer` with `remainder="drop"` silently drops unlisted columns — list `X.columns` vs `get_feature_names_out()`.

### Answer Key
- Segment 1 student try: `14.9`. Segment 2 student try: `(120, 14)`, ORD1001 rating `NaN`. Segment 3 student try: `8` columns, `cuisine_South Indian`. Segment 4 student try: `[2.8]` vs `2.67`. Segment 5 student try: `7.99`.
- Quiz: 1. Drop. 2. Systematic — cancelled orders can't be rated. 3. `subset=["order_id"]`. 4. Mean 0, std 1. 5. `fit`.

### Glossary
| Term | Meaning |
|---|---|
| Missingness share | The % of a column's values that are empty |
| Missingness mechanism | Why values are missing: at random or systematically |
| Impute | Fill missing values with an estimate (e.g. median) |
| Subset de-duplication | Treating rows as duplicates when chosen key columns match |
| Nominal category | A category with no natural order (city, cuisine) |
| One-hot encoding | One 0/1 column per category |
| Standardisation | Rescaling to mean 0 and standard deviation 1 |
| Data leakage | Test information reaching the model during training |
| `ColumnTransformer` | Applies different preprocessing to different column groups |
| `Pipeline` | Chains preprocessing steps and an estimator into one object |
