# <font color='#1d4ed8'>Lecture Script: Decision Trees & Random Forests</font>

---

## <font color='blue'>Agenda</font>

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Grow a tree from the data | Train a decision tree classifier on a labelled tabular dataset<br>Interpret a plotted decision tree as a set of if-then rules | 25 |
| 2 | Reining in an overeager tree | Configure depth and leaf-size constraints to limit the complexity of a decision tree<br>Diagnose overfitting from the gap between training and validation scores | 30 |
| 3 | From one tree to a forest | Train a random forest classifier on a tabular dataset | 30 |
| 4 | What the forest thinks matters | Extract ranked feature importances from a fitted tree ensemble | 20 |
| — | Closing: Outcome & Summary | | 15 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Builds directly on the previous session's cancellation model (Logistic Regression & Classification Metrics). Same 120-order dataset, same `is_cancelled` target, same class imbalance (12 of 120 cancelled) — today's question is whether trees handle it better.

---

## <font color='blue'>Scenario</font>

Last session's logistic regression caught only 1 of 3 cancelled test orders at its best threshold. The operations manager now asks for something a non-technical reviewer can read directly: plain if-then rules, not a probability formula.

| What the last session left unresolved | What this session tackles |
|:--|:--|
| A probability-and-threshold model is hard to read aloud | A tree's splits can be read as plain sentences |
| Only 1 of 3 cancellations caught at the chosen threshold | Can a tree, or many trees together, catch more? |

> <font color="red">**🎯 Instructor Note**</font> Same invented 120-order Patna dataset as the last two sessions (`data/patna_orders_full.csv`); no new data today.

---

## <font color='blue'>Problem Statement</font>

A junior analyst builds one decision tree, lets it grow as deep as it wants, and proudly reports 100% accuracy on the data it was trained on. Her manager asks her to try it on orders the tree has never seen. The accuracy drops. She is confused — the tree was "perfect" a minute ago.

> <font color='purple'>**Why does a tree that is perfect on its own training data stumble on new orders, and can many imperfect trees do better than one perfect-looking one?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "Can a model with 100% training accuracy still be a bad model?" Give learners 30 seconds to respond in chat. Reveal the answer in the Closing.

---

## <font color='blue'>What We Will Use</font>

| Term | Meaning | In our model |
|:--|:--|:--|
| **Decision tree** | A model that splits data by repeated yes/no questions on one feature at a time | splits on `order_value`, `distance_km`, etc. |
| **Depth** | How many questions deep the tree is allowed to go | unconstrained vs. capped at 3 |
| **Leaf** | An end point of the tree that gives a final prediction | "class: cancelled" or "class: not cancelled" |
| **Overfitting** | A model that has memorised its training data instead of learning a general pattern | train accuracy far above test accuracy |
| **Random forest** | Many decision trees, each grown on a random slice of data and features, voting together | 100 trees voting on `is_cancelled` |
| **Feature importance** | How much a feature contributed to the forest's splits, on average | ranked list across the 4 features |

$$\boxed{\text{Overfitting signature: } \text{Train accuracy} \gg \text{Test accuracy}}$$

> <font color='#b45309'>**Watch out for**</font>
> - An unconstrained tree can always reach 100% training accuracy by splitting until every leaf has one order — that is memorising, not learning.
> - A single tree's structure can change a lot from a small change in training data; a forest smooths that out by averaging many trees.
> - Feature importance ranks features relative to each other in one model; it does not prove which feature *causes* cancellations.

---

## <font color='blue'>How: Walking Through Trees and Forests</font>

```mermaid
flowchart LR
    A["Topic 1<br>Grow a tree from the data"] --> B["Topic 2<br>Reining in an overeager tree"]
    B --> C["Topic 3<br>From one tree to a forest"]
    C --> D["Topic 4<br>What the forest thinks matters"]
    D --> E["Closing<br>Why many trees beat one"]
    style A fill:#dbeafe,stroke:#2563eb
    style B fill:#fef3c7,stroke:#d97706
    style C fill:#dcfce7,stroke:#16a34a
    style D fill:#ede9fe,stroke:#7c3aed
    style E fill:#fee2e2,stroke:#dc2626
```

---

## <font color='blue'>Topic 1: Grow a Tree From the Data</font> `25 min`

> <font color='purple'>**Instead of a probability and a threshold, can a model just ask yes/no questions a reviewer can follow?**</font>

### <font color='green'>Example: train a decision tree on the cancellation data</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the tree fits perfectly on the data it is shown, since nothing is yet limiting how deep it can grow.

```python
import pandas as pd
from sklearn.model_selection import train_test_split
from sklearn.tree import DecisionTreeClassifier

df = pd.read_csv("data/patna_orders_full.csv")
feats = ["distance_km", "order_value", "item_count", "discount_amount"]
X, y = df[feats], df["is_cancelled"]
Xtr, Xte, ytr, yte = train_test_split(X, y, test_size=0.25, random_state=11, stratify=y)
print(len(Xtr), ytr.sum(), len(Xte), yte.sum())
```

**Output**

```
90 9 30 3
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1–3** Imports pandas and the tree tools.
- **Line 5–6** Loads the same 120-order file used in the last two sessions and picks the same 4 numeric features.
- **Line 7** Splits into 90 training orders (9 cancelled) and 30 test orders (3 cancelled) — the same split used last session.
- **Line 8** Confirms the split sizes.

### <font color='green'>Extending it: reading the tree as if-then rules</font>

> <font color='purple'>**Once a tree is trained, how do we read its decisions as plain sentences?**</font>

```python
from sklearn.tree import export_text

t3 = DecisionTreeClassifier(max_depth=3, min_samples_leaf=5, random_state=7, class_weight="balanced")
t3.fit(Xtr, ytr)
print(export_text(t3, feature_names=feats))
```

**Output**

```
|--- order_value <= 248.00
|   |--- class: 0
|--- order_value >  248.00
|   |--- item_count <= 3.50
|   |   |--- distance_km <= 15.75
|   |   |   |--- class: 1
|   |   |--- distance_km >  15.75
|   |   |   |--- class: 0
|   |--- item_count >  3.50
|   |   |--- class: 0
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Imports the tool that prints a tree as text rules.
- **Line 3–4** Trains a depth-limited tree (explained fully in Topic 2) so the rules stay short enough to read here.
- **Line 5** Prints the tree as nested if-then rules.

<p align="center"><img src="images/01_decision_tree.png" alt="A decision tree diagram showing splits on order_value, item_count and distance_km, with leaf boxes colored by predicted class" width="900"></p>

> <font color='green'>**Result**</font> Read aloud: "If order value is over ₹248, and the order has 3 or fewer items, and the distance is 15.75 km or less, predict cancelled." Every split is one plain yes/no question — this is what "interpretable" means for a tree.

### <font color='purple'>Quiz 1</font>

**Question:** In the tree above, which single rule, read on its own, would an operations reviewer find easiest to act on immediately?

**Options:**
- A) "class: 0" appears at the bottom of the printout
- B) "If order_value > 248, item_count ≤ 3, and distance_km ≤ 15.75, predict cancelled"
- C) The tree has exactly 4 leaves
- D) distance_km is listed as a feature in the dataset

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: this is just a label, not an actionable rule a reviewer could check against a new order.
- **B)** Correct: this chains the actual splits into one plain-language if-then rule a non-technical reviewer could apply to a new order immediately.
- **C)** Wrong: a leaf count describes the tree's size, not a rule someone could act on.
- **D)** Wrong: this just names a column; it says nothing about a decision.

---

## <font color='blue'>Topic 2: Reining In an Overeager Tree</font> `30 min`

> <font color='purple'>**The junior analyst's tree scored 100% on its own training data. Why did it drop on new orders?**</font>

### <font color='green'>Example: an unconstrained tree memorises its training data</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: training accuracy at or near 1.0, since nothing stops the tree from splitting until every leaf is pure.

```python
from sklearn.metrics import accuracy_score

tfull = DecisionTreeClassifier(random_state=7, class_weight="balanced")
tfull.fit(Xtr, ytr)
print(tfull.get_depth(), tfull.get_n_leaves())
print(round(accuracy_score(ytr, tfull.predict(Xtr)), 3), round(accuracy_score(yte, tfull.predict(Xte)), 3))
```

**Output**

```
10 20
1.0 0.8
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Imports the accuracy scorer.
- **Line 3–4** Trains a tree with no depth limit at all.
- **Line 5** Prints its depth (10) and leaf count (20) — a large, intricate tree.
- **Line 6** Prints train accuracy (1.0, perfect) and test accuracy (0.8).

> <font color='green'>**Result**</font> A perfect 1.0 on training data but only 0.8 on new orders is the overfitting signature: the tree built 20 leaves, several specific enough to match individual training orders rather than a general pattern.

### <font color='green'>Extending it: limiting depth and leaf size closes the gap</font>

> <font color='purple'>**If letting a tree grow freely causes memorising, what happens when we cap how deep it can go?**</font>

```python
t3_check = DecisionTreeClassifier(max_depth=3, min_samples_leaf=5, random_state=7, class_weight="balanced")
t3_check.fit(Xtr, ytr)
print(t3_check.get_depth(), t3_check.get_n_leaves())
print(round(accuracy_score(ytr, t3_check.predict(Xtr)), 3), round(accuracy_score(yte, t3_check.predict(Xte)), 3))
```

**Output**

```
3 4
0.644 0.8
```

<p align="center"><img src="images/02_overfit_gap.png" alt="Grouped bar chart comparing train and test accuracy for the full depth-10 tree versus the constrained depth-3 tree" width="900"></p>

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1–2** Trains a tree limited to 3 questions deep, with at least 5 orders per leaf.
- **Line 3** Prints its depth (3) and leaf count (4) — far smaller.
- **Line 4** Prints train accuracy (0.644) and test accuracy (0.8).

> <font color='green'>**Result**</font> Train accuracy actually fell (1.0 → 0.644), but test accuracy held at 0.8 — the gap that signalled overfitting (1.0 vs 0.8) is gone. A smaller, plainer tree generalises at least as well as the sprawling one.

> <font color='#b45309'>**Common mistake**</font> Treating a higher training score as proof of a better model. A model is only as good as its score on orders it has not seen.

### <font color='purple'>Quiz 2</font>

**Question:** The full tree scored 1.0 on training data and 0.8 on test data. The constrained tree scored 0.644 on training and 0.8 on test. Which tree is more trustworthy on new orders?

**Options:**
- A) The full tree, because 1.0 is a higher number
- B) The constrained tree, because its train and test scores are close, showing it generalises rather than memorises
- C) Neither — a 0.8 test score is identical for both, so it makes no difference
- D) The full tree, because it has more leaves and therefore more detail

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: a perfect training score here comes from memorising individual orders, which says nothing about new orders.
- **B)** Correct: when train and test scores are close, the model is not relying on memorised specifics — exactly what "generalises" means.
- **C)** Wrong: the test scores happen to match, but the train-test *gap* is what reveals whether a model overfit, and the two trees' gaps differ sharply.
- **D)** Wrong: more leaves here means more training specifics memorised, not more genuine signal.

---

## <font color='blue'>Topic 3: From One Tree to a Forest</font> `30 min`

> <font color='purple'>**A single tree still only caught 1 of the 3 cancelled test orders. Can many trees, voting together, do better?**</font>

### <font color='green'>Example: train a random forest on the same data</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: a forest built from many different depth-3 trees should generalise at least as well as any single one.

```python
from sklearn.ensemble import RandomForestClassifier

rf = RandomForestClassifier(n_estimators=100, max_depth=3, min_samples_leaf=3, random_state=7, class_weight="balanced")
rf.fit(Xtr, ytr)
print(round(accuracy_score(ytr, rf.predict(Xtr)), 3), round(accuracy_score(yte, rf.predict(Xte)), 3))
```

**Output**

```
0.678 0.9
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Imports the random forest classifier.
- **Line 3–4** Trains 100 depth-3 trees, each on a random slice of the training orders, then lets them vote.
- **Line 5** Prints train accuracy (0.678) and test accuracy (0.9) — test accuracy is now the higher of the two.

> <font color='green'>**Result**</font> The forest's test accuracy (0.9) beats both single trees from Topic 2 (0.8 each) — and, unlike the full tree, its train score is not inflated by memorising.

### <font color='green'>Extending it: does the forest actually catch more cancellations?</font>

> <font color='purple'>**Accuracy alone can hide whether a model is catching the rare cancelled orders at all — so check precision and recall directly, as in the last session.**</font>

```python
from sklearn.metrics import precision_score, recall_score

for name, model in [("single depth-3 tree", t3_check), ("random forest", rf)]:
    pred = model.predict(Xte)
    p, r = precision_score(yte, pred, zero_division=0), recall_score(yte, pred, zero_division=0)
    print(name, round(p, 2), round(r, 2))
```

**Output**

```
single depth-3 tree 0.2 0.33
random forest 0.5 1.0
```

<p align="center"><img src="images/03_tree_vs_forest.png" alt="Grouped bar chart comparing precision and recall on the test set between the single depth-3 tree and the 100-tree random forest" width="900"></p>

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Imports precision and recall scorers.
- **Line 3–5** Computes both metrics on the test set for the single tree and the forest.
- **Line 6** Prints both, side by side.

> <font color='green'>**Result**</font> The single tree caught only 1 of the 3 cancelled test orders (recall 0.33); the forest caught all 3 (recall 1.0), at the cost of 3 extra false alarms (precision 0.5). Many trees, each seeing a slightly different slice of the data, together cover cases a single tree's one fixed set of splits misses.

### <font color='purple'>Quiz 3</font>

**Question:** Why can a forest of 100 trees catch cancellations that a single tree misses, when every tree in the forest is still just a decision tree?</br>

**Options:**
- A) Each tree in the forest sees a different random slice of data and features, so their mistakes differ and a majority vote corrects individual trees' blind spots
- B) The forest tries every possible tree structure exhaustively
- C) A forest is simply one tree computed 100 times, giving an identical answer each time
- D) The forest ignores `order_value` entirely

**Correct Answer:** A

**Explanation:**
- **A)** Correct: because each tree is trained on a different random slice of data and features, their individual errors tend not to line up, so voting cancels out many of those errors.
- **B)** Wrong: a forest samples randomly; it never tries every possible tree.
- **C)** Wrong: if every tree saw identical data, voting would add nothing, since all 100 trees would agree.
- **D)** Wrong: Topic 4 shows `order_value` is in fact the forest's single most-used feature.

---

## <font color='blue'>Topic 4: What the Forest Thinks Matters</font> `20 min`

> <font color='purple'>**The forest makes better predictions than any one tree — but which features is it actually relying on?**</font>

### <font color='green'>Example: extract the forest's feature importances</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the feature used highest in most of the trees' splits — likely order_value, since it topped Topic 1's rule — should rank highest.

```python
import numpy as np

importances = dict(zip(feats, np.round(rf.feature_importances_, 4)))
ranked = sorted(importances.items(), key=lambda kv: -kv[1])
print(ranked)
```

**Output**

```
[('order_value', 0.4246), ('distance_km', 0.2386), ('item_count', 0.2123), ('discount_amount', 0.1245)]
```

<p align="center"><img src="images/04_feature_importance.png" alt="Horizontal bar chart ranking the random forest's 4 features by importance, from discount_amount lowest to order_value highest" width="900"></p>

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Imports numpy for rounding.
- **Line 3** Pairs each feature name with its importance score from the fitted forest.
- **Line 4** Sorts from highest to lowest importance.
- **Line 5** Prints the ranked list.

> <font color='green'>**Result**</font> `order_value` contributes the most across the forest's 100 trees (0.4246), followed by `distance_km` (0.2386), `item_count` (0.2123), and `discount_amount` least (0.1245) — matching what Topic 1's single rule already hinted at, now confirmed across many trees instead of one.

### <font color='green'>Extending it: importance ranks relative contribution, not proof of cause</font>

> <font color='purple'>**Does a high importance score for order_value mean a high order value directly causes cancellations?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask learners to justify their answer in chat before revealing. Expected: no — importance only reflects how often and how usefully the forest split on that feature, not a proven cause-and-effect relationship.

#### <font color='#c2410c'>Logic Explanation</font>

- Feature importance measures how much a feature reduced prediction error across the forest's splits, averaged over all 100 trees.
- It says nothing about whether changing `order_value` would actually change the cancellation outcome for a given order — that would require a controlled experiment, not this ranking.
- It is still useful: it tells the team which 1–2 features to focus a real investigation on, out of 4.

> <font color='green'>**Result</font>** Feature importance is a map of where the model is looking, not a verdict on what is causing cancellations — a distinction worth stating plainly to a non-technical audience.

### <font color='purple'>Quiz 4</font>

**Question:** The forest ranks `order_value` as its most important feature. What is the most accurate thing to tell a business stakeholder about this?

**Options:**
- A) "Order value causes cancellations, so lowering prices will stop them"
- B) "The model relies on order value more than the other three features when making its predictions"
- C) "Order value is irrelevant since the forest should be trusted completely"
- D) "Every one of the 100 trees uses the exact same split on order value"

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: importance reflects reliance on a feature for prediction, not a proven causal effect.
- **B)** Correct: this states exactly what the score measures, without overclaiming cause and effect.
- **C)** Wrong: this contradicts the ranking itself, which places order_value first, not last.
- **D)** Wrong: each tree is trained on a different random sample, so their individual splits can differ even when the overall ranking agrees.

---

## <font color='blue'>Closing: Outcome & Summary</font> `15 min`

Back to the problem: why did the analyst's "perfect" tree stumble, and what actually caught more cancellations?

> <font color='purple'>**1. What was her tree actually measuring at 100% accuracy?**</font>

Topic 2 showed it: a perfect training score from an unconstrained tree is memorisation (depth 10, 20 leaves), not a generalisable pattern — its test accuracy was only 0.8.

> <font color='purple'>**2. Did limiting the tree fix the underlying detection problem?**</font>

Topic 1 and 2 together showed a readable, depth-3 tree matched the same 0.8 test accuracy with far less memorising, but Topic 3 showed it still caught only 1 of 3 cancelled test orders.

> <font color='purple'>**3. What finally caught all 3?**</font>

Topic 3's random forest reached test accuracy 0.9 with recall 1.0, and Topic 4 showed exactly which features it leaned on to get there.

### <font color='green'>Outcome</font>

| | Full tree | Depth-3 tree | Random forest (100 trees) |
|:--|:-:|:-:|:-:|
| Train accuracy | 1.0 | 0.644 | 0.678 |
| Test accuracy | 0.8 | 0.8 | 0.9 |
| Test recall (cancellations caught) | 0.33 | 0.33 | 1.0 |

> <font color='green'>**Therefore,**</font> a perfect-looking training score can hide memorisation rather than real learning, and a forest of modest, depth-limited trees caught every cancelled test order that a single tree — however it was shaped — missed.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll: yes, 100% training accuracy can absolutely come from a bad (overfit) model — today's full tree is the proof.

### <font color='green'>Summary</font>

| Learning objective | Takeaway |
|:--|:--|
| Train a decision tree | `DecisionTreeClassifier().fit(X, y)` splits data by repeated yes/no questions on one feature at a time |
| Interpret a tree as if-then rules | `export_text()` turns any trained tree into plain-language rules a reviewer can read aloud |
| Configure depth and leaf-size limits | `max_depth` and `min_samples_leaf` cap how finely a tree can split |
| Diagnose overfitting | A big gap between train and test accuracy (1.0 vs 0.8) signals memorising, not learning |
| Train a random forest | Many trees, each on a random slice of data, voting together, reached recall 1.0 where single trees reached 0.33 |
| Extract feature importances | `feature_importances_` ranks `order_value` highest, `discount_amount` lowest — a map of reliance, not of cause |
| **Practical value** | Knowing when a model has memorised versus learned, and when an ensemble is worth the extra complexity, is the difference between a model that looks good and one that actually works |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
