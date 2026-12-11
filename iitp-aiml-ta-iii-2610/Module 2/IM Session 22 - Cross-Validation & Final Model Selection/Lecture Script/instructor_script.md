# <font color='#1d4ed8'>Lecture Script: Cross-Validation & Final Model Selection</font>

---

## <font color='blue'>Agenda</font>

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Why one split isn't enough | Apply k-fold cross-validation to obtain a stable estimate of model performance | 30 |
| 2 | Scoring two models on identical folds | Compute cross-validated scores for two candidate models under an identical fold scheme<br>Interpret the spread of cross-validation fold scores as evidence of score stability | 30 |
| 3 | Choosing the final model | Select a final model from a metric table, justifying by score margin against model complexity | 30 |
| 4 | Saving and explaining the model | Write a fitted model to disk as a serialised artifact<br>Rewrite a technical finding in language a non-specialist reader can act on | 15 |
| — | Closing: Outcome & Summary | | 15 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Builds directly on the last two sessions: the same 120-order `is_cancelled` dataset, and the random forest that looked like a clear winner on one test split in the last session. Today questions whether that one split can be trusted.

---

## <font color='blue'>Scenario</font>

Last session's single train/test split made the random forest look like the clear winner over any single tree, reaching recall 1.0. Today's question: was that split lucky, or is the forest genuinely the better model?

| What the last session left unchecked | What this session tackles |
|:--|:--|
| One split's score was treated as the model's "true" performance | Many different splits of the same data, scored the same way |
| Only the forest was judged | The forest is now compared fairly against logistic regression, on identical folds |

> <font color="red">**🎯 Instructor Note**</font> Same invented 120-order Patna dataset as the last three sessions (`data/patna_orders_full.csv`); no new data today.

---

## <font color='blue'>Problem Statement</font>

A teammate re-runs last session's exact random forest, with the exact same settings, but happens to split the data differently before training. The recall the forest achieves swings from a perfect 1.0 down to a flat 0.0, depending only on which orders happened to land in the test set.

> <font color='purple'>**If the same model can look brilliant or useless depending only on how the data happened to split, how do you ever trust a reported score?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "Can the exact same model score both 1.0 and 0.0 on recall, with nothing changed but the train/test split?" Give learners 30 seconds to respond in chat. Reveal the answer in the Closing.

---

## <font color='blue'>What We Will Use</font>

| Term | Meaning | In our comparison |
|:--|:--|:--|
| **k-fold cross-validation** | Splitting data into k equal parts, training on k−1 and testing on the held-out part, k times | 5 folds across the 120 orders |
| **Fold score** | The metric computed on one held-out fold | 5 recall scores per model |
| **Score spread (std)** | How much fold scores vary from the mean | evidence of how stable a model's score really is |
| **Metric table** | A table comparing candidate models on the same metric, under the same folds | logistic regression vs random forest |
| **Model complexity** | How many parameters or structures a model relies on | 5 numbers (logistic) vs 100 trees (forest) |
| **Serialised artifact** | A fitted model saved to disk so it can be reloaded without retraining | `cancellation_model.joblib` |

$$\boxed{\text{Stable estimate} = \text{mean of } k \text{ fold scores}, \quad \text{spread} = \text{std of those } k \text{ scores}}$$

> <font color='#b45309'>**Watch out for**</font>
> - A single split's score is one sample from a distribution of possible scores — not the model's one "true" number.
> - A small, imbalanced dataset (12 of 120 cancelled, roughly 2–3 per fold) makes fold scores swing harder than they would on a larger dataset.
> - A model with a slightly higher mean score is not automatically the better choice if its spread overlaps heavily with a simpler model's.

---

## <font color='blue'>How: Walking Through Cross-Validation and Selection</font>

```mermaid
flowchart LR
    A["Topic 1<br>Why one split isn't enough"] --> B["Topic 2<br>Scoring two models on identical folds"]
    B --> C["Topic 3<br>Choosing the final model"]
    C --> D["Topic 4<br>Saving and explaining the model"]
    D --> E["Closing<br>Was the forest really the winner?"]
    style A fill:#ede9fe,stroke:#7c3aed
    style B fill:#dbeafe,stroke:#2563eb
    style C fill:#dcfce7,stroke:#16a34a
    style D fill:#fef3c7,stroke:#d97706
    style E fill:#fee2e2,stroke:#dc2626
```

---

## <font color='blue'>Topic 1: Why One Split Isn't Enough</font> `30 min`

> <font color='purple'>**Last session's forest scored recall 1.0. Would it score that on a different split of the same 120 orders?**</font>

### <font color='green'>Example: the exact same forest, a new split</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: learners will likely guess the recall stays close to 1.0, since nothing about the model changed.

```python
import pandas as pd
from sklearn.model_selection import train_test_split
from sklearn.ensemble import RandomForestClassifier
from sklearn.metrics import recall_score

df = pd.read_csv("data/patna_orders_full.csv")
feats = ["distance_km", "order_value", "item_count", "discount_amount"]
X, y = df[feats], df["is_cancelled"]
print(X.shape)
```

**Output**

```
(120, 4)
```

```python
Xtr, Xte, ytr, yte = train_test_split(X, y, test_size=0.25, random_state=2, stratify=y)
rf = RandomForestClassifier(n_estimators=100, max_depth=3, min_samples_leaf=3, random_state=7, class_weight="balanced")
rf.fit(Xtr, ytr)
print(round(recall_score(yte, rf.predict(Xte), zero_division=0), 3))
```

**Output**

```
0.0
```

#### <font color='#c2410c'>Code Explanation</font>

- **First block** Imports and loads the same file and features as the last two sessions, confirming the shape (120 orders, 4 features).
- **Second block, line 1** Splits the data the same way as before, but with a different `random_state` — a different, equally valid split.
- **Second block, lines 2–3** Trains the identical random forest configuration used last session.
- **Second block, line 4** Prints test recall.

> <font color='green'>**Result**</font> Recall dropped from last session's 1.0 to 0.0, with nothing about the model changed — only which orders happened to land in the test set.

### <font color='green'>Extending it: six splits, six very different stories</font>

> <font color='purple'>**Is that drop a one-off fluke, or does it keep happening across more splits?**</font>

```python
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

- **Line 1** Starts an empty list to collect each split's recall.
- **Line 2–6** Repeats the same training and scoring across 6 different splits of the same 120 orders.
- **Line 7** Prints all 6 recall scores together.

> <font color='green'>**Result**</font> The identical model scored anywhere from 0.0 to 1.0 recall, purely from which orders fell into the test set. A single split is a coin flip, not a reliable measurement — k-fold cross-validation fixes this by testing on every order exactly once, across k different folds, and averaging.

### <font color='purple'>Quiz 1</font>

**Question:** Why does a single train/test split give such an unstable recall score on this dataset?

**Options:**
- A) The random forest's code contains a bug
- B) Only 12 of 120 orders are cancelled, so a test fold can easily contain very few or many of them by chance
- C) Random forests are never reliable models
- D) `recall_score` calculates a different formula depending on the split

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: the exact same, correctly working model code produced every one of these scores.
- **B)** Correct: with only 12 positives in 120 orders, a 30-order test set might contain 0, 1, 2, or more cancelled orders purely by chance, and recall is extremely sensitive to that count.
- **C)** Wrong: this instability is a property of the small, imbalanced data and the evaluation method, not of random forests specifically.
- **D)** Wrong: the recall formula is fixed; only which orders are being measured changes.

---

## <font color='blue'>Topic 2: Scoring Two Models on Identical Folds</font> `30 min`

> <font color='purple'>**If one split can't be trusted, can we at least compare two models fairly, using the exact same folds for both?**</font>

### <font color='green'>Example: 5-fold cross-validation for logistic regression</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 5 separate recall scores, one per fold, likely still showing some spread given the small positive class.

```python
from sklearn.model_selection import StratifiedKFold, cross_val_score
from sklearn.linear_model import LogisticRegression
import numpy as np

skf = StratifiedKFold(n_splits=5, shuffle=True, random_state=7)
log_scores = cross_val_score(LogisticRegression(class_weight="balanced", max_iter=1000), X, y, cv=skf, scoring="recall")
print(np.round(log_scores, 3), round(log_scores.mean(), 3), round(log_scores.std(), 3))
```

**Output**

```
[1.    0.    0.    0.667 0.667] 0.467 0.4
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1–2** Imports the stratified fold splitter and the cross-validation scorer.
- **Line 4** Builds 5 folds, each keeping roughly the same share of cancelled orders (stratified), shuffled once with a fixed seed so the folds are reproducible.
- **Line 5** Scores logistic regression's recall across all 5 folds in one call.
- **Line 6** Prints each fold's score, their mean, and their spread.

> <font color='green'>**Result</font>** Logistic regression's recall also swings across folds (0.0 to 1.0), averaging 0.467 with a spread of 0.4 — cross-validation does not erase instability on this small dataset, but it does replace one lucky or unlucky number with an honest, averaged picture.

### <font color='green'>Extending it: the random forest, on the exact same 5 folds</font>

> <font color='purple'>**For a fair comparison, does the random forest need its own separate folds, or the same ones logistic regression just used?**</font>

```python
from sklearn.ensemble import RandomForestClassifier

rf_scores = cross_val_score(RandomForestClassifier(n_estimators=100, max_depth=3, min_samples_leaf=3, random_state=7, class_weight="balanced"), X, y, cv=skf, scoring="recall")
print(np.round(rf_scores, 3), round(rf_scores.mean(), 3), round(rf_scores.std(), 3))
```

**Output**

```
[0.5  0.   0.5  0.667 0.  ] 0.333 0.279
```

<p align="center"><img src="images/02_fold_comparison.png" alt="Grouped bar chart comparing logistic regression and random forest recall across the same 5 cross-validation folds, with dashed lines marking each model's mean" width="900"></p>

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Imports the random forest classifier.
- **Line 3** Scores it with the *same* `skf` object used for logistic regression — the same 5 folds, in the same order.
- **Line 4** Prints its fold scores, mean, and spread.

> <font color='green'>**Result**</font> Using the identical folds for both models means any difference in their scores comes from the models themselves, not from one getting an easier split than the other — that is what "fair" comparison means here.

### <font color='purple'>Quiz 2</font>

**Question:** Why must both models be scored using the exact same `StratifiedKFold` object, rather than each generating its own folds separately?

**Options:**
- A) It makes the code shorter to write
- B) It ensures both models are tested on identical held-out orders each time, so any score difference reflects the models, not luckier folds
- C) `cross_val_score` requires it technically, with no effect on fairness
- D) It guarantees both models will score identically

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: this is a side effect, not the reason it matters.
- **B)** Correct: reusing the same fold object means every fold holds the same orders for both models, isolating the model as the only difference.
- **C)** Wrong: it is a fairness requirement for comparison, not a technical limitation of the function.
- **D)** Wrong: Topic 2's own results show the two models scored differently even on identical folds.

---

## <font color='blue'>Topic 3: Choosing the Final Model</font> `30 min`

> <font color='purple'>**Logistic regression averaged 0.467 recall; the forest averaged 0.333. Does that settle which one to ship?**</font>

### <font color='green'>Example: build the metric table</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: logistic regression's mean is higher, but its spread (std 0.4) is also the widest of the two.

```python
metric_table = {
    "Logistic regression": {"mean recall": round(log_scores.mean(), 3), "std": round(log_scores.std(), 3), "complexity": "5 numbers (4 weights + intercept)"},
    "Random forest": {"mean recall": round(rf_scores.mean(), 3), "std": round(rf_scores.std(), 3), "complexity": "100 trees, up to depth 3 each"},
}
for name, row in metric_table.items():
    print(name, row)
```

**Output**

```
Logistic regression {'mean recall': 0.467, 'std': 0.4, 'complexity': '5 numbers (4 weights + intercept)'}
Random forest {'mean recall': 0.333, 'std': 0.279, 'complexity': '100 trees, up to depth 3 each'}
```

<p align="center"><img src="images/03_mean_std_comparison.png" alt="Bar chart comparing mean recall with standard-deviation error bars for logistic regression and random forest, showing the error bars heavily overlapping" width="900"></p>

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1–4** Collects each model's mean recall, spread, and a plain description of its complexity into one table.
- **Line 5–6** Prints the table row by row.

> <font color='green'>**Result**</font> On paper, logistic regression's mean (0.467) beats the forest's (0.333) by a margin of 0.133 — but its own spread (±0.4) is wider than that entire margin.

### <font color='green'>Extending it: the margin against the spread</font>

> <font color='purple'>**A margin of 0.133, inside a spread of ±0.4 — is that a real difference, or noise?**</font>

#### <font color='#c2410c'>Logic Explanation</font>

- The margin between the two models' means (0.133) is smaller than logistic regression's own fold-to-fold spread (0.4).
- When a model's spread is wider than the gap separating it from a competitor, that gap cannot be trusted as a genuine, repeatable advantage.
- With the scores this close, model complexity becomes the tie-breaker: logistic regression needs only 5 numbers to make a prediction, while the forest needs 100 trees.

> <font color='green'>**Result**</font> Logistic regression is selected as the final model — not because its mean recall is proven higher, but because the two models are statistically indistinguishable on this evidence, and the simpler model wins any genuine tie.

> <font color='#b45309'>**Common mistake**</font> Picking whichever model has the single highest mean score, without ever checking whether that margin is larger than the scores' own spread.

### <font color='purple'>Quiz 3</font>

**Question:** Logistic regression's mean recall (0.467) is higher than the forest's (0.333), but its spread (std 0.4) is also wider than the forest's (std 0.279). What is the most defensible conclusion?

**Options:**
- A) Logistic regression is definitely the better model, since its mean is higher
- B) The random forest is definitely better, since its spread is tighter
- C) The two models' performance cannot be clearly separated from this evidence, so pick the simpler one
- D) Neither model should ever be used again

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: a higher mean next to a wide spread does not prove a reliable advantage.
- **B)** Wrong: a tighter spread around a lower mean does not prove superiority either; both facts have to be weighed together.
- **C)** Correct: when the margin between two models is smaller than their own spread, the honest conclusion is that the evidence does not clearly separate them — complexity becomes the deciding factor.
- **D)** Wrong: one of the two models is still being selected and shipped in Topic 4.

---

## <font color='blue'>Topic 4: Saving and Explaining the Model</font> `15 min`

> <font color='purple'>**Logistic regression is chosen. How does it go from a trained object in memory to something the team can actually reuse, and explain?**</font>

### <font color='green'>Example: write the fitted model to disk</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: a small file is created, and reloading it gives identical predictions to the original in-memory model.

```python
import joblib

final_model = LogisticRegression(class_weight="balanced", max_iter=1000)
final_model.fit(X, y)
joblib.dump(final_model, "cancellation_model.joblib")
reloaded = joblib.load("cancellation_model.joblib")
print((reloaded.predict(X) == final_model.predict(X)).all())
```

**Output**

```
True
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Imports `joblib`, a standard tool for saving fitted scikit-learn models.
- **Line 3–4** Trains the final chosen model on all 120 orders, not just one fold.
- **Line 5** Writes the fitted model to a file as a serialised artifact.
- **Line 6–7** Reloads it from that file and confirms its predictions exactly match the original.

> <font color='green'>**Result**</font> `cancellation_model.joblib` is now a reusable artifact — the next person who needs it loads this one file instead of retraining from scratch.

### <font color='green'>Extending it: the plain-language version, for a non-specialist reader</font>

> <font color='purple'>**A business stakeholder will never read a joblib file or a fold-score table. What should they be told instead?**</font>

> <font color="red">**🎯 Instructor Note**</font> Read this plain-language summary aloud as the model for what a non-specialist deliverable looks like.

#### <font color='#c2410c'>Logic Explanation</font>

> "We tested two ways of flagging orders likely to be cancelled: a simple rule and a more complex one built from 100 decision trees. Tested fairly, side by side, the complex one did not catch more cancellations than the simple one — so we are shipping the simple rule. It is just as effective, and far easier for the team to maintain and explain."

- This rewrite drops every technical term (recall, fold, standard deviation) and keeps only the decision and its reason.
- It states the outcome first, then the justification — not the other way round.

### <font color='purple'>Quiz 4</font>

**Question:** Why is "the complex model did not catch more cancellations than the simple one, so we picked the simple one" a better stakeholder summary than quoting the fold scores and standard deviations directly?

**Options:**
- A) Stakeholders are not intelligent enough to see numbers
- B) It states the decision and its real reason in language that needs no statistics background to act on
- C) It hides the fact that a comparison was even made
- D) Fold scores and standard deviations are always wrong

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: the issue is relevance and accessibility, not the stakeholder's intelligence.
- **B)** Correct: this is exactly what "rewrite a technical finding in language a non-specialist reader can act on" means — the decision and reason survive; the statistical machinery does not need to.
- **C)** Wrong: the comparison is stated plainly ("tested fairly, side by side") — only its mechanics are left out.
- **D)** Wrong: those numbers are exactly what justified the decision; they are summarised, not discarded as wrong.

---

## <font color='blue'>Closing: Outcome & Summary</font> `15 min`

Back to the problem: can the same model really score both 1.0 and 0.0, and which model should the team actually ship?

> <font color='purple'>**1. Was the swing from 1.0 to 0.0 real?**</font>

Topic 1 showed it directly: the identical random forest, run on 6 different splits of the same 120 orders, scored recall anywhere from 0.0 to 1.0.

> <font color='purple'>**2. Did cross-validation fix that instability?**</font>

Topic 2 showed cross-validation does not erase spread on this small, imbalanced dataset — but it does let two models be compared on identical folds, isolating the model as the only variable.

> <font color='purple'>**3. So which model actually won?**</font>

Topic 3 showed logistic regression's higher mean recall (0.467 vs 0.333) was smaller than its own spread (±0.4) — not a trustworthy margin — so the simpler model was chosen on complexity grounds, then saved and explained in Topic 4.

### <font color='green'>Outcome</font>

| | Logistic regression | Random forest |
|:--|:-:|:-:|
| Mean recall (5-fold) | 0.467 | 0.333 |
| Spread (std) | 0.4 | 0.279 |
| Complexity | 5 numbers | 100 trees |
| **Selected** | Yes | No |

> <font color='green'>**Therefore,**</font> last session's single-split "winner" was not confirmed once fairly re-tested across folds — the simpler model the team already understood turned out to be the defensible choice.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll: yes — the exact same model, unchanged, scored both 1.0 and 0.0 recall purely from how the data happened to split, which is precisely why no single split should ever be reported as a model's "true" score.

### <font color='green'>Summary</font>

| Learning objective | Takeaway |
|:--|:--|
| Apply k-fold cross-validation | `StratifiedKFold` + `cross_val_score` test every order exactly once across k folds, replacing one lucky or unlucky split with an averaged estimate |
| Compute cross-validated scores for two models | Reusing the same fold object for both models isolates the model as the only variable in the comparison |
| Interpret fold-score spread | A std of 0.4 on a mean of 0.467 means that margin cannot be trusted as a reliable advantage |
| Select a final model from a metric table | When two models' scores are statistically indistinguishable, the simpler model is the defensible choice |
| Write a fitted model to disk | `joblib.dump()` turns a trained model into a reusable file; reloading it reproduces identical predictions |
| Rewrite a technical finding for a non-specialist | State the decision and its real reason; leave the statistical machinery out |
| **Practical value** | Knowing when a reported score is trustworthy — and being able to explain that plainly — is what separates a real model-selection decision from a lucky number |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
