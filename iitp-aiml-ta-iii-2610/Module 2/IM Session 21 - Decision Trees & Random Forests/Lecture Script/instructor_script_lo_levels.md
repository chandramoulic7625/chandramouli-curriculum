# <font color='#1d4ed8'>Lecture Script: Decision Trees & Random Forests</font>

---

## <font color='blue'>Topics and LO Levels</font>

> <font color="red">**🎯 Instructor Note**</font> The level of each LO comes from the LO bank. **Level 3 (Apply)**: learners do it themselves today. **Level 2 (Understand)**: learners explain it; no coding task. **Level 4 (Analyze)**: learners reason from evidence to a diagnosis and say what to change.

| Topic | LO_ID | Learning objective | Level | Type |
|:-:|:--|:--|:-:|:-:|
| 1 | ENSEMBLE-004 | Train a decision tree classifier on a labelled tabular dataset | 3 | Apply |
| 2 | ENSEMBLE-007 | Interpret a plotted decision tree as a set of if-then rules | 2 | Understand |
| 3 | MLFOUND-023 | Diagnose overfitting from the gap between training and validation scores | 4 | Analyze |
| 3 | ENSEMBLE-009 | Configure depth and leaf-size constraints to limit the complexity of a decision tree | 3 | Apply |
| 4 | ENSEMBLE-016 | Train a random forest classifier on a tabular dataset | 3 | Apply |
| 5 | MLEVAL-033 | Extract ranked feature importances from a fitted tree ensemble | 3 | Apply |

Not today's LOs, so mention only briefly: how a split is chosen (Gini), bagging theory and "importance is not cause".

---

## <font color='blue'>Agenda</font>

The lecture runs as five topics. Each topic ends with an **optional** quiz, which is not counted in the planned minutes; use it if time allows. The content below is planned for 104 minutes (about 87%). The remaining 16 minutes are buffer time, so planned content plus buffer makes the full 120 minutes.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Grow a tree from the orders | Train a decision tree classifier on a labelled tabular dataset | 18 |
| 2 | Read the tree as if-then rules | Interpret a plotted decision tree as a set of if-then rules | 10 |
| 3 | Spot overfitting, then rein the tree in | Diagnose overfitting from the gap between training and validation scores<br>Configure depth and leaf-size constraints to limit the complexity of a decision tree | 28 |
| 4 | From one tree to a forest | Train a random forest classifier on a tabular dataset | 20 |
| 5 | What the forest relies on | Extract ranked feature importances from a fitted tree ensemble | 16 |
| — | Closing: Outcome & Summary | | 12 |
| | **Planned content** | | **104** |
| — | Buffer: edge cases and doubts, picked by the IM | | 16 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: Topic 2 is short on purpose, because learners only need to explain the rules. Topic 3 is the longest because it carries the level 4 diagnosis and the level 3 tuning task. The 16-minute buffer has no set content. Use it for edge cases and doubts you choose, as they come up during the session. If it isn't needed, finish with open doubts.

---

## <font color='blue'>Scenario</font>

Last session's logistic regression could only catch cancellations at a hand-picked threshold: at 0.08 it caught 2 of the 3 cancelled test orders, with 12 false alarms. The operations manager now asks for something a non-technical reviewer can read directly: plain if-then rules, not a probability formula.

| What the last session left unresolved | What this session tackles |
|:--|:--|
| A probability-and-threshold model is hard to read aloud | A tree's splits can be read as plain sentences |
| 2 of 3 cancellations caught, at the cost of 12 false alarms | Can a tree, or many trees together, catch more with fewer false alarms? |

> <font color="red">**🎯 Instructor Note**</font> We use the same 120 invented Patna orders (`data/patna_orders_full.csv`), the same `is_cancelled` target and the same split as last session: 12 of the 120 orders were cancelled.

---

## <font color='blue'>Problem Statement</font>

A junior analyst builds one decision tree, lets it grow as deep as it wants, and proudly reports 100% accuracy on the data it was trained on. Her manager asks her to try it on orders the tree has never seen. The accuracy drops, and the tree still misses most cancellations.

> <font color='purple'>**Why does a tree that is perfect on its own training data stumble on new orders, and can many imperfect trees do better than one perfect-looking one?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "Can a model with 100% training accuracy still be a bad model?" Give learners 30 seconds to respond in chat. Reveal the answer in the Closing.

---

## <font color='blue'>What We Will Use</font>

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | `DecisionTreeClassifier`, `.fit()`, `.predict()` | Grows a tree of yes/no questions on the training orders only |
| 2 | `export_text`, the tree diagram | Turns the fitted tree into rules you can read aloud |
| 3 | `max_depth`, `min_samples_leaf`, `min_samples_split`, `accuracy_score` | Compares train and test scores, then limits how far the tree can grow |
| 4 | `RandomForestClassifier`, `random_state` | Many trees on random slices of the data, voting together, reproducibly |
| 5 | `feature_importances_`, `pd.Series(...).sort_values()` | Ranks the features the forest relied on, with their names attached |

> <font color='#b45309'>**Watch out for**</font>
> - Fit on the **training** rows only. Scoring a tree on the rows it was fitted on tells you nothing about new orders.
> - An unconstrained tree can always reach 100% training accuracy by splitting until every leaf is pure. That is memorising, not learning.
> - A rule for a leaf includes **every** condition on the path from the top, not just the last split.
> - A forest without a fixed `random_state` can give a different answer every time you run it.
> - `feature_importances_` is a bare array; it means nothing until you attach the feature names and sort it.

---

## <font color='blue'>How: Walking Through Trees and Forests</font>

```mermaid
flowchart LR
    A["Topic 1<br>Grow a tree"] --> B["Topic 2<br>Read the rules"]
    B --> C["Topic 3<br>Overfitting and limits"]
    C --> D["Topic 4<br>Random forest"]
    D --> E["Topic 5<br>Feature importances"]
    E --> F["Closing<br>Why many trees beat one"]
    style A fill:#dcfce7,stroke:#16a34a
    style B fill:#fef3c7,stroke:#d97706
    style C fill:#dbeafe,stroke:#2563eb
    style D fill:#dcfce7,stroke:#16a34a
    style E fill:#dcfce7,stroke:#16a34a
    style F fill:#fee2e2,stroke:#dc2626
```

> <font color="red">**🎯 Instructor Note**</font> Green boxes are level 3 topics, where learners do the task themselves. The amber box is level 2, where learners only explain. The blue box holds the level 4 diagnosis together with a level 3 tuning task.

---

## <font color='blue'>Topic 1: Grow a Tree From the Orders</font> `18 min`

> **ENSEMBLE-004 · Level 3.** By the end, every learner should have fitted a constrained tree on the training rows only and made predictions on the held-out test rows.

> <font color='purple'>**Instead of a probability and a threshold, can a model just ask yes/no questions a reviewer can follow?**</font>

### <font color='green'>Example: split the orders the same way as last session</font>

**Predict before running: Will the split match last session's?**

> <font color="red">**🎯 Instructor Note**</font> Expected: yes. Same file, same features, same `random_state=11` and `stratify=y`, so 90 training rows with 9 cancelled and 30 test rows with 3 cancelled.

```python
import pandas as pd
from sklearn.model_selection import train_test_split
from sklearn.tree import DecisionTreeClassifier

df = pd.read_csv("data/patna_orders_full.csv")
feats = ["distance_km", "order_value", "item_count", "discount_amount"]
X, y = df[feats], df["is_cancelled"]
Xtr, Xte, ytr, yte = train_test_split(X, y, test_size=0.25, random_state=11, stratify=y)
print(len(Xtr), ytr.sum(), "|", len(Xte), yte.sum())
```

**Output**

```
90 9 | 30 3
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1–3** Imports pandas, the splitter and the tree.
- **Line 5–7** Loads the 120 orders and picks the same 4 numeric features, with `is_cancelled` as the target.
- **Line 8** Splits into 90 training and 30 test rows; `stratify=y` keeps the 1-in-10 cancellation rate in both.
- **Line 9** Prints each split's size and number of cancelled orders.

### <font color='green'>Extending it: fit a tree and predict on the test rows</font>

**Predict before running: How many of the 30 test orders will the tree flag as cancelled?**

```python
from sklearn.metrics import confusion_matrix

tree = DecisionTreeClassifier(max_depth=3, min_samples_leaf=5, random_state=7, class_weight="balanced")
tree.fit(Xtr, ytr)
pred = tree.predict(Xte)
print(pred.sum(), confusion_matrix(yte, pred).ravel())
```

**Output**

```
5 [23  4  2  1]
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** Creates a tree that may ask at most 3 questions deep, with at least 5 orders in every leaf. `class_weight="balanced"` makes the 9 cancelled training orders count as much as the 81 others (the same idea as last session's recap).
- **Line 4** Fits on the **training** rows only. This is the same `.fit()` as every model so far.
- **Line 5** Predicts on the 30 test orders the tree has never seen.
- **Line 6** Prints how many orders it flagged, then TN, FP, FN, TP.

> <font color='green'>**Result**</font> The tree flags 5 test orders. It catches 1 of the 3 real cancellations (TP = 1) and raises 4 false alarms. Not better than last session yet, but every one of its decisions can be read aloud, which Topic 2 does.

> <font color='#b45309'>**Common mistake**</font> Calling `tree.fit(X, y)` on all 120 rows, then scoring on `Xte`. The test rows were already seen in training, so the score is inflated.

### <font color='green'>Student try</font> `5 min`

Train a tree called `t2` with `max_depth=2`, `random_state=7` and `class_weight="balanced"`. Fit it on the training rows, predict the test rows, and print how many orders it flags and the confusion matrix as TN, FP, FN, TP.

> <font color="red">**🎯 Instructor Note**</font> This checks ENSEMBLE-004: fit on training data only, and the tree must be constrained. Solution:

```python
t2 = DecisionTreeClassifier(max_depth=2, random_state=7, class_weight="balanced")
t2.fit(Xtr, ytr)
p2 = t2.predict(Xte)
print(p2.sum(), confusion_matrix(yte, p2).ravel())
```

**Output**

```
18 [12 15  0  3]
```

> <font color="red">**🎯 Instructor Note**</font> The shallower tree catches all 3 cancellations, but flags 18 of 30 orders, so 15 are false alarms. Ask: "Would the kitchen accept this?" Topic 3 looks for a better balance.

### <font color='purple'>Quiz 1 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Which line trains a decision tree correctly for evaluation on held-out orders?

**Options:**
- A) `tree.fit(X, y)` and then `tree.predict(Xte)`
- B) `tree.fit(Xtr, ytr)` and then `tree.predict(Xte)`
- C) `tree.fit(Xte, yte)` and then `tree.predict(Xtr)`
- D) `tree.predict(Xte)` and then `tree.fit(Xtr, ytr)`

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: fitting on all rows means the test orders were seen during training.
- **B)** Correct: fit on the training rows, predict on the unseen test rows.
- **C)** Wrong: this swaps the roles, training on the small test set.
- **D)** Wrong: a model must be fitted before it can predict.

---

## <font color='blue'>Topic 2: Read the Tree as If-Then Rules</font> `10 min`

> **ENSEMBLE-007 · Level 2.** Learners must be able to write the rule for a leaf in plain prose, including every condition on its path. They do not need to write this code.

> <font color='purple'>**The tree from Topic 1 made 5 flags. Can we say, in plain words, why it flagged them?**</font>

> <font color="red">**🎯 Instructor Note**</font> Run this yourself; learners only read the output and the diagram.

```python
from sklearn.tree import export_text

print(export_text(tree, feature_names=feats))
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

- **Line 1** Imports the tool that prints a fitted tree as indented text.
- **Line 3** Prints the Topic 1 tree. Each indent is one question deeper; `class: 1` means "predict cancelled".

<p align="center"><img src="images/01_decision_tree.png" alt="A decision tree diagram showing splits on order_value, item_count and distance_km, with leaf boxes colored by predicted class" width="900"></p>

### <font color='green'>Say it as a rule</font>

| Leaf | Rule in plain words | Prediction |
|:-:|:--|:-:|
| 1 | If order value is ₹248 or less | Not cancelled |
| 2 | If order value is over ₹248 **and** there are 3 or fewer items **and** the distance is 15.75 km or less | Cancelled |
| 3 | If order value is over ₹248 **and** there are 3 or fewer items **and** the distance is over 15.75 km | Not cancelled |
| 4 | If order value is over ₹248 **and** there are 4 or more items | Not cancelled |

> <font color='green'>**The explanation learners should be able to give**</font> A leaf's rule is every question on the path from the top of the tree down to that leaf, joined with "and". The only "cancelled" leaf is leaf 2: high-value, small, short-distance orders.

> <font color='#b45309'>**Common mistake**</font> Reading only the last split. "If distance is 15.75 km or less, predict cancelled" is wrong, because it drops the order-value and item-count conditions above it.

> <font color="red">**🎯 Instructor Note**</font> Room check (no code): ask 2 or 3 learners to read leaves 3 and 4 aloud as full rules. Check that every condition on the path is included. Then move on.

### <font color='purple'>Quiz 2 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** An order has value ₹300, 2 items and distance 20 km. What does the tree predict, and why?

**Options:**
- A) Cancelled, because its value is over ₹248
- B) Not cancelled, because value > 248 and items ≤ 3, but distance > 15.75 leads to leaf 3
- C) Cancelled, because it has 3 or fewer items
- D) Not cancelled, because it has 4 or more items

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: value over ₹248 is only the first question; the path continues.
- **B)** Correct: following every condition, the order ends in leaf 3, which predicts not cancelled.
- **C)** Wrong: this skips the distance question.
- **D)** Wrong: the order has 2 items, not 4 or more.

---

## <font color='blue'>Topic 3: Spot Overfitting, Then Rein the Tree In</font> `28 min`

> **MLFOUND-023 · Level 4.** Learners name overfitting from a train-versus-test gap and propose two remedies about model capacity or data.
> **ENSEMBLE-009 · Level 3.** Learners refit a tree with `max_depth` and `min_samples_leaf` set, see the test result improve, and name which parameter did it.

> <font color='purple'>**The junior analyst's tree scored 100% on its own training data. Why did it drop on new orders?**</font>

### <font color='green'>Example: an unconstrained tree memorises its training data</font>

**Predict before running: What will the training accuracy be?**

> <font color="red">**🎯 Instructor Note**</font> Expected: 1.0 or very close, since nothing stops the tree from splitting until every leaf is pure.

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

- **Line 3–4** Trains a tree with no depth or leaf-size limit.
- **Line 5** Prints its depth (10 questions) and leaf count (20).
- **Line 6** Prints train accuracy, then test accuracy.

> <font color='green'>**Result**</font> 1.0 on training data and 0.8 on new orders. A gap that large is the overfitting signature: 20 leaves for 90 orders means several leaves match a handful of specific training orders rather than a general pattern.

### <font color='green'>Diagnose it: read the gap</font>

$$\boxed{\text{Overfitting signature: } \text{Train score} \gg \text{Test score}}$$

| Train | Test | Gap | Diagnosis |
|:-:|:-:|:-:|:--|
| 1.0 | 0.8 | 0.2 | Overfitting: the model memorised training rows |
| 0.70 | 0.68 | 0.02 | Generalises: train and test agree |
| 0.55 | 0.53 | 0.02 | Underfitting: both are low, so the model is too simple |

> <font color='green'>**What a full diagnosis says**</font> Name it ("overfitting, because train is far above test") **and** give two remedies. Capacity remedies: cap `max_depth`, raise `min_samples_leaf` or `min_samples_split`, or average many trees (Topic 4). Data remedies: collect more labelled orders.

### <font color='green'>Student try: diagnose</font> `4 min`

A teammate's tree scores **0.99** on training and **0.62** on validation. In two lines in the chat: name the problem, and propose two remedies.

> <font color="red">**🎯 Instructor Note**</font> This checks MLFOUND-023. Accept: "Overfitting, because the training score is far above the validation score." Remedies must be about capacity or data, for example "limit `max_depth`" and "set `min_samples_leaf` higher", or "get more training data". Reject remedies like "train it again" or "use a different random_state".

### <font color='green'>Extending it: limit depth and leaf size</font>

> <font color='purple'>**If letting the tree grow freely causes memorising, what happens when we cap how deep it can go?**</font>

| Parameter | What it limits |
|:--|:--|
| `max_depth` | How many questions deep any path can go |
| `min_samples_leaf` | The fewest orders allowed in a leaf |
| `min_samples_split` | The fewest orders a node needs before it may split |

```python
for name, m in [("full tree", tfull), ("depth 3, leaf 5", tree)]:
    print(name, m.get_n_leaves(), round(accuracy_score(ytr, m.predict(Xtr)), 3), round(accuracy_score(yte, m.predict(Xte)), 3))
```

**Output**

```
full tree 20 1.0 0.8
depth 3, leaf 5 4 0.644 0.8
```

<p align="center"><img src="images/02_overfit_gap.png" alt="Grouped bar chart comparing train and test accuracy for the full depth-10 tree versus the constrained depth-3 tree" width="900"></p>

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Loops over the full tree from this topic and the depth-3 tree from Topic 1.
- **Line 2** Prints leaves, train accuracy and test accuracy for each.

> <font color='green'>**Result**</font> Train accuracy fell from 1.0 to 0.644, test accuracy held at 0.8, and the leaves dropped from 20 to 4. The gap is gone: the small tree no longer memorises. But it still catches only 1 of 3 cancellations, so the limits need tuning.

> <font color='#b45309'>**Common mistake**</font> Treating a higher training score as proof of a better model. Only the score on unseen orders counts.

### <font color='green'>Student try: configure</font> `7 min`

Fit two trees with `max_depth=5`, `random_state=7` and `class_weight="balanced"`: one with `min_samples_leaf=1`, one with `min_samples_leaf=5`. For each, print train accuracy, test accuracy and the test confusion matrix. Which one catches more cancellations, and which parameter made the difference?

> <font color="red">**🎯 Instructor Note**</font> This checks ENSEMBLE-009: the parameters must be set, the test result must improve, and the learner must name the parameter. Solution:

```python
for leaf in [1, 5]:
    m = DecisionTreeClassifier(max_depth=5, min_samples_leaf=leaf, random_state=7, class_weight="balanced").fit(Xtr, ytr)
    print(leaf, round(accuracy_score(ytr, m.predict(Xtr)), 3), round(accuracy_score(yte, m.predict(Xte)), 3), confusion_matrix(yte, m.predict(Xte)).ravel())
```

**Output**

```
1 0.789 0.8 [22  5  1  2]
5 0.7 0.767 [20  7  0  3]
```

> <font color="red">**🎯 Instructor Note**</font> With `min_samples_leaf=5` the tree catches all 3 cancellations (FN = 0), against 2 with leaf size 1; train accuracy also drops, so it memorises less. The parameter that made the difference is `min_samples_leaf`. Accuracy dips slightly (0.8 → 0.767) because of 2 more false alarms; remind learners of last session: on 27 : 3 data, accuracy is the wrong scorecard.

### <font color='purple'>Quiz 3 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** A tree scores 0.98 on training and 0.71 on validation. Which pair of changes targets the problem?

**Options:**
- A) Remove `max_depth` and set `min_samples_leaf=1`
- B) Set `max_depth=4` and raise `min_samples_leaf`
- C) Train on the validation set as well and report the training score
- D) Change `random_state` until validation improves

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: this lets the tree grow even more, which worsens overfitting.
- **B)** Correct: both limit the tree's capacity, which is the remedy for a large train-validation gap.
- **C)** Wrong: this hides the problem by scoring on data the model has seen.
- **D)** Wrong: searching seeds just tunes to noise; it doesn't reduce capacity.

---

## <font color='blue'>Topic 4: From One Tree to a Forest</font> `20 min`

> **ENSEMBLE-016 · Level 3.** Learners fit a random forest correctly on the training rows, with a stated `random_state` for reproducibility.

> <font color='purple'>**One tree has to trade misses against false alarms. Can many trees, voting together, do better?**</font>

### <font color='green'>Example: train a random forest on the same split</font>

**Predict before running: Will 100 voting trees catch more cancellations than one?**

```python
from sklearn.ensemble import RandomForestClassifier

rf = RandomForestClassifier(n_estimators=100, max_depth=3, min_samples_leaf=3, random_state=7, class_weight="balanced")
rf.fit(Xtr, ytr)
pred_rf = rf.predict(Xte)
print(round(accuracy_score(ytr, rf.predict(Xtr)), 3), round(accuracy_score(yte, pred_rf), 3))
print(confusion_matrix(yte, pred_rf).ravel())
```

**Output**

```
0.678 0.9
[24  3  0  3]
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** 100 trees, each limited to depth 3. Each tree is grown on a random sample of the training orders and considers a random subset of features at each split.
- **Line 4** Fits on the training rows only, like any model.
- **Line 5** The forest's prediction is the majority vote of its 100 trees.
- **Line 6–7** Prints train and test accuracy, then TN, FP, FN, TP.

<p align="center"><img src="images/03_tree_vs_forest.png" alt="Grouped bar chart comparing precision and recall on the test set between the single depth-3 tree and the 100-tree random forest" width="900"></p>

> <font color='green'>**Result**</font> The forest catches all 3 cancellations with only 3 false alarms, and test accuracy (0.9) is above train accuracy (0.678), so it isn't memorising. Compare last session's best threshold: 2 caught, 12 false alarms.

### <font color='green'>Extending it: why `random_state` must be stated</font>

**Predict before running: Will changing only the seed change the result?**

```python
for seed in [7, 7, 1, 2]:
    f = RandomForestClassifier(n_estimators=100, max_depth=3, min_samples_leaf=3, random_state=seed, class_weight="balanced").fit(Xtr, ytr)
    print(seed, confusion_matrix(yte, f.predict(Xte)).ravel())
```

**Output**

```
7 [24  3  0  3]
7 [24  3  0  3]
1 [23  4  0  3]
2 [23  4  1  2]
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Trains four forests that differ only in `random_state`, with seed 7 twice.
- **Line 2–3** Fits each and prints its test confusion matrix.

> <font color='green'>**Result**</font> The same seed gives the same forest every time. A different seed draws different random samples, so the counts shift. Without a stated seed, a teammate can't reproduce your numbers.

> <font color='#b45309'>**Common mistake**</font> Leaving out `random_state` and then reporting "the forest catches 3 of 3". Run it again and it may catch 2.

### <font color='green'>Student try</font> `5 min`

Train a forest called `rf1` with the same settings as `rf` but `random_state=1`. Print its test confusion matrix. Then run the cell a second time: does the matrix change?

> <font color="red">**🎯 Instructor Note**</font> This checks ENSEMBLE-016: the forest is fitted on training rows and the seed is stated. Keep `rf1`, because learners use it again in Topic 5. Solution:

```python
rf1 = RandomForestClassifier(n_estimators=100, max_depth=3, min_samples_leaf=3, random_state=1, class_weight="balanced")
rf1.fit(Xtr, ytr)
print(confusion_matrix(yte, rf1.predict(Xte)))
```

**Output**

```
[[23  4]
 [ 0  3]]
```

> <font color="red">**🎯 Instructor Note**</font> The second run prints the same matrix, because the seed is fixed. It catches all 3 cancellations with 4 false alarms.

### <font color='purple'>Quiz 4 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Why can a forest of 100 trees catch cancellations that a single tree misses, when every tree in it is still a decision tree?

**Options:**
- A) Each tree sees a different random sample of orders and features, so their mistakes differ and the majority vote cancels many of them out
- B) The forest tries every possible tree structure
- C) The forest is one tree computed 100 times, giving the same answer each time
- D) The forest ignores `order_value`

**Correct Answer:** A

**Explanation:**
- **A)** Correct: different samples mean different errors, and voting smooths them out.
- **B)** Wrong: a forest samples randomly; it never tries every tree.
- **C)** Wrong: if every tree were identical, voting would add nothing.
- **D)** Wrong: Topic 5 shows `order_value` is the forest's most important feature.

---

## <font color='blue'>Topic 5: What the Forest Relies On</font> `16 min`

> **MLEVAL-033 · Level 3.** Learners produce a ranked list of importances with readable feature names attached.

> <font color='purple'>**The forest predicts better than any one tree. Which features is it actually leaning on?**</font>

### <font color='green'>Example: extract and rank the importances</font>

**Predict before running: Which feature will rank first?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `order_value`, since it was the first question in Topic 2's tree.

```python
print(rf.feature_importances_.round(3))
imp = pd.Series(rf.feature_importances_, index=feats).sort_values(ascending=False)
print(imp.round(3))
```

**Output**

```
[0.239 0.425 0.212 0.124]
order_value        0.425
distance_km        0.239
item_count         0.212
discount_amount    0.124
dtype: float64
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** The raw array: 4 numbers in the column order of `feats`, with no names. Hard to read.
- **Line 2** Attaches the feature names as the index and sorts from highest to lowest.
- **Line 3** Prints the ranked list. The values add up to 1.

<p align="center"><img src="images/04_feature_importance.png" alt="Horizontal bar chart ranking the random forest's 4 features by importance, from discount_amount lowest to order_value highest" width="900"></p>

> <font color='green'>**Result**</font> `order_value` carries about 42% of the forest's splitting work, then `distance_km`, `item_count` and `discount_amount`. This matches the single tree's first question, now confirmed across 100 trees.

> <font color='#b45309'>**Common mistake**</font> Reading the raw array by position and mislabelling it. The first number is `distance_km`, not `order_value`. Always attach the names.

> **Brief mention (1 min).** Importance shows where the model looks, not what causes cancellations. Saying "high order value causes cancellations" would need an experiment, not this ranking.

### <font color='green'>Student try</font> `4 min`

Extract the importances of `rf1` from Topic 4 as a ranked `pd.Series` with feature names, rounded to 3 places. Does the top feature change? Do the 2nd and 3rd?

> <font color="red">**🎯 Instructor Note**</font> This checks MLEVAL-033: a ranked list with readable names. Solution:

```python
print(pd.Series(rf1.feature_importances_, index=feats).sort_values(ascending=False).round(3))
```

**Output**

```
order_value        0.455
item_count         0.219
distance_km        0.203
discount_amount    0.123
dtype: float64
```

> <font color="red">**🎯 Instructor Note**</font> `order_value` stays first and `discount_amount` last, but `item_count` and `distance_km` swap places. Close importances can swap between seeds, so only large gaps should be reported with confidence.

### <font color='purple'>Quiz 5 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Which line gives a ranked, readable list of a forest's importances?

**Options:**
- A) `print(rf.feature_importances_)`
- B) `print(sorted(rf.feature_importances_))`
- C) `print(pd.Series(rf.feature_importances_, index=feats).sort_values(ascending=False))`
- D) `print(rf.predict(Xte))`

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: an unnamed array in column order, not ranked.
- **B)** Wrong: sorted, but the names are lost, so you can't tell which value is which feature.
- **C)** Correct: names attached, then sorted from highest to lowest.
- **D)** Wrong: these are predictions, not importances.

---

## <font color='blue'>Closing: Outcome & Summary</font> `12 min`

Back to the problem: why did the analyst's "perfect" tree stumble, and what actually caught the cancellations? We answer it using each topic once.

> <font color='purple'>**1. What was her tree actually doing at 100% training accuracy?**</font>

Memorising. Depth 10 and 20 leaves for 90 orders, with test accuracy only 0.8 and 1 of 3 cancellations caught (Topic 3).

> <font color='purple'>**2. Can we explain the model's decisions?**</font>

Yes. A depth-3 tree reads as four plain rules, and its only "cancelled" leaf is high-value, small, short-distance orders (Topic 2).

> <font color='purple'>**3. What finally caught all 3 with few false alarms?**</font>

```python
for name, m in [("full tree", tfull), ("depth 3, leaf 5", tree), ("random forest", rf)]:
    tn, fp, fn, tp = confusion_matrix(yte, m.predict(Xte)).ravel()
    print(f"{name}: train {accuracy_score(ytr, m.predict(Xtr)):.3f}, test {accuracy_score(yte, m.predict(Xte)):.3f}, caught {tp} of 3, false alarms {fp}")
```

**Output**

```
full tree: train 1.000, test 0.800, caught 1 of 3, false alarms 4
depth 3, leaf 5: train 0.644, test 0.800, caught 1 of 3, false alarms 4
random forest: train 0.678, test 0.900, caught 3 of 3, false alarms 3
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Loops over the three models built today.
- **Line 2–3** Prints train and test accuracy, cancellations caught and false alarms for each.

### <font color='green'>Outcome</font>

| | Full tree | Depth-3 tree | Random forest (100 trees) | Last session's logistic (t = 0.08) |
|:--|:-:|:-:|:-:|:-:|
| Train accuracy | 1.000 | 0.644 | 0.678 | — |
| Test accuracy | 0.800 | 0.800 | 0.900 | — |
| Cancellations caught (of 3) | 1 | 1 | 3 | 2 |
| False alarms | 4 | 4 | 3 | 12 |

> <font color='green'>**Therefore,**</font> a perfect training score can hide memorisation. Limiting the tree removes the gap and keeps it readable, and a forest of small, seeded trees caught every cancelled test order with the fewest false alarms of any model so far. With only 3 cancellations in the test set, a fair comparison needs more than one split: that is next session's job.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll: yes, a model with 100% training accuracy can be a bad model, and today's full tree is the proof.

### <font color='green'>Summary</font>

| Learning objective | Level | Takeaway |
|:--|:-:|:--|
| Train a decision tree (ENSEMBLE-004) | 3 | `DecisionTreeClassifier(max_depth=..., ...).fit(Xtr, ytr)`, then predict on `Xte` only |
| Read a tree as rules (ENSEMBLE-007) | 2 | A leaf's rule is every condition on its path, joined with "and" |
| Diagnose overfitting (MLFOUND-023) | 4 | Train far above test means memorising; remedies cut capacity or add data |
| Limit tree complexity (ENSEMBLE-009) | 3 | `max_depth`, `min_samples_leaf`, `min_samples_split`; name which one changed the result |
| Train a random forest (ENSEMBLE-016) | 3 | `RandomForestClassifier(..., random_state=7)`; a fixed seed makes it reproducible |
| Rank feature importances (MLEVAL-033) | 3 | `pd.Series(rf.feature_importances_, index=feats).sort_values(ascending=False)` |
| **Practical value** | | Knowing whether a model memorised or learned, and when many trees are worth it, is the difference between a model that looks good and one that works |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
