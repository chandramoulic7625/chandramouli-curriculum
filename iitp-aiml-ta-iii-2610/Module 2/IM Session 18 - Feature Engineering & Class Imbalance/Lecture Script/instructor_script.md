# Instructor Reference: Session 9.2 — Feature Engineering & Class Imbalance

Duration: 85 min teaching + 2 × 5-min breaks + 25 min final block (Common Mistakes 10 + Recap 15) = 120 min
Domain: Coding | Tools: Google Colab, pandas, scikit-learn | Prior: Data Preparation for ML | Next: Linear Regression, Metrics & Regularization | Visual load: Medium

**Goal:** Create stronger signals from raw columns — calendar parts, per-customer history, ratios and frequency codes — catch an engineered feature that leaks the target, and handle a rare positive class by resampling or class weighting.

**Student profile:** A learner who can clean, de-duplicate, one-hot encode and scale data inside a leak-proof Pipeline, but whose model barely beat a baseline because the raw columns carry weak signal.

**Key outcome:** Each learner builds at least four engineered features for the Patna orders, explains why `refund_amount` must never be a feature, and shows how a plain classifier with 90% accuracy catches zero cancellations while a class-weighted one catches some.

| LO_ID | Learning Outcome | Segment |
|---|---|---|
| FEAT-016 | Extract calendar features such as day-of-week and month from a datetime column | 1 |
| FEAT-018 | Aggregate transaction rows into per-customer recency, frequency and monetary features | 2 |
| FEAT-015 | Construct a ratio or difference feature from two existing columns | 3 |
| FEAT-006 | Encode a high-cardinality categorical column using frequency or target encoding | 3 |
| FEAT-034 | Diagnose a target-leaking engineered feature by tracing how it was constructed | 4 |
| MLFOUND-019 | Apply class weighting or resampling to a training set with a rare positive class | 5 |

| Block | Minutes | Running total |
|---|---|---|
| Segment 1 — Calendar features from a datetime | 17 | 17 |
| Segment 2 — Per-customer recency, frequency, monetary | 17 | 34 |
| Break 1 | 5 | 39 |
| Segment 3 — Ratio features and frequency encoding | 17 | 56 |
| Segment 4 — Spotting a feature that leaks the target | 17 | 73 |
| Break 2 | 5 | 78 |
| Segment 5 — Class imbalance: resampling and class weights | 17 | 95 |
| Segment 6 — Common Mistakes | 10 | 105 |
| Segment 7 — Session Recap and Quiz | 15 | 120 |

**Dataset:** `data/patna_orders_ml.csv` — the same 126-row Masai FoodFinder Sandbox file from "Data Preparation for ML". Today's target switches to the dispatcher's harder question: **`is_cancelled`** (12 of 120 orders, 10%). All outputs below were produced by running this exact code (pandas 3.x, scikit-learn 1.9).

All code runs top to bottom in **one Colab notebook**.

---

## SEGMENT 1 — Calendar Features from a Datetime Column `(17 min)`

> Instructor note: Last session ended with a pipeline that edged the baseline by only 0.13 minutes MAE. Reference it as the reason for today; don't reteach the Pipeline.

**Hook-in** `(30 sec)`
"Last session our clean pipeline beat the baseline by 0.13 minutes — almost nothing. The data wasn't dirty any more; it was *quiet*. Today we make it talk, starting with a column we ignored: `order_time`."

**Concept** `(4 min)`
A tea stall owner doesn't think "13:15 on 1 October 2026". They think "Thursday lunch rush in festival month". The raw timestamp holds that information, but only once it's broken into the parts that actually change behaviour.

**Calendar feature extraction converts a datetime column into model-ready parts — day of week, month, hour, weekend flag — using pandas' `.dt` accessor, because a model can't learn "lunch" or "weekend" from a raw timestamp.**

Why it matters: demand, delays and cancellations follow weekly and daily rhythms; a model only sees those rhythms when they are separate columns.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  T["order_time<br/>2026-10-01 13:15"] --> D["day_of_week = Thursday"]
  T --> M["month = 10"]
  T --> H["hour = 13"]
  T --> W["is_weekend = 0"]
```

> **Say while pointing:** "One timestamp on the left becomes four separate signals on the right, each one something a model can actually use."

**Implementation / Demonstration** `(7 min)`

```python
import pandas as pd
df = pd.read_csv("data/patna_orders_ml.csv")
df = df.drop(columns=["tip_amount"]).drop_duplicates(subset=["order_id"], keep="last").reset_index(drop=True)
df["order_time"] = pd.to_datetime(df["order_time"])
df["day_of_week"] = df["order_time"].dt.day_name()
df["month"] = df["order_time"].dt.month
df["hour"] = df["order_time"].dt.hour
print(df[["order_id", "order_time", "day_of_week", "month", "hour"]].head(3))
```

Expected:
```
  order_id          order_time day_of_week  month  hour
0  ORD1001 2026-10-01 13:15:00    Thursday     10    13
1  ORD1000 2026-10-01 20:41:00    Thursday     10    20
2  ORD1002 2026-10-01 21:54:00    Thursday     10    21
```

Build two more and look at them:

```python
df["is_weekend"] = df["order_time"].dt.day_of_week.isin([5, 6]).astype(int)
print(df.groupby("is_weekend")["is_cancelled"].agg(["count", "sum"]))
print(df.groupby(pd.cut(df["hour"], [0, 11, 15, 18, 23], labels=["morning", "lunch", "afternoon", "dinner"]), observed=True)["order_id"].count())
```

Expected:
```
            count  sum
is_weekend            
0              91    9
1              29    3
hour
morning      10
lunch        44
afternoon     5
dinner       61
Name: order_id, dtype: int64
```

Read it: weekends have 3 cancellations in 29 orders (10.3%), weekdays 9 in 91 (9.9%) — nearly identical, so `is_weekend` alone isn't a strong signal here. Dinner (61) and lunch (44) dominate order volume. Engineering a feature doesn't guarantee it's useful — you check.

**Key point**
**Break a timestamp into the parts that drive behaviour — day, month, hour, weekend — then check whether each one actually separates the outcome.**

**Room check** `(30 sec)`
> **Ask:** "`.dt.day_of_week` returns 0 for Monday. Which numbers mark Saturday and Sunday?"
> **Answer:** 5 and 6 — which is why `is_weekend` uses `.isin([5, 6])`.

**Student try** `(3 min)`
Print the top 3 days by order count using `df["day_of_week"].value_counts().head(3)`.
Success: Tuesday (25) is first, followed by Thursday (18) and Monday (18).

---

## SEGMENT 2 — Per-Customer Recency, Frequency and Monetary Features `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 1 every feature described the *order*. But the same customer who ordered 25 times probably behaves differently from a first-timer. Each row doesn't know its customer's history — yet."

**Concept** `(4 min)`
A kirana shopkeeper knows their regulars: "Sharma-ji came yesterday, comes four times a week, spends about ₹2,000 a month." Three numbers summarise a whole relationship — how recently, how often, how much.

**RFM features aggregate many transaction rows into one row per customer — Recency (days since the last order), Frequency (number of orders) and Monetary (total spend) — and then join those values back onto each order.**

Why it matters: customer history is often a stronger signal than any single order's details, and `groupby` + `agg` + `merge` is the standard way to build it.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  O["120 order rows"] --> G["groupby(customer_id).agg(...)"]
  G --> R["23 customer rows:<br/>recency_days, frequency, monetary"]
  R --> J["merge back onto<br/>each order row"]
```

> **Say while pointing:** "Rows collapse from 120 orders to 23 customers in the middle, then expand back to 120 on the right — each order now carries its customer's history."

**Implementation / Demonstration** `(7 min)`

```python
snapshot = df["order_time"].max() + pd.Timedelta(days=1)
print("snapshot:", snapshot)
rfm = df.groupby("customer_id").agg(
    last_order=("order_time", "max"),
    frequency=("order_id", "count"),
    monetary=("order_value", "sum"),
)
rfm["recency_days"] = (snapshot - rfm["last_order"]).dt.days
rfm = rfm.drop(columns="last_order")
print(rfm.shape)
print(rfm.sort_values("frequency", ascending=False).head(3))
```

Expected:
```
snapshot: 2026-12-01 20:34:00
(23, 3)
             frequency  monetary  recency_days
customer_id                                   
CUST129             25    9431.0             1
CUST125             12    5642.0            14
CUST120             12    8518.0             1
```

Join back onto the orders:

```python
df = df.merge(rfm, on="customer_id", how="left")
print(df[["order_id", "customer_id", "recency_days", "frequency", "monetary"]].head(3))
```

Expected:
```
  order_id customer_id  recency_days  frequency  monetary
0  ORD1001     CUST129             1         25    9431.0
1  ORD1000     CUST101             1          8    3753.0
2  ORD1002     CUST125            14         12    5642.0
```

Explain: the snapshot ("today" for the analysis) is one day after the last order. CUST129 ordered 25 times and as recently as 1 day ago — a loyal regular.

**Key point**
**Group transactions by customer, summarise recency, frequency and spend, then merge those numbers back onto each order.**

**Room check** `(30 sec)`
> **Ask:** "Why do we `merge` with `how="left"` instead of just using the 23-row `rfm` table as training data?"
> **Answer:** We're still predicting per *order* (120 rows); the left merge keeps every order and attaches its customer's history.

**Student try** `(3 min)`
Print the RFM values for customer `CUST101` using `rfm.loc["CUST101"]`.
Success: frequency `8`, monetary `3753.0`, recency_days `1`.

---

## Break 1 `(5 min)`

Re-entry hook: "So far we've created features from time and from customers. After the break: two quick ways to squeeze signal out of columns we already have — dividing one by another, and replacing a many-valued category with how often it appears."

---

## SEGMENT 3 — Ratio Features and Frequency Encoding `(17 min)`

**Hook-in** `(30 sec)`
"`discount_amount` of ₹50 means one thing on a ₹150 order and something else on a ₹2,000 order. And `delivery_area` has 18 values — one-hot encoding from last session would add 18 mostly-zero columns. Two fixes, one segment."

**Concept** `(4 min)`
Part A — Two cricketers each scored 60 runs. One faced 40 balls, the other 120. The *strike rate* (runs per ball) tells you far more than either number alone. That's a ratio feature.

**A ratio (or difference) feature is a new column constructed from two existing ones — such as `discount_amount ÷ order_value` or `order_value − discount_amount` — to express a relationship that neither column shows alone.**

Part B — A courier company doesn't need a separate column for every pin code; "how busy is this area?" (share of all deliveries) is often enough.

**Frequency encoding replaces each category with the share (or count) of rows in which it appears, turning a high-cardinality column into one numeric column.**

Why it matters: ratios normalise for size, and frequency encoding keeps the feature count small when a column has many values — target encoding (replacing each category with its average target) is the alternative, but must be fitted on training data only to avoid leakage.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  A["discount_amount, order_value"] --> R["discount_pct = discount ÷ value × 100"]
  B["delivery_area (18 values)"] --> F["area_freq = share of orders<br/>e.g. Frazer Road → 0.275"]
```

> **Say while pointing:** "Top row: two columns combine into one ratio. Bottom row: eighteen text values collapse into one number."

**Implementation / Demonstration** `(7 min)`

Ratio features:

```python
df["discount_pct"] = (df["discount_amount"] / df["order_value"] * 100).round(1)
df["value_per_item"] = (df["order_value"] / df["item_count"]).round(1)
print(df[["order_value", "discount_amount", "item_count", "discount_pct", "value_per_item"]].head(4))
print(df.groupby("is_cancelled")[["discount_pct", "value_per_item"]].mean().round(1))
```

Expected:
```
   order_value  discount_amount  item_count  discount_pct  value_per_item
0        143.0              0.0           2           0.0            71.5
1        247.0              0.0           2           0.0           123.5
2        439.0              0.0           2           0.0           219.5
3        129.0              0.0           2           0.0            64.5
              discount_pct  value_per_item
is_cancelled                              
0                      7.9           193.5
1                      5.0           220.6
```

Read it: cancelled orders had a smaller average discount (5.0% vs 7.9%) and a higher value per item — signals the raw columns didn't show directly.

Frequency encoding:

```python
print("unique areas:", df["delivery_area"].nunique())
freq = df["delivery_area"].value_counts(normalize=True).round(3)
print(freq.head(4))
df["area_freq"] = df["delivery_area"].map(freq)
print(df[["delivery_area", "area_freq"]].head(3))
```

Expected:
```
unique areas: 18
delivery_area
Frazer Road      0.275
Kurji            0.108
Ashok Rajpath    0.108
Digha            0.108
Name: proportion, dtype: float64
  delivery_area  area_freq
0         Kurji      0.108
1   Frazer Road      0.275
2   Frazer Road      0.275
```

Point out: 18 areas → one numeric column instead of 18 one-hot columns. Frazer Road gets 27.5% of all orders.

**Key point**
**Divide or subtract columns to express relationships, and replace many-valued categories with how often they occur.**

**Room check** `(30 sec)`
> **Ask:** "Two areas both have `area_freq` = 0.108. Can the model tell them apart?"
> **Answer:** No — frequency encoding maps equal counts to the same number. That's its trade-off: fewer columns, some information lost.

**Student try** `(3 min)`
Build a difference feature `net_value = order_value - discount_amount` and print its mean for cancelled vs delivered orders.
Success: delivered (0) `506.8`, cancelled (1) `376.0`.

---

## SEGMENT 4 — Diagnosing a Feature That Leaks the Target `(17 min)`

**Hook-in** `(30 sec)`
"We've now built features that move the needle a little. Here's one that looks *perfect*: `refund_amount` separates cancelled from delivered orders 100% of the time. That should make you suspicious, not happy."

**Concept** `(4 min)`
A "predict who will fail the exam" model that uses "was called for the re-exam" as an input will be 100% accurate — and completely useless, because the re-exam list is created *after* results are out. The input is a consequence of the answer.

**A target-leaking feature contains information that only exists because of (or after) the outcome you're predicting; you diagnose it by tracing how and when the feature was created and asking: would this value be known at the moment the prediction is made?**

Why it matters: leaky features give near-perfect test scores that collapse in production, because the leaked information isn't available when real predictions are needed.

Three tracing questions:
1. **When** is this value recorded — before or after the outcome?
2. **What process** creates it — does the outcome trigger it?
3. **Is it too good** — does it separate the classes almost perfectly?

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  P["Order placed<br/>(prediction moment)"] --> C["Order cancelled<br/>(outcome)"]
  C --> R["Refund issued<br/>→ refund_amount set"]
  R -. "used as a feature = leak" .-> P
```

> **Say while pointing:** "Follow the solid arrows left to right in time — `refund_amount` only exists after the cancellation, so the dotted arrow sending it back to the prediction moment is the leak."

**Implementation / Demonstration** `(7 min)`

Test 3 — too good to be true:

```python
print(df.groupby("is_cancelled")["refund_amount"].agg(["min", "max", "mean"]).round(1))
print(((df["refund_amount"] > 0).astype(int) == df["is_cancelled"]).mean())
```

Expected:
```
                min    max   mean
is_cancelled                     
0               0.0    0.0    0.0
1             249.0  639.0  376.0
1.0
```

The rule "refund > 0" matches `is_cancelled` on 100% of rows. Now trace it: in the data's construction, `refund_amount` = `order_value − discount_amount` **only when the order was cancelled**. It is created by the outcome → it leaks → drop it from features.

A subtler one — trace `rating`:

```python
df["rating_missing"] = df["rating"].isna().astype(int)
print(pd.crosstab(df["rating_missing"], df["is_cancelled"]))
```

Expected:
```
is_cancelled     0   1
rating_missing        
0               97   0
1               11  12
```

Not perfect (11 delivered orders also lack a rating), so test 3 alone wouldn't flag it. But trace test 1: a rating is given *after delivery*. At the moment an order is placed, no order has a rating yet. Both `rating` and `rating_missing` leak for a cancellation model.

**Key point**
**For every engineered feature, ask "would I know this at prediction time?" — if it's created by the outcome, it leaks, however good it looks.**

**Room check** `(30 sec)`
> **Ask:** "Is `discount_pct` leaky for predicting cancellation?"
> **Answer:** No — the discount is applied at checkout, before the order can be cancelled, so it's known at prediction time.

**Student try** `(3 min)`
For each of these, write LEAK or SAFE with a one-line reason: (a) `hour`, (b) `refund_amount`, (c) `frequency`, (d) `rating`.
Success: (a) SAFE — known when the order is placed; (b) LEAK — set only after cancellation; (c) SAFE in principle, if it counts only orders before this one (see Appendix note); (d) LEAK — given only after delivery.

---

## Break 2 `(5 min)`

Re-entry hook: "We've got our safe features. Before training, look at the target: 12 cancellations in 120 orders. After the break you'll see a model hit 90% accuracy by never predicting a single cancellation — and two ways to fix that."

---

## SEGMENT 5 — Class Imbalance: Resampling and Class Weights `(17 min)`

**Hook-in** `(30 sec)`
"Segment 4 left us with leak-free features. Only 10% of orders are cancelled. A model that always says 'not cancelled' is right 90% of the time — and catches zero of the orders the dispatcher actually cares about."

**Concept** `(4 min)`
A security guard checking 100 bags where only 2 hold anything suspicious could wave every bag through and be "98% accurate". The rare case is the whole point of the job — so you either show the guard more practice examples of suspicious bags, or tell them that missing one costs far more than a false alarm.

**Class imbalance is when one target class is much rarer than the other; resampling rebalances the training set (oversampling the rare class or undersampling the common one), while class weighting keeps the data as-is but makes errors on the rare class cost more during training (`class_weight="balanced"`).**

Why it matters: on imbalanced data, accuracy hides failure — you must rebalance the training set (never the test set) and judge the model by how many rare cases it catches.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  T["Train: 81 delivered, 9 cancelled"] --> O["Oversample cancelled<br/>→ 81 / 81"]
  T --> W["Keep 81 / 9, but weight<br/>cancelled errors 5.0×"]
  O --> M["Model"]
  W --> M
  M --> E["Evaluate on untouched test:<br/>27 delivered, 3 cancelled"]
```

> **Say while pointing:** "Both fixes on the left change only the training side — the test set on the far right stays exactly as reality looks."

**Implementation / Demonstration** `(7 min)`

See the imbalance and split with `stratify` so both sets keep the 10% rate:

```python
print(df["is_cancelled"].value_counts())
print((df["is_cancelled"].mean() * 100).round(1), "% cancelled")

from sklearn.model_selection import train_test_split
from sklearn.utils import resample
features = ["hour", "is_weekend", "frequency", "recency_days", "discount_pct", "value_per_item", "area_freq"]
X_train, X_test, y_train, y_test = train_test_split(df[features], df["is_cancelled"], test_size=0.25, random_state=42, stratify=df["is_cancelled"])
print("train:", y_train.value_counts().to_dict(), "| test:", y_test.value_counts().to_dict())
```

Expected:
```
is_cancelled
0    108
1     12
Name: count, dtype: int64
10.0 % cancelled
train: {0: 81, 1: 9} | test: {0: 27, 1: 3}
```

Option 1 — resample the training set only:

```python
train = X_train.assign(is_cancelled=y_train)
majority = train[train["is_cancelled"] == 0]
minority = train[train["is_cancelled"] == 1]
minority_up = resample(minority, replace=True, n_samples=len(majority), random_state=42)
balanced = pd.concat([majority, minority_up])
print("after resampling:", balanced["is_cancelled"].value_counts().to_dict())
```

Expected:
```
after resampling: {0: 81, 1: 81}
```

Option 2 — class weights, compared with a plain model on the untouched test set:

```python
from sklearn.linear_model import LogisticRegression
from sklearn.pipeline import make_pipeline
from sklearn.preprocessing import StandardScaler
from sklearn.metrics import accuracy_score

plain = make_pipeline(StandardScaler(), LogisticRegression()).fit(X_train, y_train)
weighted = make_pipeline(StandardScaler(), LogisticRegression(class_weight="balanced")).fit(X_train, y_train)
for name, m in [("plain", plain), ("class_weight=balanced", weighted)]:
    p = m.predict(X_test)
    print(name, "| accuracy:", round(accuracy_score(y_test, p), 2), "| cancellations caught:", int(((p == 1) & (y_test == 1)).sum()), "of", int(y_test.sum()))
```

Expected:
```
plain | accuracy: 0.9 | cancellations caught: 0 of 3
class_weight=balanced | accuracy: 0.7 | cancellations caught: 1 of 3
```

Interpret: the plain model's 90% accuracy equals always guessing "not cancelled" — it catches none. The weighted model's accuracy *drops* to 70%, yet it catches 1 of 3 cancellations. With only 3 test cancellations this is a small sample, so treat it as a demonstration of the trade-off, not a final verdict. Proper metrics for this (precision, recall) and tuning class weights are practised in Session 10.2.

**Key point**
**With a rare class, rebalance the training set only — by resampling or class weights — and judge the model by the rare cases it catches, not by accuracy.**

**Room check** `(30 sec)`
> **Ask:** "Why must we never oversample the *test* set?"
> **Answer:** The test set must reflect real-world proportions; duplicating rare test rows would inflate scores and repeat the same examples, hiding how the model performs on genuinely new orders.

**Student try** `(3 min)`
Run `compute_class_weight("balanced", classes=np.array([0, 1]), y=y_train)` (import it from `sklearn.utils.class_weight`, and `import numpy as np`) and print the weights rounded to 3 decimals.
Success: `[0.556 5.   ]` — each cancelled training order counts 9× as much as a delivered one (5.0 ÷ 0.556), matching the 81:9 ratio.

---

## SEGMENT 6 — Common Mistakes `(10 min)`

### Mistake 1: Feeding the raw timestamp to a model

**Wrong:** Using `order_time` directly (or as a big integer).
**Right:** Extract `hour`, `day_of_week`, `month`, `is_weekend`.
**Why it matters:** The model can't discover "lunch" or "weekend" from a raw timestamp.

### Mistake 2: Computing RFM with future orders

**Wrong:** Using a customer's total `frequency` across the whole dataset as a feature for their *first* order.
**Right:** For each order, count only that customer's orders placed *before* it (in production, compute from history up to the prediction moment).
**Why it matters:** Counting future orders is a time-based leak.

### Mistake 3: Keeping a "too good" feature (live room check)

> **Ask:** "A teammate's model scores 100% on test. Its top feature is `refund_amount`. What do you tell them?"
> **Answer:** It's a target leak — refunds exist only after cancellation. Trace when it's created, drop it, and retrain.

### Mistake 4: Dividing by a column that can be zero

**Wrong:** `df["order_value"] / df["item_count"]` without checking for zero items.
**Right:** Confirm the denominator is never 0 (here `item_count` ≥ 1), or handle zeros explicitly.
**Why it matters:** Division by zero gives `inf`, which breaks scaling and models.

### Mistake 5: Resampling before the split

**Wrong:** Oversampling the full dataset, then calling `train_test_split`.
**Right:** Split first (with `stratify`), then resample only `X_train`/`y_train`.
**Why it matters:** Copies of the same cancelled order land in both train and test — the model is tested on rows it has memorised.

### Mistake 6: Judging an imbalanced model by accuracy

**Wrong:** "90% accuracy — ship it."
**Right:** Count how many rare-class cases were caught, and compare with the all-majority baseline (here also 90%).
**Why it matters:** A model can match the baseline's accuracy while catching zero cancellations.

---

## SEGMENT 7 — Session Recap `(15 min)`

| Learning Outcome | What to Remember |
|---|---|
| Extract calendar features from a datetime column | `pd.to_datetime`, then `.dt.day_name()`, `.dt.month`, `.dt.hour`, weekend flag. |
| Aggregate transaction rows into per-customer RFM features | `groupby` + `agg` for recency, frequency, monetary; `merge` back onto orders. |
| Construct a ratio or difference feature | Divide or subtract two columns to express a relationship, e.g. `discount_pct`. |
| Encode a high-cardinality categorical column | Frequency encoding maps each category to its share of rows — one column instead of many. |
| Diagnose a target-leaking engineered feature | Ask when it's created and whether the outcome triggers it; "too good" is a warning sign. |
| Apply class weighting or resampling | Rebalance the training set only; judge by rare cases caught, not accuracy. |

**Quick quiz (cold-call, 5 questions)**
1. Which `.dt` attribute gives the hour of an order?
2. What do the R, F and M in RFM stand for?
3. Write the formula for the `discount_pct` feature.
4. Why is `refund_amount` a leak for predicting cancellation?
5. A model is 90% accurate on a test set where 90% of orders are not cancelled. What else must you check?

**Path forward:**
**Linear Regression, Metrics & Regularization** — We now have richer, leak-checked features and a first look at why accuracy fails on rare classes. Next session goes deep on linear regression itself: how coefficients are fitted, which metrics to trust beyond MAE, and how regularization keeps a model with many engineered features from overfitting.

---

## SECTION 11: Instructor Companion Appendix

### Instructor Notes
- Use the same `data/patna_orders_ml.csv` as Session 9.1; the first cell repeats last session's drop-and-de-duplicate step so the notebook stands alone.
- RFM in Segment 2 is computed over the whole period for simplicity. Say clearly that this includes each customer's *later* orders — acceptable for learning the `groupby`/`merge` mechanics, but a time-based leak in production (Mistake 2). If asked how to do it properly: sort by time and use a cumulative count per customer.
- Frequency encoding here is computed on all 120 rows; in a real pipeline compute it on the training split only, like the scaler last session.
- Target encoding is named in the LO alternatives; mention it, but don't implement it — it needs careful train-only fitting and is easy to leak.
- The class-weight result (1 of 3 caught) comes from a tiny test set; don't oversell it. The lesson is the accuracy trap, not the exact numbers.

### Materials Checklist
- [ ] `data/patna_orders_ml.csv` uploaded to Colab
- [ ] Fresh notebook titled "9.2 Feature Engineering & Class Imbalance"
- [ ] Session 9.1's final pipeline cell for reference
- [ ] Zoom poll for the recap quiz

### Timing Contingencies
- If running short: skip the `pd.cut` meal-period count in Segment 1 and the oversampling cell in Segment 5 (keep class weights).
- If ahead: in Segment 4, ask learners to propose one *new* feature and run it through the three leak-tracing questions aloud.

### Answer Key
- Segment 1 student try: Tuesday 25, Thursday 18, Monday 18. Segment 2: CUST101 → 8, 3753.0, 1. Segment 3: 506.8 vs 376.0. Segment 4: (a) SAFE, (b) LEAK, (c) SAFE if history-only, (d) LEAK. Segment 5: `[0.556 5.   ]`.
- Quiz: 1. `.dt.hour`. 2. Recency, Frequency, Monetary. 3. `discount_amount / order_value * 100`. 4. It's set only after an order is cancelled, so it isn't known at prediction time. 5. How many cancellations it actually caught, and whether it beats always predicting "not cancelled" (also 90%).

### Glossary
| Term | Meaning |
|---|---|
| Feature engineering | Creating new input columns from existing data |
| Calendar feature | A part of a datetime: hour, day of week, month, weekend flag |
| RFM | Recency, Frequency, Monetary — per-customer history features |
| Ratio feature | One column divided by another |
| Difference feature | One column minus another |
| High-cardinality | A categorical column with many distinct values |
| Frequency encoding | Replacing a category with its share of rows |
| Target encoding | Replacing a category with its average target (fit on train only) |
| Target leakage | A feature that contains information created by the outcome |
| Class imbalance | One target class much rarer than the other |
| Resampling | Oversampling the rare class or undersampling the common one |
| Class weight | Making errors on one class cost more during training |
| Stratify | Splitting so train and test keep the same class proportions |
