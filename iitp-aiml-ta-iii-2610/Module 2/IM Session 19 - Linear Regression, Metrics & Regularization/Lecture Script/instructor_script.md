# <font color='#1d4ed8'>Lecture Script: Linear Regression, Metrics & Regularization</font>

---

## <font color='blue'>Agenda</font>

The lecture runs as four topics. Each topic ends with a quiz.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Fit the delivery-time model | Train a multiple linear regression model on several numeric features | 30 |
| 2 | Score the model honestly | Compute MAE and RMSE for a set of regression predictions<br>Interpret an R-squared value against a mean-predicting baseline | 30 |
| 3 | When the line lies | Compare overfitting and underfitting by their training and validation error signatures<br>Analyze a residual plot for non-linearity and non-constant variance | 25 |
| 4 | Tame the model | Compare Ridge and Lasso by their effect on coefficient magnitudes | 20 |
| — | Closing: Outcome & Summary | | 15 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: Topic 1 is the longest because it carries the single-feature intuition and the jump to several features. Topic 4 is short and visual — the coefficient bar chart does most of the teaching.

---

## <font color='blue'>Scenario</font>

A food-delivery platform operating in Patna shows an estimated delivery time the moment a customer's cart is ready to check out.

| Today | Goal |
|:--|:--|
| The app shows one fixed guess ("30–40 minutes") for every order, everywhere in the city | A time estimate that comes from what past orders in that area really took |

> <font color="red">**🎯 Instructor Note**</font> The platform is invented for teaching, as are all 120 orders in `data/patna_delivery_times.csv`. This session continues the same order history used in the Feature Engineering session, with one new column added: `distance_km`, reconstructed for this exercise because the original file had no distance field. Everything else in the file is the real data from that session.

---

## <font color='blue'>Problem Statement</font>

A customer in Ashok Rajpath adds three items to the cart. The app shows "30–40 minutes" because that is what it shows everyone. The order actually takes 35 minutes — close enough this time — but a customer 17.5 km away in Frazer Road gets the same "30–40 minutes" and waits 36 minutes, while a customer 0.8 km away is told the same window and the food arrives in 16. One of those three promises is going to be wrong on a bad day, and a wrong promise loses the customer's trust.

> <font color='purple'>**How do we turn 120 past Patna orders into a rule that predicts delivery time for a new order?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "How many minutes would you guess for an order 15 km away?" Give learners 30 seconds to respond in chat. Note the range; reveal the model's answer in the Closing.

---

## <font color='blue'>What We Will Use</font>

Everything the lecture needs, in one place. Each topic uses these terms without repeating them.

| Term | Meaning | In our orders |
|:--|:--|:--|
| **Feature** | A numeric input column the model uses | `distance_km`, `order_value`, `item_count`, `discount_amount` |
| **Target** | The number we want to predict; continuous, not a category | `delivery_time_min` |
| **Multiple linear regression** | A straight-line rule extended to several features | one weight per feature plus an intercept |
| **Coefficient** $b_i$ | The change in the target for one extra unit of feature $i$, holding the others fixed | minutes per km, minutes per item, and so on |
| **Residual** | Actual minus predicted | minutes |
| **MAE** | Mean absolute error: the average size of a miss, ignoring direction | minutes |
| **RMSE** | Root mean squared error: like MAE, but large misses count more | minutes |
| **R-squared ($R^2$)** | Share of the target's variation the model explains, against a mean-predicting baseline | 0 = no better than guessing the average, 1 = perfect |
| **Overfitting** | Low training error, much higher validation error — the model memorised noise | many irrelevant columns added |
| **Underfitting** | High error on both training and validation data | a feature with no real relationship to the target |
| **Ridge**, **Lasso** | Regularization: shrink coefficients to fight overfitting; Lasso can shrink one all the way to 0 | used on the 4-feature model |

The model and its error measures:

$$\boxed{\hat{y} = b_0 + b_1x_1 + b_2x_2 + \dots} \qquad \text{MAE} = \frac{1}{n}\sum |y_i - \hat{y}_i| \qquad \text{RMSE} = \sqrt{\frac{1}{n}\sum (y_i - \hat{y}_i)^2}$$

$$\boxed{R^2 = 1 - \frac{\sum (y_i - \hat{y}_i)^2}{\sum (y_i - \bar{y})^2}}$$

> <font color='#b45309'>**Watch out for**</font>
> - $R^2$ of 0 means "no better than always guessing the average" — it is not automatically a bad model if the target is naturally noisy.
> - Comparing train error alone hides overfitting; always hold out a test set.
> - `X` needs double brackets, `df[["distance_km"]]`, so it stays a table with one column.
> - Ridge shrinks every coefficient a little; Lasso can shrink one to exactly 0, which looks like feature selection.

---

## <font color='blue'>How: Walking Through the Delivery-Time Model</font>

```mermaid
flowchart LR
    A["Topic 1<br>Fit the delivery-time model"] --> B["Topic 2<br>Score the model honestly"]
    B --> C["Topic 3<br>When the line lies"]
    C --> D["Topic 4<br>Tame the model"]
    D --> E["Closing<br>Estimate for 15 km"]
    style A fill:#dbeafe,stroke:#2563eb
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#fef3c7,stroke:#d97706
    style D fill:#ede9fe,stroke:#7c3aed
    style E fill:#fee2e2,stroke:#dc2626
```

---

## <font color='blue'>Topic 1: Fit the Delivery-Time Model</font> `30 min`

> <font color='purple'>**We have 120 past orders with a distance and a delivery time. Which feature actually moves the time?**</font>

### <font color='green'>Example: check which feature correlates with delivery time</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `distance_km` correlates strongly; `order_value` and `item_count` barely move delivery time at all. Ask learners to guess before revealing.

```python
import pandas as pd

df = pd.read_csv("data/patna_delivery_times.csv")
cols = ["distance_km", "order_value", "item_count", "discount_amount"]
print(df.shape)
print(df[cols + ["delivery_time_min"]].corr()["delivery_time_min"].round(3))
```

**Output**

```
(120, 9)
distance_km          0.906
order_value          0.029
item_count           0.041
discount_amount     -0.183
delivery_time_min    1.000
Name: delivery_time_min, dtype: float64
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Loads pandas.
- **Line 3** Reads the 120-order file.
- **Line 4–5** Correlates each candidate feature with the target and prints the result, rounded.

> <font color='green'>**Result**</font> `distance_km` moves closely with delivery time (0.906). The other three columns barely move with it at all.

<p align="center"><img src="images/01_distance_vs_time.png" alt="Scatter plot of delivery time in minutes against distance in km for 120 Patna orders, with the least-squares line y = 13.69 + 1.51x drawn through the points" width="900"></p>

### <font color='green'>Extending it: fit the single-feature line</font>

> <font color='purple'>**What line does scikit-learn find for distance alone?**</font>

```python
from sklearn.linear_model import LinearRegression

X1 = df[["distance_km"]]
y = df["delivery_time_min"]
model1 = LinearRegression().fit(X1, y)
print(round(model1.coef_[0], 4), round(model1.intercept_, 4))
```

**Output**

```
1.5149 13.6912
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Imports the regression class.
- **Line 3–4** Builds `X1` as a one-column table and `y` as the target list.
- **Line 5** Fits the line.
- **Line 6** Prints the slope and the intercept.

> <font color='green'>**Result**</font> Each extra km adds about 1.51 minutes, starting from a base of about 13.69 minutes.

### <font color='green'>Extending it: train a multiple regression on several features</font>

> <font color='purple'>**Does adding order_value, item_count and discount_amount to distance improve the line?**</font>

> <font color="red">**🎯 Instructor Note**</font> Expected: the distance coefficient barely moves; the new coefficients are tiny. Ask why before revealing.

```python
feat_cols = ["distance_km", "order_value", "item_count", "discount_amount"]
Xm = df[feat_cols]
model_multi = LinearRegression().fit(Xm, y)
for name, coef in zip(feat_cols, model_multi.coef_):
    print(name, round(coef, 4))
print("intercept", round(model_multi.intercept_, 4))
```

**Output**

```
distance_km 1.51
order_value -0.0016
item_count 0.6962
discount_amount -0.0047
intercept 12.9163
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1–2** Builds a four-column feature table.
- **Line 3** Fits a multiple linear regression: one weight per feature plus one intercept.
- **Line 4–5** Prints each feature's weight.
- **Line 6** Prints the intercept.

> <font color='green'>**Result**</font> `distance_km`'s weight (1.51) is almost unchanged from the single-feature fit. The other three weights are close to 0: they add almost nothing once distance is already in the model, matching what the correlation check showed.

### <font color='purple'>Quiz 1</font>

**Question:** In the four-feature model, `order_value`'s coefficient is -0.0016. What does this say about order value as a predictor of delivery time?

**Options:**
- A) A ₹1,000 order arrives 1.6 minutes faster, a meaningful effect
- B) Its effect on delivery time is close to zero compared with distance
- C) Order value is the strongest feature in the model
- D) The coefficient is invalid because it is negative

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: -0.0016 × 1000 = -1.6 minutes, but this is inside the model's noise, not a reliable effect — compare it with distance's 1.51 per km.
- **B)** Correct: a coefficient this close to 0, on a feature that also showed near-zero correlation, means order value adds almost nothing once distance is known.
- **C)** Wrong: distance_km (1.51) dominates; order_value's weight is three orders of magnitude smaller.
- **D)** Wrong: a negative coefficient is a normal, valid result — it only means the feature's effect runs slightly the other way, not that something is broken.

---

## <font color='blue'>Topic 2: Score the Model Honestly</font> `30 min`

> <font color='purple'>**The line looks reasonable on a chart. How good is it, in minutes, and compared to what?**</font>

### <font color='green'>Example: MAE and RMSE for the distance-only model</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: RMSE a little above MAE, because RMSE punishes a few large misses more.

```python
from sklearn.metrics import mean_absolute_error, mean_squared_error

pred = model1.predict(X1)
mae = mean_absolute_error(y, pred)
rmse = mean_squared_error(y, pred) ** 0.5
print(round(mae, 3), round(rmse, 3))
```

**Output**

```
3.2 3.919
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Imports both error functions.
- **Line 3** Predicts delivery time for every order using the distance-only line.
- **Line 4** Computes MAE: the average absolute miss.
- **Line 5** Computes RMSE: the square root of the average squared miss.
- **Line 6** Prints both.

> <font color='green'>**Result**</font> On average the model is off by 3.2 minutes (MAE). RMSE (3.92) is a bit higher, which means a few orders are missed by more than the typical 3.2 minutes.

### <font color='green'>Extending it: compare against a baseline that always guesses the average</font>

> <font color='purple'>**Is the model actually better than just always promising the average delivery time?**</font>

```python
import numpy as np
from sklearn.metrics import r2_score

baseline_pred = np.full(len(y), y.mean())
mae_base = mean_absolute_error(y, baseline_pred)
r2 = r2_score(y, pred)
print(round(y.mean(), 2), round(mae_base, 3), "R2 baseline = 0.000")
print("model R2 =", round(r2, 3))
```

**Output**

```
34.88 6.419 R2 baseline = 0.000
model R2 = 0.821
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1–2** Loads numpy and the $R^2$ function.
- **Line 4** Builds a baseline prediction: the overall average delivery time (34.88 minutes), repeated for every order.
- **Line 5** Computes the baseline's MAE.
- **Line 6** The baseline's $R^2$ is 0 by definition — $R^2$ measures improvement over exactly this baseline.
- **Line 7** Prints the distance-only model's $R^2$.

> <font color='green'>**Result**</font> The baseline misses by 6.42 minutes on average. The distance model misses by only 3.2 minutes and explains 82.1% of the variation in delivery time ($R^2 = 0.821$) — a large improvement over always guessing the average.

### <font color='purple'>Quiz 2</font>

**Question:** A model has MAE = 3.2 minutes and RMSE = 3.92 minutes. What does the gap between them tell you?

**Options:**
- A) The model is wrong because RMSE should always equal MAE
- B) A few orders have noticeably larger misses than the typical order
- C) RMSE is measured in different units than MAE
- D) The gap means the model underfits

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: RMSE ≥ MAE always holds for any set of residuals; they are equal only when every residual has the same size.
- **B)** Correct: RMSE squares residuals before averaging, so a handful of large misses pull it above MAE.
- **C)** Wrong: both are in minutes here, the same unit as the target.
- **D)** Wrong: this gap is about the spread of residual sizes, not about train-versus-validation error, which is what underfitting describes.

---

## <font color='blue'>Topic 3: When the Line Lies</font> `25 min`

> <font color='purple'>**MAE and R² look fine on the data we fit. Would the same numbers hold on orders the model has never seen?**</font>

### <font color='green'>Example: three models, train and test error side by side</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: order_value-only does poorly on both sets; distance-only does well on both; distance plus 80 random columns does very well on train and badly on test. Ask learners which pattern is "overfitting" before revealing.

```python
from sklearn.model_selection import train_test_split

Xtr, Xte, ytr, yte = train_test_split(df, y, test_size=0.25, random_state=7)
print(len(Xtr), len(Xte))
m_under = LinearRegression().fit(Xtr[["order_value"]], ytr)
print("underfit", round(m_under.score(Xtr[["order_value"]], ytr), 3),
      round(m_under.score(Xte[["order_value"]], yte), 3))
```

**Output**

```
90 30
underfit 0.0 -0.002
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Imports the train/test splitter.
- **Line 3** Splits the 120 orders into 90 training rows and 30 held-out test rows.
- **Line 4** Prints the split sizes.
- **Line 5–7** Fits a model on `order_value` alone and prints its $R^2$ on train and on test (`.score` returns $R^2$ for a regressor).

> <font color='green'>**Result**</font> Training $R^2 \approx 0$ and test $R^2 \approx 0$: the feature carries no real signal, so the model is bad everywhere. This is underfitting.

### <font color='green'>Extending it: the good-fit signature</font>

```python
m_good = LinearRegression().fit(Xtr[["distance_km"]], ytr)
print("good fit", round(m_good.score(Xtr[["distance_km"]], ytr), 3),
      round(m_good.score(Xte[["distance_km"]], yte), 3))
```

**Output**

```
good fit 0.793 0.865
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Fits distance-only on the training rows.
- **Line 2–3** Prints train and test $R^2$ (`.score` returns $R^2$ for a regressor).

> <font color='green'>**Result**</font> Train (0.793) and test (0.865) are close together — a model that generalises, not one that memorised the training rows.

### <font color='green'>Extending it: the overfit signature</font>

```python
rng = np.random.default_rng(3)
noise = pd.DataFrame(rng.normal(size=(len(df), 80)),
                      columns=[f"n{i}" for i in range(80)], index=df.index)
dfn = pd.concat([df, noise], axis=1)
feats = ["distance_km"] + list(noise.columns)
m_over = LinearRegression().fit(dfn.loc[Xtr.index, feats], ytr)
print("overfit", round(m_over.score(dfn.loc[Xtr.index, feats], ytr), 3),
      round(m_over.score(dfn.loc[Xte.index, feats], yte), 3))
```

**Output**

```
overfit 0.979 -0.511
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1–3** Builds 80 columns of pure random noise, unrelated to delivery time by construction.
- **Line 4–5** Fits a model on distance plus all 80 noise columns, using the same training rows.
- **Line 6–7** Prints that model's train and test $R^2$.

<p align="center"><img src="images/03_overfit_signature.png" alt="Bar chart comparing train and test R-squared for three models: underfit (order_value only, near 0 on both), good fit (distance_km only, 0.79 train and 0.87 test), and overfit (distance_km plus 80 noise columns, 0.98 train and -0.51 test)" width="900"></p>

> <font color='green'>**Result**</font> The good-fit model scores close to the same on train (0.793) and test (0.865). The 80-noise-column model scores almost perfectly on the rows it was trained on (0.979) and *worse than the baseline* on new rows (-0.511): it has memorised noise rather than learning distance's real effect. That gap between train and test is the signature of overfitting.

### <font color='green'>Extending it: read the residual plot</font>

> <font color='purple'>**Does the distance-only line miss by about the same amount everywhere, or more at some predictions than others?**</font>

```python
pred_full = model1.predict(X1)
resid = y - pred_full
worst = resid.abs().sort_values(ascending=False).index[:3]
print(df.loc[worst, ["order_id", "distance_km", "delivery_time_min"]]
      .assign(predicted=pred_full[worst].round(1), residual=resid[worst].round(1)))
```

**Output**

```
  order_id  distance_km  delivery_time_min  predicted  residual
83  ORD1082          9.6               38.0       28.2       9.8
90  ORD1090         39.0               82.0       72.8       9.2
34  ORD1033         10.8               39.0       30.1       8.9
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1–2** Predicts for every order and computes residuals (actual minus predicted).
- **Line 3** Finds the 3 orders with the largest absolute residual.
- **Line 4–5** Prints those orders with their prediction and residual.

<p align="center"><img src="images/02_residuals.png" alt="Residual plot: predicted delivery time on the x-axis against residual on the y-axis, points scattered around a dashed zero line with no clear funnel shape" width="900"></p>

> <font color='green'>**Result**</font> The residuals scatter fairly evenly above and below 0 across the range of predictions, with no funnel shape opening up — the constant-variance assumption looks reasonable. The three worst misses (8.9–9.8 minutes) are each a single slow or unusually quick order, not a sign that the line is systematically wrong at any particular distance.

> <font color='#b45309'>**Common mistake**</font> Reading a residual plot by eyeballing a handful of large dots. Check the full spread first: does the band of points widen or tilt as predictions grow? Only then look at individual outliers.

### <font color='purple'>Quiz 3</font>

**Question:** A model scores $R^2 = 0.98$ on its training data and $R^2 = -0.51$ on held-out test data. What is the best description of this model?

**Options:**
- A) Underfitting, because the test score is negative
- B) Overfitting, because training error is far lower than test error
- C) A good fit, because the training score is very high
- D) Evidence that regularization is unnecessary

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: underfitting means both train and test error are high; here train error is very low.
- **B)** Correct: a large gap, with training performance much better than test performance, is exactly the overfitting signature.
- **C)** Wrong: a high training score alone says nothing about new data — the test score is what matters for a model that will see new orders.
- **D)** Wrong: this result is the strongest possible argument *for* regularization or fewer features, not against it.

---

## <font color='blue'>Topic 4: Tame the Model</font> `20 min`

> <font color='purple'>**The four-feature model had three coefficients close to 0. Can we make that automatic instead of checking by eye?**</font>

### <font color='green'>Example: Ridge shrinks every coefficient a little</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: all four coefficients move slightly toward 0 compared with plain linear regression, but none become exactly 0.

```python
from sklearn.linear_model import Ridge

ridge = Ridge(alpha=10.0).fit(Xm, y)
for name, coef in zip(feat_cols, ridge.coef_):
    print(name, round(coef, 4))
```

**Output**

```
distance_km 1.5052
order_value -0.0014
item_count 0.6278
discount_amount -0.0048
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Imports Ridge regression.
- **Line 3** Fits Ridge with a regularization strength of 10 on the same four features.
- **Line 4–5** Prints each shrunk coefficient.

> <font color='green'>**Result**</font> Compared with plain linear regression (1.51, -0.0016, 0.6962, -0.0047), every Ridge coefficient moved slightly toward 0 — most noticeably `item_count` (0.6962 → 0.6278) — but none were zeroed out.

### <font color='green'>Extending it: Lasso can zero a coefficient out completely</font>

> <font color='purple'>**What happens with Lasso instead of Ridge, at a similar strength?**</font>

```python
from sklearn.linear_model import Lasso

lasso = Lasso(alpha=5.0, max_iter=10000).fit(Xm, y)
for name, coef in zip(feat_cols, lasso.coef_):
    print(name, round(coef, 4))
```

**Output**

```
distance_km 1.3379
order_value 0.0005
item_count 0.0
discount_amount -0.0073
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Imports Lasso regression.
- **Line 3** Fits Lasso with regularization strength 5 on the same four features.
- **Line 4–5** Prints each coefficient.

<p align="center"><img src="images/04_ridge_lasso_coefs.png" alt="Grouped bar chart of OLS, Ridge and Lasso coefficients for distance_km, order_value, item_count and discount_amount, showing Lasso zeroing out item_count" width="900"></p>

> <font color='green'>**Result**</font> Lasso sets `item_count`'s coefficient to exactly 0 — it has effectively removed that feature from the model — while Ridge only ever shrank it. `distance_km` stays clearly the largest coefficient under both methods.

> <font color='#b45309'>**Common mistake**</font> Assuming a larger alpha always helps. Too large an alpha shrinks even the useful `distance_km` coefficient toward 0 and the model underfits; alpha is chosen by checking validation error, the same way Topic 3 checked train-versus-test $R^2$.

### <font color='purple'>Quiz 4</font>

**Question:** Ridge and Lasso are both fit on the same four features with a similar regularization strength. Lasso's `item_count` coefficient is exactly 0.0; Ridge's is 0.6278. What does this difference show?

**Options:**
- A) Ridge made an error and should also be 0
- B) Lasso can shrink a weak feature's coefficient all the way to 0; Ridge only shrinks toward 0
- C) item_count is not present in the Ridge model
- D) Lasso and Ridge must always agree on every coefficient

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: both results are correct for their own method; they are not expected to match.
- **B)** Correct: this is the defining difference between the two penalties — Lasso can perform feature selection by zeroing out coefficients, Ridge cannot.
- **C)** Wrong: `item_count` is in both feature tables; only its Ridge coefficient happens to be non-zero.
- **D)** Wrong: the two penalties shrink coefficients differently by design, so disagreement on a weak feature is expected and informative.

---

## <font color='blue'>Closing: Outcome & Summary</font> `15 min`

Back to the problem: what should the app show for an order 15 km away? We answer it using each topic once.

> <font color='purple'>**1. Which feature actually drives delivery time?**</font>

Topic 1 showed `distance_km` correlates at 0.906 with delivery time, while `order_value`, `item_count` and `discount_amount` correlate at 0.029, 0.041 and -0.183 — close to nothing. The fitted line is $\hat{y} = 13.69 + 1.51x$.

> <font color='purple'>**2. How good is that line, honestly?**</font>

```python
pred15 = model1.predict(pd.DataFrame({"distance_km": [15]}))
print(round(pred15[0], 2))
```

**Output**

```
36.42
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Asks the fitted single-feature model for its prediction at 15 km (Topic 1's model).
- **Line 2** Prints it to 2 decimals.

Topic 2 and Topic 3 showed this isn't just a hopeful number: MAE is 3.2 minutes, $R^2$ is 0.821 against a baseline that would miss by 6.42 minutes, and the train/test split (0.793 vs 0.865) confirms the fit holds up on orders the model never saw — unlike the 80-noise-column model, which scored 0.979 on train and -0.511 on test.

> <font color='purple'>**3. Should the four-feature model replace the simple one?**</font>

Topic 4's Ridge and Lasso results say no: three of the four extra coefficients are near 0, and Lasso zeroed `item_count` out entirely. The simpler distance-only model is not just easier to explain — it is not leaving real signal on the table.

<p align="center"><img src="images/01_distance_vs_time.png" alt="Scatter plot of delivery time against distance with the fitted line and the 15 km prediction of 36.4 minutes" width="900"></p>

### <font color='green'>Outcome</font>

| | Fixed guess ("30–40 min") | Distance model |
|:--|:-:|:-:|
| Prediction for a 15 km order | 30–40 (unchanged by distance) | 36.4 minutes |
| MAE across all 120 orders | 6.42 minutes (baseline) | 3.2 minutes |
| $R^2$ | 0.000 | 0.821 |

> <font color='green'>**Therefore,**</font> the app should show a distance-based estimate — about 36 minutes for a 15 km order — rather than one fixed window for the whole city. It is roughly twice as accurate as always guessing the average, and that accuracy holds on orders the model has not seen.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll next to the Outcome table: compare learners' guesses for a 15 km order with the model's 36.4 minutes.

### <font color='green'>Summary</font>

| Learning objective | Takeaway |
|:--|:--|
| Train a multiple regression | `LinearRegression().fit(X, y)` with several numeric columns in `X` gives one weight per feature |
| MAE and RMSE | MAE is the average miss in minutes; RMSE weights large misses more |
| $R^2$ vs baseline | $R^2$ measures improvement over always predicting the mean; 0.821 here is a large improvement |
| Overfitting vs underfitting | Underfitting: poor on train and test alike. Overfitting: near-perfect on train, far worse than baseline on test |
| Residual plot | An even scatter around 0 with no funnel shape supports the constant-variance assumption |
| Ridge vs Lasso | Ridge shrinks every coefficient a little; Lasso can shrink a weak one to exactly 0 |
| **Practical value** | A distance-based estimate replaces a one-size-fits-all promise with a number the data actually supports, and regularization protects it from being thrown off by weak extra columns |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
