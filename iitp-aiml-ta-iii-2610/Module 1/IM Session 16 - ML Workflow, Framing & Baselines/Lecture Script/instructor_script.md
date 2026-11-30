# <font color='#1d4ed8'>Lecture Script: ML Workflow, Framing & Baselines</font>

---

## <font color='blue'>Agenda</font>

The lecture runs as four topics. Each topic ends with a quiz.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Name the stages of an ML project, then frame one real question as an ML task | Describe the stages of an ML workflow from problem framing to deployment<br>Convert a business question into an ML task naming target, features and unit of analysis | 25 |
| 2 | Tell regression and classification apart by looking at a target column | Classify a supervised problem as regression or classification from its target variable | 20 |
| 3 | Run the fit/transform/predict interface on real, imperfect data | Apply the fit, predict and transform interface of a scikit-learn estimator | 35 |
| 4 | Split the data three ways, then force a model to beat a baseline | Construct a three-way train, validation and test split for model selection<br>Construct a baseline predictor that a trained model must beat | 25 |
| — | Closing: Outcome & Summary | | 15 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> This session opens Module 2 on the exact same Patna orders dataset Module 1 explored. Session 7.1 described what already happened in that data; today's question is what will happen next.

---

## <font color='blue'>Scenario</font>

Module 1 ended with a clean, explorable Patna orders dataset and a working pipeline that pulls, cleans and charts it. A dispatcher reading that dashboard can see which past deliveries ran late — but she still has to guess, order by order, which of today's deliveries will run late next.

That guess is exactly what Module 2 turns into a question a model can answer.

> <font color="red">**🎯 Instructor Note**</font> Same invented Masai FoodFinder Sandbox data from Sessions 7.1–7.2: 120 Patna-area orders, with 14 ratings deliberately left missing — this session reuses that gap rather than inventing new data.

---

## <font color='blue'>Problem Statement</font>

The dispatcher's actual request is loose: "tell me which orders are going to be a problem." That sentence has no target column, no feature list, and no definition of "a problem" — it cannot be handed to any model as it stands.

> <font color='purple'>**Before any scikit-learn code gets written, what exact, nameable thing is the model being asked to predict — and from what?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "Can you fit a model directly on the sentence 'tell me which orders are a problem'?" Give 30 seconds; the Closing confirms why the answer is no.

---

## <font color='blue'>What We Will Use</font>

One dataset, carried through four questions: what are the steps, what exactly are we predicting, which scikit-learn interface fits, and what must the result beat.

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | Plain Python lists and dicts | Name the workflow's stages, then pin down target, features and unit of analysis |
| 2 | `.dtype`, `.nunique()` | Read a target column to decide regression or classification |
| 3 | `SimpleImputer`, `LinearRegression`, `Pipeline` | Run fit, transform and predict on data that still has 14 missing ratings |
| 4 | `train_test_split`, `DummyRegressor`, `mean_absolute_error` | Split three ways, then prove the real model beats a baseline |

---

## <font color='blue'>How: From Description to Prediction</font>

```mermaid
flowchart LR
    A["Topic 1<br>Frame the task"] --> B["Topic 2<br>Regression or classification?"]
    B --> C["Topic 3<br>fit / transform / predict"]
    C --> D["Topic 4<br>Split &amp; beat a baseline"]
    D --> E["Closing<br>A model worth deploying"]
    style A fill:#dbeafe,stroke:#2563eb
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#fef3c7,stroke:#d97706
    style D fill:#ede9fe,stroke:#7c3aed
    style E fill:#fee2e2,stroke:#dc2626
```

---

## <font color='blue'>Topic 1: Name the Stages, Then Frame One Real Question</font> `25 min`

> <font color='purple'>**Between "we have data" and "we have a trained model," what has to happen, in what order?**</font>

### <font color='green'>Example: the stages of an ML workflow</font>

> <font color='purple'>**If any one of these stages is skipped, which later stage breaks first?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: a numbered list of 7 stages, printed in a fixed order, ending at deployment.

```python
workflow_stages = [
    "Frame the question", "Collect & clean data", "Engineer features",
    "Split data", "Train a model", "Evaluate against a baseline", "Deploy & monitor"
]
for i, stage in enumerate(workflow_stages, 1):
    print(f"{i}. {stage}")
```

**Output**

```
1. Frame the question
2. Collect & clean data
3. Engineer features
4. Split data
5. Train a model
6. Evaluate against a baseline
7. Deploy & monitor
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1-4** list the 7 stages in the order a real project moves through them — notably, "frame the question" comes before any data work, not after.
- **Lines 5-6** print each stage numbered, showing the order is fixed, not a loose checklist.

> <font color='green'>**Result**</font> "Collect & clean data" (Module 1's entire focus) is stage 2 of 7 — a reminder that Sessions 7.1 and 7.2 covered necessary groundwork, not the whole project.

### <font color='green'>Extending it: turning the dispatcher's sentence into stage 1</font>

> <font color='purple'>**What does "tell me which orders are a problem" become once it has a named target, features, and a unit of analysis?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask the room to propose a target before revealing the dict below. Expected: most will propose something close to `delivery_time_min`.

```python
task = {
    "business_question": "Will this delivery run late enough to need a dispatcher's attention?",
    "target": "delivery_time_min",
    "features": ["order_value", "rating"],
    "unit_of_analysis": "one restaurant order",
}
print(task)
```

**Output**

```
{'business_question': "Will this delivery run late enough to need a dispatcher's attention?", 'target': 'delivery_time_min', 'features': ['order_value', 'rating'], 'unit_of_analysis': 'one restaurant order'}
```

#### <font color='#c2410c'>Code Explanation</font>

- **`target`** is the one column the model will learn to predict — picked here as `delivery_time_min`, the exact column Session 7.1 already explored.
- **`features`** are the columns the model is allowed to look at to make that prediction — never the target itself.
- **`unit_of_analysis`** names what one row represents — here, one order, not one restaurant or one day.

> <font color='green'>**Result</font>** The vague sentence now has a named target, a feature list, and a stated unit of analysis — the minimum a model needs before any code can be fit.

> <font color='#b45309'>**Common mistake**</font> Treating "features" as "every column in the dataset." `restaurant_name` and `order_id` are columns too, but neither belongs in `features` for this task — an id doesn't generalize, and naming the restaurant leaks information a dispatcher wouldn't have in advance for a brand-new order.

### <font color='purple'>Quiz 1</font>

**Question:** A dispatcher says "tell me which orders are a problem." Which piece is still missing before this can become an ML task?

**Options:**
- A) A named target column, a feature list, and a unit of analysis
- B) A faster computer to run the code on
- C) A bigger dataset than the 120 orders already collected
- D) A chart showing the orders

**Correct Answer:** A

**Explanation:**
- **A)** Correct. Topic 1's `task` dict is exactly what turns the loose sentence into something `scikit-learn` can be pointed at — a target, features, and a unit of analysis.
- **B)** Nothing about compute speed is blocking this task from being framed; the dataset is small (120 rows).
- **C)** More rows don't supply a target or feature list by themselves — framing has to happen regardless of dataset size.
- **D)** A chart can inform the choice of target, but it isn't itself a target, feature list, or unit of analysis.

---

## <font color='blue'>Topic 2: Tell Regression and Classification Apart</font> `20 min`

> <font color='purple'>**`delivery_time_min` and a dispatcher's "is this order late?" flag are both valid targets — are they the same kind of ML task?**</font>

### <font color='green'>Example: reading two candidate target columns</font>

> <font color='purple'>**What does the number of distinct values a target column takes tell you about which kind of task it is?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `delivery_time_min` shows many distinct float values (regression); a derived late/not-late flag shows exactly 2 (classification).

```python
import pandas as pd

df = pd.read_csv("data/zomato_style_orders.csv")
is_late = (df["delivery_time_min"] > 40).astype(int)

print("delivery_time_min:", df["delivery_time_min"].dtype, df["delivery_time_min"].nunique(), "distinct values")
print("is_late:", is_late.dtype, is_late.nunique(), "distinct values ->", is_late.value_counts().to_dict())
```

**Output**

```
delivery_time_min: float64 32 distinct values
is_late: int64 2 distinct values -> {0: 98, 1: 22}
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 4** `is_late` is a new column derived from the same `delivery_time_min`, turning a continuous value into a yes/no flag at a 40-minute cutoff.
- **Lines 6-7** `.nunique()` on each candidate target shows the real difference: 32 distinct float values versus exactly 2 integer values.

> <font color='green'>**Result**</font> `delivery_time_min` (32 distinct values, a continuous float) is a **regression** target; `is_late` (exactly 2 distinct values) is a **classification** target — the same orders, two different kinds of task.

### <font color='green'>Extending it: what changes downstream once the task type is picked</font>

> <font color='purple'>**If the dispatcher actually wants a yes/no flag, does today's Topic 3 model still work unchanged?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask the room: would `LinearRegression`, which outputs a number, be the right estimator for a 2-value target? Expected: no — a classification target needs a classifier, not a regressor.

#### <font color='#c2410c'>Logic Explanation</font>

- A regression target asks "how much" or "how long" — its predictions are numbers that can fall anywhere in a range.
- A classification target asks "which category" — its predictions are one of a fixed, countable set of labels.
- Picking the wrong family doesn't just under-perform; `LinearRegression` would output a number like `0.37` for `is_late`, which isn't a valid answer to "late or not" without an extra decision step a classifier already builds in.

> <font color='green'>**Result**</font> This session's chosen target, `delivery_time_min`, is confirmed as regression — exactly what justifies using `LinearRegression` in Topic 3, rather than a classifier.

> <font color='#b45309'>**Common mistake**</font> Deciding regression vs. classification from the column's data type alone. An integer column like `is_late` (0/1) is classification, but so would a text column of 3 city names be — the deciding question is how many distinct categories the target has, not whether it's stored as a number.

### <font color='purple'>Quiz 2</font>

**Question:** `delivery_time_min` has 32 distinct float values across 120 orders. `is_late` has exactly 2. What does this tell you?

**Options:**
- A) Both are regression targets, since both started as numbers
- B) Both are classification targets, since both come from the same column
- C) `is_late` is a classification target; `delivery_time_min` is a regression target
- D) Neither can be used as a target without more data

**Correct Answer:** C

**Explanation:**
- **A)** `is_late` is stored as an integer, but with only 2 distinct values it names categories, not a measurable quantity.
- **B)** Sharing an origin column doesn't make two targets the same task type — `is_late` was deliberately derived to have only 2 values.
- **C)** Correct. A 2-value target fits a fixed set of categories (classification); a 32-value continuous target does not (regression).
- **D)** Both targets already have 120 real values each — task type is a property of the target's values, not the row count.

---

## <font color='blue'>Topic 3: Run fit, Transform and Predict on Real, Imperfect Data</font> `35 min`

> <font color='purple'>**Session 7.1 found 14 missing ratings in this exact dataset. Can a model be fit at all while those are still missing?**</font>

### <font color='green'>Example: SimpleImputer and LinearRegression inside one Pipeline</font>

> <font color='purple'>**What does `.fit()` actually do differently to the imputer step versus the model step?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the pipeline fits without error despite the 14 missing ratings, and produces 5 real delivery-time predictions.

```python
from sklearn.impute import SimpleImputer
from sklearn.linear_model import LinearRegression
from sklearn.pipeline import Pipeline

X = df[["order_value", "rating"]]
y = df["delivery_time_min"]

pipe = Pipeline([("impute", SimpleImputer(strategy="mean")), ("model", LinearRegression())])
pipe.fit(X, y)
print(pipe.predict(X.head(5)).round(1))
```

**Output**

```
[37.  33.3 32.8 33.3 34.8]
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 5-6** `X` is the two features from Topic 1's framing; `y` is the target, with its 14 missing ratings still sitting inside `X`, untouched.
- **Line 8** `Pipeline` chains two steps: `SimpleImputer` first, `LinearRegression` second — each step's output becomes the next step's input.
- **Line 9** `.fit()` does two different jobs here: the imputer **learns** a fill value (the mean rating), while the regressor **learns** coefficients. Both happen in one call.
- **Line 10** `.predict()` **transforms** new rows through the fitted imputer first, then feeds the result into the fitted regressor.

> <font color='green'>**Result**</font> The model fits and predicts cleanly on data that still has 14 missing ratings — `SimpleImputer` filled every gap with the training mean before `LinearRegression` ever saw the column.

### <font color='green'>Extending it: what fit vs. transform actually learned</font>

> <font color='purple'>**What number did the imputer actually fill those 14 missing ratings with?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask for a prediction before revealing: will the model lean more heavily on `order_value` or on `rating`?

```python
model = pipe.named_steps["model"]
print("coefficients (order_value, rating):", model.coef_.round(4))
print("intercept:", round(model.intercept_, 2))
```

**Output**

```
coefficients (order_value, rating): [ 0.0004 -2.8038]
intercept: 46.68
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** `model.coef_` shows each feature's weight: `order_value` barely moves the prediction (0.0004 per rupee), while each extra rating point lowers predicted delivery time by about 2.8 minutes.
- **Line 3** `intercept_` is the predicted delivery time when both features are 0 — a baseline the coefficients then adjust.

> <font color='green'>**Result</font>** The fitted model leans almost entirely on `rating`, not `order_value` — a finding a dispatcher could not have gotten from Session 7.1's correlation table alone, since that table used all 120 rows, 14 of them still missing a rating.

> <font color='#b45309'>**Common mistake**</font> Calling `.fit_transform()` on the full dataset before splitting into train and test. That would let the imputer's mean "see" rows it should never have access to yet — Topic 4 fits this same pipeline only on the training split, for exactly that reason.

### <font color='purple'>Quiz 3</font>

**Question:** Inside `pipe.fit(X, y)`, what does the `SimpleImputer` step actually learn?

**Options:**
- A) The final delivery-time predictions for every order
- B) A fill value (here, the mean rating) to use on any missing values it sees
- C) Which features to drop from the dataset
- D) The coefficients of the linear regression

**Correct Answer:** B

**Explanation:**
- **A)** Predictions come from the `LinearRegression` step, after the imputer has already run — not from the imputer itself.
- **B)** Correct. `SimpleImputer(strategy="mean")` learns one number per column during `.fit()` — here, the mean of the non-missing ratings — and reuses it on every transform.
- **C)** `SimpleImputer` fills missing values; it never removes a feature column from the pipeline.
- **D)** Coefficients belong to the `LinearRegression` step, the second link in the pipeline, not to the imputer.

---

## <font color='blue'>Topic 4: Split Three Ways, Then Force a Model to Beat a Baseline</font> `25 min`

> <font color='purple'>**Topic 3's model was fit and evaluated on the very same 120 rows. What's wrong with trusting that number?**</font>

### <font color='green'>Example: a three-way split with a fixed seed</font>

> <font color='purple'>**Why three splits instead of the usual train/test two?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 84 training rows, 18 validation rows, 18 test rows — the same three sizes every time this cell reruns, because of the fixed seed.

```python
from sklearn.model_selection import train_test_split

X_train, X_temp, y_train, y_temp = train_test_split(X, y, test_size=0.30, random_state=42)
X_val, X_test, y_val, y_test = train_test_split(X_temp, y_temp, test_size=0.50, random_state=42)
print(X_train.shape, X_val.shape, X_test.shape)
```

**Output**

```
(84, 2) (18, 2) (18, 2)
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** the first split carves off 30% as `X_temp` — not yet the final test set.
- **Line 4** the second split cuts that 30% exactly in half: 15% becomes validation, 15% becomes test.
- **`random_state=42`** on both calls is what makes the exact same 84/18/18 rows get picked every time this script reruns.

> <font color='green'>**Result</font>** Three separate sets now exist: train (to fit), validation (to compare models and tune choices), and test (touched only once, at the very end) — never the same 120 rows used for both fitting and judging.

### <font color='green'>Extending it: a baseline the real model has to beat</font>

> <font color='purple'>**If a model predicted the same single number for every order, what's the simplest number to pick — and how wrong would that be?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask the room to guess which number wins before revealing: the training mean, or Topic 3's actual pipeline?

```python
from sklearn.dummy import DummyRegressor
from sklearn.metrics import mean_absolute_error

baseline = DummyRegressor(strategy="mean").fit(X_train, y_train)
model = Pipeline([("impute", SimpleImputer(strategy="mean")), ("model", LinearRegression())]).fit(X_train, y_train)

baseline_mae = mean_absolute_error(y_val, baseline.predict(X_val))
model_mae = mean_absolute_error(y_val, model.predict(X_val))
print(f"baseline MAE: {baseline_mae:.2f}  |  model MAE: {model_mae:.2f}")
```

**Output**

```
baseline MAE: 4.20  |  model MAE: 4.01
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 4** `DummyRegressor(strategy="mean")` predicts the exact same number — the training set's mean delivery time — for every single validation row, regardless of its features.
- **Lines 5, 7-8** both models are fit only on `X_train`/`y_train`, then judged on the same untouched `X_val`/`y_val`, so the comparison is fair.

> <font color='green'>**Result</font>** The trained model's error (4.01 minutes) is lower than the baseline's (4.20 minutes) — a real, if modest, win. A dispatcher now has a documented reason to trust this model over "just guess the average," which is exactly what Topic 4's baseline step exists to prove.

> <font color='#b45309'>**Common mistake**</font> Treating validation-set performance as the final word, then reporting that same number as the project's headline result. The test set — untouched until now — exists precisely so one more honest check happens before the model ships; using it on every tuning attempt destroys that guarantee.

### <font color='purple'>Quiz 4</font>

**Question:** A trained model gets an MAE of 4.01 minutes on the validation set. A `DummyRegressor` predicting the training mean gets 4.20. What does this comparison establish?

**Options:**
- A) The dataset is too small to trust either number
- B) The dummy regressor should be used instead, since its number is rounder
- C) The model should be tested on the training set to confirm the result
- D) The trained model earns a documented, if modest, edge over simply guessing the average

**Correct Answer:** D

**Explanation:**
- **A)** Both numbers come from the same real, if modest, 18-row validation set — small, but not invalid for this comparison.
- **B)** "Rounder" isn't a performance measure; the dummy's MAE (4.20) is worse, not better, than the model's (4.01).
- **C)** Testing on the training set is exactly the mistake Topic 4 is built to avoid — it was already used to fit the model.
- **D)** Correct. Beating a clearly-defined baseline, even narrowly, is the documented evidence that justifies shipping the trained model instead of a constant guess.

---

## <font color='blue'>Closing: Outcome & Summary</font> `15 min`

> <font color='purple'>**1. Going back to the Problem Statement: can "tell me which orders are a problem" be handed to scikit-learn as it stands?**</font>

No — Topic 1 showed exactly what was missing: a named target (`delivery_time_min`), a feature list, and a unit of analysis (one order).

> <font color='purple'>**2. And does the final model's validation score actually mean anything on its own?**</font>

```python
summary = {
    "workflow_staged": True,
    "task_named": True,
    "task_type_confirmed": "regression",
    "beats_baseline": True,
    "test_set_still_untouched": True,
}
print(summary)
```

**Output**

```
{'workflow_staged': True, 'task_named': True, 'task_type_confirmed': 'regression', 'beats_baseline': True, 'test_set_still_untouched': True}
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1-7** restate each Topic's outcome as a flag — including that the test set from Topic 4 was deliberately never touched this session, ready for a true final check later.

### <font color='green'>Outcome</font>

| | The Problem Statement's loose request | Today's framed, tested task |
|:--|:-:|:-:|
| Target | Not named | `delivery_time_min` (regression, confirmed in Topic 2) |
| Missing data | Blocks any fit attempt | Handled inside the pipeline by `SimpleImputer` |
| Evaluation set | None — "trust me, it looks right" | Train/validation/test, fixed seed, test still untouched |
| Is it worth deploying? | Unanswerable | Yes — beats a mean-guessing baseline by 0.19 minutes MAE |

> <font color='green'>**Therefore,**</font> Module 1's clean, explorable dataset has become Module 2's first real, evaluated model — framed, fit despite missing data, and proven better than the simplest possible guess.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll: no, a model cannot be fit directly on a loose sentence — framing it first is what every later Topic in this session depended on.

### <font color='green'>Summary</font>

| Learning objective | Takeaway |
|:--|:--|
| Describe the stages of an ML workflow | Framing comes first, deployment comes last — skipping a stage breaks whichever one depends on it |
| Convert a business question into an ML task | Name a target, a feature list, and a unit of analysis before writing any model code |
| Classify regression vs. classification | Count the target's distinct values: many and continuous is regression, few and fixed is classification |
| Apply fit, transform and predict | `.fit()` lets each pipeline step learn from training data; `.predict()` reuses what every step learned, in order |
| Construct a train/validation/test split | A fixed seed makes the same three sets reappear every rerun; the test set stays untouched until the very end |
| Construct a baseline a model must beat | A constant guess (the training mean) is the lowest bar a trained model has to clear to be worth deploying |
| **Practical value** | This is the exact difference between "I built a model" and "I can show this model is worth trusting" |

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
