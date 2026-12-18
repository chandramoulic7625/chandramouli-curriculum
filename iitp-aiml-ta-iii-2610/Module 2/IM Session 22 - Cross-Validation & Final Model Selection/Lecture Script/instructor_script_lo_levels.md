# <font color='#1d4ed8'>Lecture Script: Cross-Validation & Final Model Selection</font>

---

## <font color='blue'>Topics and LO Levels</font>

> <font color="red">**🎯 Instructor Note**</font> The level of each LO comes from the LO bank. **Level 3 (Apply)**: learners do it themselves today. **Level 2 (Understand)**: learners explain it; no coding task. **Level 5 (Evaluate)**: learners make a decision and defend it with evidence.

| Topic | LO_ID | Learning objective | Level | Type |
|:-:|:--|:--|:-:|:-:|
| 1 | MLFOUND-015 | Apply k-fold cross-validation to obtain a stable estimate of model performance | 3 | Apply |
| 2 | MLEVAL-022 | Compute cross-validated scores for two candidate models under an identical fold scheme | 3 | Apply |
| 3 | MLEVAL-024 | Interpret the spread of cross-validation fold scores as evidence of score stability | 2 | Understand |
| 4 | MLEVAL-042 | Select a final model from a metric table, justifying by score margin against model complexity | 5 | Evaluate |
| 5 | MLOPS-002 | Write a fitted model to disk as a serialised artifact | 3 | Apply |
| 5 | STORY-009 | Rewrite a technical finding in language a non-specialist reader can act on | 3 | Apply |

> <font color="red">**🎯 Instructor Note**</font> MLEVAL-042 is a new code that isn't in the LO bank yet. Its level (5) is set from its verb, "select … justifying", which the bank puts at level 5 for every other LO.

Not today's LOs, so mention only briefly: how `cross_val_score` works inside, choosing k, and other ways to save a model (`pickle`).

---

## <font color='blue'>Agenda</font>

The lecture runs as five topics. Each topic ends with an **optional** quiz, which is not counted in the planned minutes; use it if time allows. The content below is planned for 104 minutes (about 87%). The remaining 16 minutes are buffer time, so planned content plus buffer makes the full 120 minutes.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | One split isn't enough: k-fold | Apply k-fold cross-validation to obtain a stable estimate of model performance | 22 |
| 2 | Two models, identical folds | Compute cross-validated scores for two candidate models under an identical fold scheme | 18 |
| 3 | Read the spread | Interpret the spread of cross-validation fold scores as evidence of score stability | 9 |
| 4 | Choose the final model | Select a final model from a metric table, justifying by score margin against model complexity | 17 |
| 5 | Save it, then explain it | Write a fitted model to disk as a serialised artifact<br>Rewrite a technical finding in language a non-specialist reader can act on | 26 |
| — | Closing: Outcome & Summary | | 12 |
| | **Planned content** | | **104** |
| — | Buffer: edge cases and doubts, picked by the IM | | 16 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: Topic 3 is short on purpose, because learners only need to explain the spread. Topic 5 is the longest because it holds two hands-on tasks: saving the model and writing the plain-language summary. The 16-minute buffer has no set content. Use it for edge cases and doubts you choose, as they come up during the session. If it isn't needed, finish with open doubts.

---

## <font color='blue'>Scenario</font>

Last session's random forest caught all 3 cancelled test orders with only 3 false alarms, on one train/test split. Today's question: was that split lucky, and is the forest really better than the simpler logistic regression?

| What the last session left unchecked | What this session tackles |
|:--|:--|
| One split's score was treated as the model's "true" performance | Five different folds of the same data, each scored the same way |
| Models were compared on a single test set of 30 orders, with only 3 cancellations | Logistic regression, the forest and a tree compared fairly, on identical folds |

> <font color="red">**🎯 Instructor Note**</font> We use the same 120 invented Patna orders (`data/patna_orders_full.csv`) and the same `is_cancelled` target as the last two sessions: 12 of the 120 orders were cancelled.

---

## <font color='blue'>Problem Statement</font>

A teammate re-runs last session's exact random forest, with the exact same settings, but splits the data with a different seed. Its recall swings from a perfect 1.0 down to 0.0, depending only on which orders landed in the test set.

> <font color='purple'>**If the same model can look brilliant or useless depending only on the split, how do you ever trust a reported score, and pick a model to ship?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "Can the exact same model score both 1.0 and 0.0 on recall, with nothing changed but the train/test split?" Give learners 30 seconds to respond in chat. Reveal the answer in the Closing.

---

## <font color='blue'>What We Will Use</font>

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | `StratifiedKFold`, `cross_val_score` | Scores a model on 5 folds and reports the mean **and** the spread |
| 2 | One shared `skf` object | Gives every model exactly the same 5 folds |
| 3 | `std` of the fold scores | Says how much a score moves from fold to fold |
| 4 | A metric table: mean, std, margin, complexity | Turns scores into a defended choice |
| 5 | `joblib.dump`, `joblib.load` | Saves the fitted model to a file that loads in a fresh session |

> <font color='#b45309'>**Watch out for**</font>
> - A single split's score is one draw from many possible scores, not the model's one "true" number.
> - With 12 cancellations in 120 orders, each fold holds only 2 or 3 of them, so fold scores jump in steps of 0.33 or 0.5.
> - Report the spread **next to** the mean. A mean on its own hides how unstable it is.
> - Two models must be scored on the **same** folds, or one may simply get easier folds.
> - A higher mean is not a win if the margin is smaller than the spread.

---

## <font color='blue'>How: Walking Through Cross-Validation and Selection</font>

```mermaid
flowchart LR
    A["Topic 1<br>k-fold CV"] --> B["Topic 2<br>Identical folds"]
    B --> C["Topic 3<br>Read the spread"]
    C --> D["Topic 4<br>Choose the model"]
    D --> E["Topic 5<br>Save and explain"]
    E --> F["Closing<br>Was the forest really the winner?"]
    style A fill:#dcfce7,stroke:#16a34a
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#fef3c7,stroke:#d97706
    style D fill:#ede9fe,stroke:#7c3aed
    style E fill:#dcfce7,stroke:#16a34a
    style F fill:#fee2e2,stroke:#dc2626
```

> <font color="red">**🎯 Instructor Note**</font> Green boxes are level 3 topics, where learners do the task themselves. The amber box is level 2, where learners only explain. The purple box is level 5, where learners make and defend a decision.

---

## <font color='blue'>Topic 1: One Split Isn't Enough: k-Fold</font> `22 min`

> **MLFOUND-015 · Level 3.** By the end, every learner should have run k-fold cross-validation and reported the spread alongside the mean, not the mean alone.

> <font color='purple'>**Last session's forest scored recall 1.0. Would it score that on a different split of the same 120 orders?**</font>

### <font color='green'>Example: the exact same forest on six different splits</font>

**Predict before running: Will recall stay close to 1.0?**

> <font color="red">**🎯 Instructor Note**</font> Most learners will guess yes, since nothing about the model changes. Only the split's `random_state` changes.

```python
import pandas as pd
import numpy as np
from sklearn.model_selection import train_test_split
from sklearn.ensemble import RandomForestClassifier
from sklearn.metrics import recall_score

df = pd.read_csv("data/patna_orders_full.csv")
feats = ["distance_km", "order_value", "item_count", "discount_amount"]
X, y = df[feats], df["is_cancelled"]

recalls = []
for rs in [11, 1, 2, 3, 4, 5]:
    Xtr, Xte, ytr, yte = train_test_split(X, y, test_size=0.25, random_state=rs, stratify=y)
    rf = RandomForestClassifier(n_estimators=100, max_depth=3, min_samples_leaf=3, random_state=7, class_weight="balanced")
    rf.fit(Xtr, ytr)
    recalls.append(round(recall_score(yte, rf.predict(Xte), zero_division=0), 3))
print(recalls)
```

**Output**

```
[1.0, 1.0, 0.0, 0.333, 0.667, 0.333]
```

<p align="center"><img src="images/01_split_instability.png" alt="Bar chart showing the same random forest model's test recall swinging from 1.0 down to 0.0 across 6 different train/test splits" width="900"></p>

#### <font color='#c2410c'>Code Explanation</font>

- **Line 7–9** Loads the same 120 orders and 4 features as the last two sessions.
- **Line 11–12** Tries six split seeds. Seed 11 is last session's split.
- **Line 13–15** Splits, then trains the identical forest from last session.
- **Line 16–17** Records and prints test recall for each split.

> <font color='green'>**Result**</font> The same model scores anywhere from 0.0 to 1.0. Each test set has only 3 cancellations, so catching one more or one fewer moves recall by 0.33. A single split is a coin flip, not a measurement.

### <font color='green'>Extending it: 5-fold cross-validation</font>

> <font color='purple'>**What if every order is tested exactly once, across 5 folds, and we report all 5 scores?**</font>

```python
from sklearn.model_selection import StratifiedKFold, cross_val_score

skf = StratifiedKFold(n_splits=5, shuffle=True, random_state=7)
rf = RandomForestClassifier(n_estimators=100, max_depth=3, min_samples_leaf=3, random_state=7, class_weight="balanced")
rf_scores = cross_val_score(rf, X, y, cv=skf, scoring="recall")
print(rf_scores.round(3), "mean", round(rf_scores.mean(), 3), "std", round(rf_scores.std(), 3))
```

**Output**

```
[0.5   0.    0.5   0.667 0.   ] mean 0.333 std 0.279
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** Builds 5 folds of 24 orders. `StratifiedKFold` puts 2 or 3 cancellations in every fold; `shuffle=True` with a fixed `random_state` makes the folds reproducible.
- **Line 4** The same forest as before.
- **Line 5** For each fold: train on the other 4 folds (96 orders), score recall on this fold. Returns 5 scores.
- **Line 6** Prints the 5 scores, their mean and their spread (standard deviation).

> <font color='green'>**Result**</font> Across all 120 orders, the forest's recall averages 0.333, with a spread of 0.279. Last session's 1.0 was a lucky split. The honest report is **0.333 ± 0.279**, not "1.0".

> <font color='#b45309'>**Common mistake**</font> Printing only `rf_scores.mean()`. A mean of 0.333 could come from five folds near 0.333 or from folds ranging 0 to 0.667. The spread tells you which.

### <font color='green'>Student try</font> `6 min`

Cross-validate last session's depth-3 tree, `DecisionTreeClassifier(max_depth=3, min_samples_leaf=5, random_state=7, class_weight="balanced")`, using the same `skf`. Print its 5 recall scores, their mean and their std, each rounded to 3 places.

> <font color="red">**🎯 Instructor Note**</font> This checks MLFOUND-015: the spread must be reported next to the mean. Keep `tree_scores`, because learners use it again in Topic 2. Solution:

```python
from sklearn.tree import DecisionTreeClassifier

tree = DecisionTreeClassifier(max_depth=3, min_samples_leaf=5, random_state=7, class_weight="balanced")
tree_scores = cross_val_score(tree, X, y, cv=skf, scoring="recall")
print(tree_scores.round(3), "mean", round(tree_scores.mean(), 3), "std", round(tree_scores.std(), 3))
```

**Output**

```
[0.5   0.    0.    0.667 0.333] mean 0.3 std 0.267
```

### <font color='purple'>Quiz 1 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Which report of a model's cross-validated recall is the most complete?

**Options:**
- A) "Recall is 1.0" (from the best fold)
- B) "Recall is 0.333"
- C) "Recall is 0.333 ± 0.279 across 5 stratified folds"
- D) "Recall is 0.0" (from the worst fold)

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: picking the best fold is the same as picking a lucky split.
- **B)** Wrong: the mean alone hides how much the score moves.
- **C)** Correct: mean and spread together, with the method stated.
- **D)** Wrong: the worst fold is as misleading as the best one.

---

## <font color='blue'>Topic 2: Two Models, Identical Folds</font> `18 min`

> **MLEVAL-022 · Level 3.** Learners compute fold scores for two (or more) models on the **same** folds and put them side by side with their means.

> <font color='purple'>**To compare logistic regression with the forest, does each model get its own folds, or the same ones?**</font>

### <font color='green'>Example: the unfair comparison first</font>

**Predict before running: If the forest gets different folds from logistic regression, can its mean change enough to flip the winner?**

> <font color="red">**🎯 Instructor Note**</font> Run this yourself and let learners react to the flip before you explain it.

```python
from sklearn.linear_model import LogisticRegression

lr = LogisticRegression(class_weight="balanced", max_iter=1000)
lr_scores = cross_val_score(lr, X, y, cv=skf, scoring="recall")
rf_other = cross_val_score(rf, X, y, cv=StratifiedKFold(n_splits=5, shuffle=True, random_state=3), scoring="recall")
print("logistic, skf folds:", round(lr_scores.mean(), 3))
print("forest, skf folds:  ", round(rf_scores.mean(), 3))
print("forest, other folds:", round(rf_other.mean(), 3))
```

**Output**

```
logistic, skf folds: 0.467
forest, skf folds:   0.333
forest, other folds: 0.533
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3–4** Cross-validates logistic regression on the shared `skf` folds.
- **Line 5** Cross-validates the forest on a **different** set of 5 folds (seed 3 instead of 7).
- **Line 6–8** Prints the three means.

> <font color='green'>**Result**</font> On the same folds, logistic regression is ahead (0.467 against 0.333). Give the forest different folds and it appears to win (0.533). Nothing about either model changed; only the folds did. A fair comparison uses one fold object for every model.

### <font color='green'>Extending it: one fold scheme, scores side by side</font>

```python
table = pd.DataFrame({"logistic": lr_scores, "forest": rf_scores}, index=[1, 2, 3, 4, 5]).round(3)
print(table)
print(table.mean().round(3))
```

**Output**

```
   logistic  forest
1     1.000   0.500
2     0.000   0.000
3     0.000   0.500
4     0.667   0.667
5     0.667   0.000
logistic    0.467
forest      0.333
dtype: float64
```

<p align="center"><img src="images/02_fold_comparison.png" alt="Grouped bar chart comparing logistic regression and random forest recall across the same 5 cross-validation folds, with dashed lines marking each model's mean" width="900"></p>

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** One row per fold, one column per model. Both columns came from the same `skf`, so row 1 is the same 24 orders for both.
- **Line 2–3** Prints the per-fold table and each model's mean.

> <font color='green'>**Result**</font> Fold by fold, each model wins some and loses some: logistic is ahead on folds 1 and 5, the forest on fold 3, and they tie on folds 2 and 4. Because the folds are shared, every difference comes from the models.

> <font color='#b45309'>**Common mistake**</font> Writing `cv=5` for one model and `cv=StratifiedKFold(..., shuffle=True)` for another. They produce different folds. Create `skf` once and pass the same object to every `cross_val_score`.

### <font color='green'>Student try</font> `5 min`

Add the tree from Topic 1 as a third column, `tree`, to the same table (use `tree_scores`). Print the table and the mean of each column.

> <font color="red">**🎯 Instructor Note**</font> This checks MLEVAL-022: every column must come from the same `skf`. Solution:

```python
table["tree"] = tree_scores.round(3)
print(table)
print(table.mean().round(3))
```

**Output**

```
   logistic  forest   tree
1     1.000   0.500  0.500
2     0.000   0.000  0.000
3     0.000   0.500  0.000
4     0.667   0.667  0.667
5     0.667   0.000  0.333
logistic    0.467
forest      0.333
tree        0.300
dtype: float64
```

### <font color='purple'>Quiz 2 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Why must both models be scored with the same `StratifiedKFold` object?

**Options:**
- A) It makes the code shorter
- B) Both models are then tested on identical held-out orders, so a score difference comes from the models, not from easier folds
- C) `cross_val_score` raises an error otherwise
- D) It guarantees both models score the same

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: shorter code is a side effect, not the reason.
- **B)** Correct: shared folds isolate the model as the only thing that differs.
- **C)** Wrong: different folds run without error; they just give an unfair comparison.
- **D)** Wrong: the models still score differently on identical folds, as the table shows.

---

## <font color='blue'>Topic 3: Read the Spread</font> `9 min`

> **MLEVAL-024 · Level 2.** Learners must be able to say which of two models is safer to ship when their means are equal but their spreads differ, and why. They do not need to write code.

> <font color='purple'>**Two models have the same average. Is there any reason to prefer one?**</font>

### <font color='green'>Say it in two sentences</font>

| Fold | Model A | Model B |
|:-:|:-:|:-:|
| 1 | 0.60 | 1.00 |
| 2 | 0.67 | 0.00 |
| 3 | 0.50 | 1.00 |
| 4 | 0.67 | 0.33 |
| 5 | 0.56 | 0.67 |
| **Mean** | **0.60** | **0.60** |
| **Spread (std)** | **0.07** | **0.39** |

> <font color='green'>**The explanation learners should be able to give**</font> Both average 0.60, but Model A scores close to 0.60 on every fold, while Model B swings from 0 to 1. Model A is safer to ship, because its next real week of orders is likely to look like its folds; Model B's next week could be a 0.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners to give this explanation in their own words. Then point at the Topic 2 table: logistic regression has the highest mean, but also the widest swing (0 to 1). Topic 4 weighs exactly that.

> <font color='#b45309'>**Common mistake**</font> Reading a small std as "the model is good". Spread says how **stable** a score is, not how high it is. A model can be stable and poor.

### <font color='purple'>Quiz 3 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Model P scores 0.70 ± 0.02 and Model Q scores 0.70 ± 0.25 on the same folds. Which statement is right?

**Options:**
- A) Q is better, because a bigger std means it learned more
- B) They are equally good, because the means match
- C) P is safer to ship, because its score barely changes from fold to fold
- D) Neither can be judged without a test set

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: std measures instability, not learning.
- **B)** Wrong: equal means hide very different reliability.
- **C)** Correct: a small spread means the score is stable, so it is more likely to hold on new data.
- **D)** Wrong: cross-validation already tested every row once.

---

## <font color='blue'>Topic 4: Choose the Final Model</font> `17 min`

> **MLEVAL-042 · Level 5.** Learners pick one model from a metric table and defend it with two pieces of evidence: the score margin compared with the spread, and the model's complexity.

> <font color='purple'>**Logistic regression averages 0.467 and the forest 0.333. Does that settle which one to ship?**</font>

### <font color='green'>Example: build the metric table</font>

**Predict before running: Is the margin between the top two models bigger or smaller than their spread?**

```python
summary = pd.DataFrame({
    "mean recall": [lr_scores.mean(), rf_scores.mean(), tree_scores.mean()],
    "std": [lr_scores.std(), rf_scores.std(), tree_scores.std()],
    "complexity": ["5 numbers (4 weights + intercept)", "100 trees, depth up to 3", "1 tree, 4 leaves"],
}, index=["logistic", "forest", "tree"]).round(3)
print(summary)
print("margin, logistic over forest:", round(lr_scores.mean() - rf_scores.mean(), 3))
```

**Output**

```
          mean recall    std                         complexity
logistic        0.467  0.400  5 numbers (4 weights + intercept)
forest          0.333  0.279           100 trees, depth up to 3
tree            0.300  0.267                   1 tree, 4 leaves
margin, logistic over forest: 0.133
```

<p align="center"><img src="images/03_mean_std_comparison.png" alt="Bar chart comparing mean recall with standard-deviation error bars for logistic regression and random forest, showing the error bars heavily overlapping" width="900"></p>

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1–5** One row per model: mean recall, spread, and a plain description of how complex the model is.
- **Line 6** Prints the metric table.
- **Line 7** Prints the gap between the two highest means.

### <font color='green'>Weigh it: margin against spread, then complexity</font>

| Question | Answer from the table |
|:--|:--|
| Is the margin bigger than the spread? | No. 0.133 is smaller than every model's std (0.267 to 0.400) |
| So is any model proven better on recall? | No. The scores can't be told apart on this evidence |
| When scores are tied, what decides? | Complexity. Logistic regression uses 5 numbers; the forest uses 100 trees |
| Decision | **Logistic regression**, as the simplest model with a score no worse than the others |

> <font color='green'>**Result**</font> Logistic regression is selected, not because its mean is proven higher, but because the margin (0.133) is smaller than the spread, and the simpler model wins a tie. It is cheaper to run, easier to explain and easier to maintain.

> <font color='#b45309'>**Common mistake**</font> Picking the highest mean without checking it against the spread. Here the "winner" would have been chosen by fold luck.

### <font color='green'>Student try: decide and defend</font> `5 min`

A teammate argues: "Ship the forest. Last session it caught 3 of 3." Using only the metric table, write a two-sentence reply in the chat that chooses a model and gives **both** reasons: the margin against the spread, and the complexity.

> <font color="red">**🎯 Instructor Note**</font> This checks MLEVAL-042. A strong answer: "Across 5 identical folds, the forest's recall (0.333 ± 0.279) isn't better than logistic regression's (0.467 ± 0.400); the gap is smaller than the spread, so 3 of 3 was one lucky split. With no proven difference, we ship logistic regression because it is far simpler: 5 numbers against 100 trees." Reject answers that cite only the mean, or only complexity.

### <font color='purple'>Quiz 4 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Model X scores 0.82 ± 0.03 and uses 5 numbers. Model Y scores 0.84 ± 0.10 and uses 500 trees. Which choice is best justified?

**Options:**
- A) Y, because 0.84 is higher
- B) X, because the 0.02 margin is smaller than the spread and X is far simpler
- C) Y, because a larger model always generalises better
- D) Neither, because the means differ

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: a 0.02 margin inside a ±0.10 spread is not a proven advantage.
- **B)** Correct: no real difference in score, so the simpler and more stable model wins.
- **C)** Wrong: size doesn't guarantee better generalisation; last session's full tree showed the opposite.
- **D)** Wrong: one model still has to be chosen, and the evidence supports X.

---

## <font color='blue'>Topic 5: Save It, Then Explain It</font> `26 min`

> **MLOPS-002 · Level 3.** Learners save a fitted model with `joblib` and show it loads in a **fresh session**.
> **STORY-009 · Level 3.** Learners rewrite a jargon-heavy finding so its meaning survives and no term is left undefined.

> <font color='purple'>**Logistic regression is chosen. How does it become something the team can reuse, and something a manager can act on?**</font>

### <font color='green'>Example: fit on all the data, then write it to disk</font>

**Predict before running: What will be on disk after this cell?**

```python
import joblib

final_model = LogisticRegression(class_weight="balanced", max_iter=1000)
final_model.fit(X, y)
joblib.dump(final_model, "cancellation_model.joblib")
print(final_model.predict_proba(X.head(3))[:, 1].round(3))
```

**Output**

```
[0.615 0.494 0.661]
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3–4** Trains the chosen model on **all 120 orders**. Cross-validation was only for choosing; the final model should learn from every row.
- **Line 5** Writes the fitted model to a file called `cancellation_model.joblib`: this is the serialised artifact.
- **Line 6** Prints the cancellation probability of the first 3 orders, so we can check the reload against it.

> <font color="red">**🎯 Instructor Note**</font> Now restart the runtime (in Colab: **Runtime → Restart session**). Every variable, including `final_model`, is gone. Show this by running `final_model` and getting a `NameError`. Only then run the next cell.

### <font color='green'>Extending it: load it in a fresh session</font>

```python
import joblib
import pandas as pd

model = joblib.load("cancellation_model.joblib")
df = pd.read_csv("data/patna_orders_full.csv")
print(list(model.feature_names_in_))
print(model.predict_proba(df[list(model.feature_names_in_)].head(3))[:, 1].round(3))
```

**Output**

```
['distance_km', 'order_value', 'item_count', 'discount_amount']
[0.615 0.494 0.661]
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1–2** Imports again, because the restart cleared everything.
- **Line 4** Loads the fitted model from the file. No training happens.
- **Line 6** The saved model remembers the feature names it was trained on.
- **Line 7** Predicts the same 3 orders.

> <font color='green'>**Result**</font> Same 3 probabilities as before the restart. The file **is** the model: anyone can load it and predict without retraining.

> <font color='#b45309'>**Common mistake**</font> Testing the reload in the same session, where `final_model` still exists in memory. That proves nothing. The check only counts after a restart.

### <font color='green'>Student try: save and reload</font> `6 min`

Fit the forest (`rf`) on all of `X, y`, save it as `forest_backup.joblib`, restart the runtime, then load it and print the predicted labels for the first 5 orders.

> <font color="red">**🎯 Instructor Note**</font> This checks MLOPS-002: the file must load in a fresh session. Solution (two cells, with a restart between them):

```python
rf.fit(X, y)
joblib.dump(rf, "forest_backup.joblib")
```

```python
import joblib, pandas as pd
m = joblib.load("forest_backup.joblib")
df = pd.read_csv("data/patna_orders_full.csv")
print(m.predict(df[list(m.feature_names_in_)].head(5)))
```

**Output**

```
[0 0 1 0 1]
```

### <font color='green'>Example: rewrite the finding for a manager</font>

> <font color='purple'>**A business manager will never read a fold table. What should they be told instead?**</font>

| Technical version | Plain version |
|:--|:--|
| "5-fold stratified CV gave recall 0.467 ± 0.400 for LR and 0.333 ± 0.279 for RF; the margin is within the spread, so we select LR on parsimony." | "We tested two ways of flagging orders likely to be cancelled, a simple one and one built from 100 decision trees. We tested both on the same five batches of past orders. The complex one did not catch more cancellations, so we are using the simple one: it works as well and is much easier to run and explain." |

> <font color='green'>**What the rewrite does**</font> It states the decision and its reason, and it keeps the meaning. Every term is either dropped ("recall", "std", "stratified") or explained in everyday words ("tested on five batches of past orders"). No number is quoted that the reader can't use.

### <font color='green'>Student try: rewrite</font> `7 min`

Rewrite this for the restaurant partner, in at most three sentences. Keep the meaning, and leave no term undefined:

> "At threshold 0.08 the model achieves recall 0.667 and precision 0.143 on the held-out set; FPs exceed TPs 6 to 1."

> <font color="red">**🎯 Instructor Note**</font> This checks STORY-009: the meaning must survive and no jargon is left unexplained. A strong answer: "When we tested the warning on 30 past orders, it caught 2 of the 3 that were later cancelled. But for every order it correctly warned about, it also warned about 6 orders that went through normally. So expect many warnings that turn out to be fine, in exchange for catching most cancellations." Check that "recall", "precision", "threshold" and "FP" have all disappeared or been explained.

### <font color='purple'>Quiz 5 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Which check proves a saved model is a usable artifact?

**Options:**
- A) Printing `final_model` right after `joblib.dump`
- B) Restarting the runtime, loading the file with `joblib.load` and getting the same predictions
- C) Checking that the file name ends in `.joblib`
- D) Re-running `final_model.fit(X, y)`

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: the model is still in memory, so the file isn't being tested.
- **B)** Correct: a fresh session has only the file, so matching predictions prove the file holds the model.
- **C)** Wrong: a file name says nothing about whether it loads.
- **D)** Wrong: that retrains the model; it doesn't use the file at all.

---

## <font color='blue'>Closing: Outcome & Summary</font> `12 min`

Back to the problem: can the same model really score both 1.0 and 0.0, and which model should the team ship? We answer it using each topic once.

> <font color='purple'>**1. Was the swing from 1.0 to 0.0 real?**</font>

Yes. The identical forest scored recall from 0.0 to 1.0 across six splits (Topic 1). Over 5 folds, its honest score is 0.333 ± 0.279.

> <font color='purple'>**2. Was the comparison fair?**</font>

Only on shared folds. With different folds, the forest seemed to win (0.533); on the same folds, logistic regression was ahead (Topic 2).

> <font color='purple'>**3. So which model won, and what happens to it?**</font>

```python
print(summary[["mean recall", "std"]])
print("margin smaller than every std:", (lr_scores.mean() - rf_scores.mean()) < summary["std"].min())
```

**Output**

```
          mean recall    std
logistic        0.467  0.400
forest          0.333  0.279
tree            0.300  0.267
margin smaller than every std: True
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Shows the mean and spread from Topic 4's metric table.
- **Line 2** Checks that the 0.133 margin is smaller than even the smallest spread.

### <font color='green'>Outcome</font>

| | Logistic regression | Random forest | Depth-3 tree |
|:--|:-:|:-:|:-:|
| Mean recall (5 identical folds) | 0.467 | 0.333 | 0.300 |
| Spread (std) | 0.400 | 0.279 | 0.267 |
| Complexity | 5 numbers | 100 trees | 1 tree, 4 leaves |
| **Selected** | **Yes**, saved as `cancellation_model.joblib` | No | No |

> <font color='green'>**Therefore,**</font> last session's single-split winner was not confirmed once fairly re-tested. No model is clearly better on recall, so the simplest one ships, saved as a file that loads anywhere and explained in one plain paragraph.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll: yes, the exact same model scored both 1.0 and 0.0 recall, only because of how the data was split. That's why no single split should be reported as a model's "true" score.

### <font color='green'>Summary</font>

| Learning objective | Level | Takeaway |
|:--|:-:|:--|
| k-fold cross-validation (MLFOUND-015) | 3 | `cross_val_score(model, X, y, cv=skf)`; report mean **and** std |
| Two models, identical folds (MLEVAL-022) | 3 | Create `skf` once and pass it to every model; different folds can flip the winner |
| Fold-score spread (MLEVAL-024) | 2 | Equal means, smaller std means a more stable, safer model |
| Select a final model (MLEVAL-042) | 5 | If the margin is smaller than the spread, the simpler model wins |
| Save a model (MLOPS-002) | 3 | `joblib.dump` then `joblib.load` after a restart; same predictions prove it |
| Plain-language finding (STORY-009) | 3 | Decision first, then the reason, with every term dropped or explained |
| **Practical value** | | Knowing when a score can be trusted, and saying so plainly, is what turns a lucky number into a decision the business can act on |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
