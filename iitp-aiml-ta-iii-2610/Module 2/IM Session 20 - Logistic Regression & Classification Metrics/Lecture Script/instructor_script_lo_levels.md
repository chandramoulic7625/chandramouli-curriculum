# <font color='#1d4ed8'>Lecture Script: Logistic Regression & Classification Metrics</font>

---

## <font color='blue'>Topics and LO Levels</font>

> <font color="red">**🎯 Instructor Note**</font> The level of each LO comes from the LO bank. **Level 3 (Apply)**: learners do it themselves today. **Level 2 (Understand)**: learners explain it; no coding task.

| Topic | LO_ID | Learning objective | Level | Type |
|:-:|:--|:--|:-:|:-:|
| 1 | CLF-005 | Train a logistic regression model for a binary target | 3 | Apply |
| 2 | MLEVAL-011 | Explain why accuracy misleads on a heavily imbalanced dataset | 2 | Understand |
| 3 | MLEVAL-007 | Construct a confusion matrix from predicted and actual labels | 3 | Apply |
| 4 | MLEVAL-009 | Compute precision, recall and F1 from a confusion matrix | 3 | Apply |
| 4 | MLEVAL-019 | Convert predicted probabilities into class labels at a chosen threshold | 3 | Apply |
| 5 | MLEVAL-016 | Compute an ROC curve and its AUC from predicted probabilities | 3 | Apply |

Not today's LOs, so mention only briefly: reading coefficients, `class_weight` (session 9.2's LO) and the shape of the ROC plot.

---

## <font color='blue'>Agenda</font>

The lecture runs as five topics. Each topic ends with an **optional** quiz, which is not counted in the planned minutes; use it if time allows. The content below is planned for 104 minutes (about 87%). The remaining 16 minutes are buffer time, so planned content plus buffer makes the full 120 minutes.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Train the cancellation model | Train a logistic regression model for a binary target | 22 |
| 2 | The 90% accuracy trap | Explain why accuracy misleads on a heavily imbalanced dataset | 9 |
| 3 | Build the confusion matrix | Construct a confusion matrix from predicted and actual labels | 18 |
| 4 | Score it, then choose the threshold | Compute precision, recall and F1 from a confusion matrix<br>Convert predicted probabilities into class labels at a chosen threshold | 26 |
| 5 | Every threshold at once: ROC and AUC | Compute an ROC curve and its AUC from predicted probabilities | 17 |
| — | Closing: Outcome & Summary | | 12 |
| | **Planned content** | | **104** |
| — | Buffer: edge cases and doubts, picked by the IM | | 16 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: Topic 2 is short on purpose, because learners only need to explain it. The 16-minute buffer has no set content. Use it for edge cases and doubts you choose, as they come up during the session. If it isn't needed, finish with open doubts.

---

## <font color='blue'>Scenario</font>

The same Patna food-delivery platform now wants to warn a restaurant partner before an order is likely to be cancelled, so the kitchen can hold off starting it.

| Today | Goal |
|:--|:--|
| The kitchen starts cooking the moment an order is placed, even the 1 in 10 that later cancel | A warning flag on the orders most likely to cancel, before the kitchen starts |

> <font color="red">**🎯 Instructor Note**</font> We use the same 120 invented orders as last session, now with the `is_cancelled` column as the target: 12 of the 120 orders were cancelled.

---

## <font color='blue'>Problem Statement</font>

A restaurant partner complains: they started cooking 3 orders yesterday that all cancelled, wasting ingredients each time. They ask the platform for a warning before they start.

> <font color='purple'>**Can we flag an order as "likely to cancel" before the kitchen starts cooking it?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "Out of 120 orders, how many do you think get cancelled?" Give learners 30 seconds to respond in chat. Reveal 12 in the Closing.

---

## <font color='blue'>What We Will Use</font>

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | `LogisticRegression`, `predict_proba` | Fits a yes/no model that outputs a probability |
| 2 | `accuracy_score` | Shows why one headline number can mislead |
| 3 | `confusion_matrix` | Counts every combination of actual and predicted label |
| 4 | `precision_score`, `recall_score`, `f1_score`, `proba >= t` | Score the cancelled class, at a threshold you choose |
| 5 | `roc_curve`, `roc_auc_score` | Score the model across every possible threshold at once |

> <font color='#b45309'>**Watch out for**</font>
> - Logistic regression predicts a probability between 0 and 1, then a threshold turns it into yes/no.
> - With 108 "not cancelled" orders and 12 "cancelled", always guessing "not cancelled" already scores 90% accuracy.
> - In scikit-learn's confusion matrix, **rows are actual** and **columns are predicted**.
> - Lowering the threshold raises recall and tends to lower precision. It is a trade, not a free improvement.
> - ROC and AUC need **probabilities**, not yes/no labels.

---

## <font color='blue'>How: Walking Through the Cancellation Flag</font>

```mermaid
flowchart LR
    A["Topic 1<br>Train the model"] --> B["Topic 2<br>The accuracy trap"]
    B --> C["Topic 3<br>Confusion matrix"]
    C --> D["Topic 4<br>Metrics and threshold"]
    D --> E["Topic 5<br>ROC and AUC"]
    E --> F["Closing<br>Should we flag this order?"]
    style A fill:#dcfce7,stroke:#16a34a
    style B fill:#fef3c7,stroke:#d97706
    style C fill:#dcfce7,stroke:#16a34a
    style D fill:#dcfce7,stroke:#16a34a
    style E fill:#dcfce7,stroke:#16a34a
    style F fill:#fee2e2,stroke:#dc2626
```

> <font color="red">**🎯 Instructor Note**</font> Green boxes are level 3 topics, where learners do the task themselves. The amber box is level 2, where learners only explain.

---

## <font color='blue'>Topic 1: Train the Cancellation Model</font> `22 min`

> **CLF-005 · Level 3.** By the end, every learner should have returned probabilities for test rows, not only labels.

> <font color='purple'>**Last session we predicted a number, delivery time. Cancelled or not is a yes/no. Does the same workflow still work?**</font>

### <font color='green'>Example: split the orders and fit the model</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: a stratified split keeps roughly the same 1-in-10 cancellation rate in both the training and test rows.

```python
import pandas as pd
from sklearn.model_selection import train_test_split

df = pd.read_csv("data/patna_orders_full.csv")
feat_cols = ["distance_km", "order_value", "item_count", "discount_amount"]
X, y = df[feat_cols], df["is_cancelled"]
Xtr, Xte, ytr, yte = train_test_split(X, y, test_size=0.25, random_state=11, stratify=y)
print(len(Xtr), ytr.sum(), "|", len(Xte), yte.sum())
```

**Output**

```
90 9 | 30 3
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1–2** Loads pandas and the splitter.
- **Line 4** Reads the 120-order file.
- **Line 5–6** Builds the same 4 features as last session, with `is_cancelled` as the target.
- **Line 7** Splits into 90 training and 30 test rows; `stratify=y` keeps the cancellation rate steady in both.
- **Line 8** Prints each split's size and number of cancelled orders.

> <font color='green'>**Result**</font> 9 of 90 training orders and 3 of 30 test orders are cancelled, both close to the overall 1-in-10 rate.

### <font color='green'>Extending it: fit logistic regression</font>

```python
from sklearn.linear_model import LogisticRegression

model = LogisticRegression(max_iter=1000).fit(Xtr, ytr)
for name, coef in zip(feat_cols, model.coef_[0]):
    print(name, round(coef, 4))
```

**Output**

```
distance_km -0.0454
order_value 0.0015
item_count -0.6452
discount_amount 0.0004
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** Fits the model on the training rows. This is the same `.fit()` as linear regression.
- **Line 4–5** Prints one coefficient per feature.

> **Brief mention (1 min).** Point out that `item_count` has the largest coefficient, so more items goes with fewer cancellations. Reading coefficients is not one of today's LOs, so move on.

### <font color='green'>Extending it: ask for a probability, not just a label</font>

> <font color='purple'>**What does the model output before any yes/no decision is made?**</font>

**Predict before running: Will the two lines print the same kind of thing?**

```python
print(model.predict(Xte)[:5])
proba = model.predict_proba(Xte)[:, 1]
print(proba[:5].round(3))
```

**Output**

```
[0 0 0 0 0]
[0.122 0.097 0.081 0.154 0.061]
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `.predict()` gives labels only. It has already applied a hidden 0.5 threshold.
- **Line 2** `.predict_proba()` returns two columns: the probability of 0 and the probability of 1. `[:, 1]` keeps the probability of "cancelled".
- **Line 3** Prints the first 5 test orders' cancellation probabilities.

> <font color='green'>**Result**</font> The labels say "no" five times and hide everything else. The probabilities show that order 4 (0.154) is about 2.5 times as risky as order 5 (0.061). The rest of today's session works with the probabilities.

> <font color='#b45309'>**Common mistake**</font> Stopping at `.predict()`. Labels alone can't be re-thresholded, and they can't be used for ROC or AUC.

### <font color='green'>Student try</font> `5 min`

Train a second model that uses only `distance_km` and `item_count`. Call it `model2`, and print the cancellation probabilities for the first 3 test orders, rounded to 3 places.

> <font color="red">**🎯 Instructor Note**</font> This checks CLF-005: probabilities must be returned, not labels. Keep `proba2`, because learners use it again in Topic 5. Solution:

```python
two = ["distance_km", "item_count"]
model2 = LogisticRegression(max_iter=1000).fit(Xtr[two], ytr)
proba2 = model2.predict_proba(Xte[two])[:, 1]
print(proba2[:3].round(3))
```

**Output**

```
[0.12  0.094 0.092]
```

### <font color='purple'>Quiz 1 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** `model.predict_proba(Xte)[:, 1]` returns values like 0.122 and 0.061. What do these numbers represent?

**Options:**
- A) The model's confidence that the order will NOT cancel
- B) The predicted probability that the order will cancel
- C) The order's distance in kilometres, rescaled
- D) The final yes/no decision, already made

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: that is column 0. `[:, 1]` selects the probability of cancelling.
- **B)** Correct: logistic regression outputs a probability for the positive class (cancelled) before any threshold is applied.
- **C)** Wrong: these numbers come from the fitted model, not from any one input column.
- **D)** Wrong: a probability is not yet a decision. Topic 4 turns it into one.

---

## <font color='blue'>Topic 2: The 90% Accuracy Trap</font> `9 min`

> **MLEVAL-011 · Level 2.** Learners must be able to say *why* accuracy misleads here. They do not need to write this code.

> <font color='purple'>**If a "model" simply said "not cancelled" for every order, how good would it look on paper?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Ask learners to guess the accuracy before you reveal it. Run this yourself; learners only watch.

```python
from sklearn.metrics import accuracy_score

always_not_cancelled = pd.Series(0, index=yte.index)
print(round(accuracy_score(yte, always_not_cancelled), 3))
```

**Output**

```
0.9
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** Predicts 0 ("not cancelled") for every test order, without looking at any feature.
- **Line 4** Prints the accuracy of that guess.

> <font color='green'>**Result**</font> A guess that ignores every feature scores 90%, because 27 of the 30 test orders really were not cancelled.

### <font color='green'>Say it in two sentences</font>

| Dataset | "Always no" accuracy | Cancellations caught |
|:--|:-:|:-:|
| Our test set (27 : 3) | 90% | 0 of 3 |
| A 99 : 1 dataset | 99% | 0 of 1 |

> <font color='green'>**The explanation learners should be able to give**</font> When one class is much bigger, predicting only that class already gets a high accuracy. So a high accuracy can mean the model never finds a single rare case, which is the only case we care about.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners to give this explanation in their own words. Don't spend longer; Topic 3 shows the evidence in detail.

### <font color='purple'>Quiz 2 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** A fraud dataset has 99 normal payments for every 1 fraud. A model always says "normal". Which statement is right?

**Options:**
- A) Its accuracy is 50%, because it only ever gives one answer
- B) Its accuracy is 99%, yet it catches none of the fraud
- C) Its accuracy is 1%, because it misses every fraud
- D) Accuracy can't be calculated when the classes are this unequal

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: accuracy counts correct answers, and 99 of every 100 answers are correct.
- **B)** Correct: the majority class alone gives 99%, and the rare class is never found. This is exactly why accuracy misleads.
- **C)** Wrong: 1% is the share of fraud, not the accuracy.
- **D)** Wrong: accuracy can be calculated; it just doesn't tell you what you need to know.

---

## <font color='blue'>Topic 3: Build the Confusion Matrix</font> `18 min`

> **MLEVAL-007 · Level 3.** Every learner builds a matrix from 20 pairs by hand, states which axis is actual, and gets FP and FN the right way round.

> <font color='purple'>**The 90% hides something. What one table shows every kind of right and wrong answer?**</font>

### <font color='green'>Example: 20 orders, counted by hand first</font>

> <font color="red">**🎯 Instructor Note**</font> Put the two lists on screen. Ask learners to draw a 2×2 grid and count the four cells **before** you run the code: actual 1 and predicted 1, actual 0 and predicted 1, and so on.

```python
from sklearn.metrics import confusion_matrix

actual    = [1, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0]
predicted = [1, 0, 1, 0, 0, 1, 0, 1, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0]
cm20 = confusion_matrix(actual, predicted)
print(cm20)
tn, fp, fn, tp = cm20.ravel()
print("TN", tn, "FP", fp, "FN", fn, "TP", tp)
```

**Output**

```
[[12  3]
 [ 2  3]]
TN 12 FP 3 FN 2 TP 3
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3–4** 20 orders: what really happened (`actual`) and what the model said (`predicted`). Order matters: actual comes first.
- **Line 5–6** Builds and prints the matrix.
- **Line 7–8** `.ravel()` flattens the matrix in the order TN, FP, FN, TP.

| | Predicted 0 (not cancelled) | Predicted 1 (cancelled) |
|:--|:-:|:-:|
| **Actual 0 (not cancelled)** | TN = 12 | FP = 3 (false alarm) |
| **Actual 1 (cancelled)** | FN = 2 (missed) | TP = 3 (caught) |

> <font color='green'>**Result**</font> Rows are actual and columns are predicted. A **false positive** is a false alarm: the model said "cancel" but the order went through. A **false negative** is a miss: a real cancellation the model didn't flag.

> <font color='#b45309'>**Common mistake**</font> Swapping FP and FN. Read the word "positive" or "negative" as *what the model said*, and "false" as *it was wrong*.

### <font color='green'>Extending it: the real model at the default threshold</font>

```python
pred = (proba >= 0.5).astype(int)
cm = confusion_matrix(yte, pred)
print(cm)
print("accuracy:", round(accuracy_score(yte, pred), 3))
```

**Output**

```
[[27  0]
 [ 3  0]]
accuracy: 0.9
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Turns each probability into a label at 0.5, the same as `.predict()` does.
- **Line 2–3** Builds and prints the matrix for the 30 test orders.
- **Line 4** Prints accuracy for comparison with Topic 2.

<p align="center"><img src="images/01_confusion_matrix.png" alt="Confusion matrix for the logistic regression at threshold 0.5: 27 true negatives, 0 false positives, 3 false negatives, 0 true positives" width="900"></p>

> <font color='green'>**Result**</font> TP is 0 and FN is 3: the model missed all 3 real cancellations, yet its accuracy is 0.9. The matrix shows what Topic 2's number hid.

### <font color='green'>Student try</font> `4 min`

Without code, build the matrix for these 10 orders and label every cell. Then say how many false alarms and how many misses there are.

```text
actual    = [0, 1, 0, 0, 1, 0, 1, 0, 0, 0]
predicted = [0, 1, 1, 0, 0, 0, 1, 0, 1, 0]
```

> <font color="red">**🎯 Instructor Note**</font> Answer: TN 5, FP 2, FN 1, TP 2, giving `[[5 2] [1 2]]`. There are 2 false alarms (orders 3 and 9) and 1 miss (order 5). Check that learners put actual on the rows.

### <font color='purple'>Quiz 3 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** In `confusion_matrix(actual, predicted)` for a yes/no target, what does the bottom-left cell hold?

**Options:**
- A) Orders that were cancelled and flagged as cancelled
- B) Orders that were not cancelled but flagged as cancelled
- C) Orders that were cancelled but not flagged
- D) Orders that were not cancelled and not flagged

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: that is the bottom-right cell, true positives.
- **B)** Wrong: that is the top-right cell, false positives (false alarms).
- **C)** Correct: the bottom row is actual 1 and the left column is predicted 0, so it holds the misses (false negatives).
- **D)** Wrong: that is the top-left cell, true negatives.

---

## <font color='blue'>Topic 4: Score It, Then Choose the Threshold</font> `26 min`

> **MLEVAL-009 and MLEVAL-019 · Level 3.** Learners compute the metrics by hand from counts, then write an explicit threshold themselves.

> <font color='purple'>**The matrix has four counts. Which single numbers tell us how well we catch cancellations, and can we catch more?**</font>

### <font color='green'>Example: precision, recall and F1, by hand first</font>

> <font color="red">**🎯 Instructor Note**</font> Use the 20-order matrix from Topic 3 (TN 12, FP 3, FN 2, TP 3). Write the formulas on screen and ask learners to compute before you run the cell.

| Metric | Question it answers | Formula |
|:--|:--|:--|
| Precision | Of the orders we flagged, how many really cancelled? | TP / (TP + FP) |
| Recall | Of the real cancellations, how many did we catch? | TP / (TP + FN) |
| F1 | One score that balances the two | 2 × P × R / (P + R) |

```python
from sklearn.metrics import precision_score, recall_score, f1_score

precision = tp / (tp + fp)
recall = tp / (tp + fn)
f1 = 2 * precision * recall / (precision + recall)
print(precision, recall, round(f1, 3))
print(precision_score(actual, predicted), recall_score(actual, predicted), round(f1_score(actual, predicted), 3))
```

**Output**

```
0.5 0.6 0.545
0.5 0.6 0.545
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** Precision divides by everything the model **flagged**: TP + FP = 3 + 3.
- **Line 4** Recall divides by everything that **really cancelled**: TP + FN = 3 + 2.
- **Line 5** F1 combines the two.
- **Line 6–7** Prints the hand results, then scikit-learn's. They match.

> <font color='green'>**Result**</font> The only difference between precision and recall is the denominator. FP is in precision's denominator and FN is in recall's.

> <font color='#b45309'>**Common mistake**</font> Putting FN in precision's denominator. Ask: "out of what?" Precision is out of the flagged orders; recall is out of the real cancellations.

### <font color='green'>Extending it: the real model at 0.5</font>

```python
print(round(precision_score(yte, pred, zero_division=0), 3),
      round(recall_score(yte, pred), 3),
      round(f1_score(yte, pred, zero_division=0), 3))
```

**Output**

```
0.0 0.0 0.0
```

> <font color='green'>**Result**</font> All three are 0. This is the honest picture that the 0.9 accuracy hid: at 0.5, the model catches nothing. `zero_division=0` is needed because nothing was flagged, so precision would otherwise divide by 0.

### <font color='green'>Extending it: choose the threshold yourself</font>

> <font color='purple'>**What if we flag an order at a lower probability than 0.5?**</font>

**Predict before running: As the threshold drops, which way will precision and recall move?**

```python
for t in [0.5, 0.1, 0.08, 0.06]:
    pred_t = (proba >= t).astype(int)
    print(t, pred_t.sum(), round(precision_score(yte, pred_t, zero_division=0), 3), round(recall_score(yte, pred_t), 3))
```

**Output**

```
0.5 0 0.0 0.0
0.1 8 0.125 0.333
0.08 14 0.143 0.667
0.06 21 0.143 1.0
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Tries four thresholds. Each one is written out, never left to a hidden default.
- **Line 2** `proba >= t` turns probabilities into 0/1 labels at threshold `t`.
- **Line 3** Prints the threshold, how many orders were flagged, precision and recall.

> <font color='green'>**Result**</font> At 0.06 the flag catches all 3 cancellations, but it flags 21 of 30 orders, so most flags are false alarms. At 0.1 it flags only 8 orders but catches 1. The threshold is a business choice: how many wasted meals is a false alarm worth?

### <font color='green'>Student try</font> `6 min`

The restaurant says: "Catch at least 2 of the 3 cancellations, with as few false alarms as possible." Test thresholds 0.08 and 0.07. Print the confusion matrix for each, then pick one.

> <font color="red">**🎯 Instructor Note**</font> This checks MLEVAL-019, where the threshold must be explicit, and MLEVAL-007 again. Solution:

```python
for t in [0.08, 0.07]:
    print(t, confusion_matrix(yte, (proba >= t).astype(int)).ravel())
```

**Output**

```
0.08 [15 12  1  2]
0.07 [11 16  1  2]
```

> <font color="red">**🎯 Instructor Note**</font> Both catch 2 of 3 (TP = 2), but 0.08 has 12 false alarms against 16, so **0.08** is the answer. If a learner asks for an even better threshold: the second cancellation's probability is 0.084, so any threshold between 0.08 and 0.084 does slightly better.

### <font color='green'>Recap from 9.2: class_weight</font>

> **Brief mention (3 min).** This is session 9.2's LO. Show it as another way to rebalance, then move on.

```python
model_bal = LogisticRegression(max_iter=1000, class_weight="balanced").fit(Xtr, ytr)
pred_bal = (model_bal.predict_proba(Xte)[:, 1] >= 0.5).astype(int)
print(confusion_matrix(yte, pred_bal).ravel())
```

**Output**

```
[21  6  2  1]
```

> <font color='green'>**Result**</font> At an ordinary 0.5 threshold, the balanced model catches 1 of 3 with 6 false alarms. It shifts the probabilities so the default threshold is less blind.

### <font color='purple'>Quiz 4 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** A matrix has TP = 4, FP = 6, FN = 1. What is the precision?

**Options:**
- A) 0.8
- B) 0.4
- C) 0.6
- D) 0.25

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: 0.8 is recall, 4 / (4 + 1).
- **B)** Correct: precision is TP / (TP + FP) = 4 / 10 = 0.4.
- **C)** Wrong: 0.6 is the share of flags that were false alarms, 6 / 10.
- **D)** Wrong: there is no 4-out-of-16 calculation here.

---

## <font color='blue'>Topic 5: Every Threshold at Once: ROC and AUC</font> `17 min`

> **MLEVAL-016 · Level 3.** Learners compute an AUC themselves, and they must use probabilities, not labels.

> <font color='purple'>**Instead of trying thresholds one at a time, can we score the model at every threshold at once?**</font>

### <font color='green'>Example: compute the ROC curve and AUC</font>

**Predict before running: Will the AUC be closer to 0.5 or to 1.0?**

```python
from sklearn.metrics import roc_curve, roc_auc_score

fpr, tpr, thresholds = roc_curve(yte, proba)
auc = roc_auc_score(yte, proba)
print(len(thresholds), round(auc, 3))
```

**Output**

```
9 0.617
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** For every threshold the data supports, computes the true-positive rate (recall) and the false-positive rate.
- **Line 4** Computes the area under that curve (AUC), one number covering all thresholds.
- **Line 5** Prints how many thresholds were checked and the AUC.

<p align="center"><img src="images/02_roc_curve.png" alt="ROC curve for the cancellation classifier rising above the diagonal random-guessing line, with an AUC of 0.617" width="900"></p>

> **Brief mention (1 min) on the picture:** the diagonal is random guessing, and a curve further towards the top-left corner is better.

> <font color='green'>**Result**</font> AUC is 0.617. A random guess scores 0.5 and a perfect separator scores 1.0. These 4 features carry some signal about cancellation, but not a strong one.

### <font color='green'>Extending it: the mistake that gives 0.5</font>

**Predict before running: What happens if we pass the 0/1 labels instead of the probabilities?**

```python
print(round(roc_auc_score(yte, pred), 3))
```

**Output**

```
0.5
```

> <font color='green'>**Result**</font> No error is raised, just a wrong answer. `pred` is all 0s, so there is nothing to rank, and the AUC falls to 0.5. ROC and AUC must use `predict_proba`, never `predict`.

> <font color='#b45309'>**Common mistake**</font> Writing `roc_auc_score(y_test, model.predict(X_test))`. It runs, but it throws away the ranking that AUC measures.

### <font color='green'>Student try</font> `4 min`

Compute the AUC of `model2`, the two-feature model from Topic 1. Is it better or worse than the four-feature model's 0.617?

> <font color="red">**🎯 Instructor Note**</font> Solution below. It is slightly higher (0.642), but with only 3 cancellations in the test set, don't read much into a difference this small. Cross-validation (IM 22) deals with this properly.

```python
print(round(roc_auc_score(yte, proba2), 3))
```

**Output**

```
0.642
```

### <font color='purple'>Quiz 5 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Which line correctly computes the AUC?

**Options:**
- A) `roc_auc_score(yte, model.predict(Xte))`
- B) `roc_auc_score(model.predict_proba(Xte)[:, 1], yte)`
- C) `roc_auc_score(yte, model.predict_proba(Xte)[:, 1])`
- D) `roc_auc_score(yte, (proba >= 0.5).astype(int))`

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: `.predict()` gives labels, so the ranking is lost.
- **B)** Wrong: the arguments are swapped. True labels come first.
- **C)** Correct: true labels first, then the probability of the positive class.
- **D)** Wrong: this is the same as A, labels at a 0.5 threshold.

---

## <font color='blue'>Closing: Outcome & Summary</font> `12 min`

Back to the problem: can we warn the kitchen before an order cancels? We answer it using each topic once.

> <font color='purple'>**1. Does the model produce something we can threshold?**</font>

Yes. `predict_proba` gives a cancellation probability for every order, from 0.007 to 0.203 across the 30 test orders.

> <font color='purple'>**2. Why can't we trust the headline accuracy?**</font>

Guessing "not cancelled" for everyone already scores 90%. The trained model at 0.5 scores the same, and it caught 0 of 3 cancellations.

> <font color='purple'>**3. What actually works, and how well?**</font>

```python
for t in [0.5, 0.08]:
    tn, fp, fn, tp = confusion_matrix(yte, (proba >= t).astype(int)).ravel()
    print(f"threshold {t}: caught {tp} of {tp + fn}, false alarms {fp}")
print("AUC", round(auc, 3))
```

**Output**

```
threshold 0.5: caught 0 of 3, false alarms 0
threshold 0.08: caught 2 of 3, false alarms 12
AUC 0.617
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1–3** Recomputes the catches and false alarms at the default threshold and at the one chosen in Topic 4.
- **Line 4** Restates the AUC from Topic 5.

### <font color='green'>Outcome</font>

| | Default (0.5) | Threshold 0.08 | class_weight='balanced' (recap) |
|:--|:-:|:-:|:-:|
| Cancellations caught (of 3) | 0 | 2 | 1 |
| False alarms | 0 | 12 | 6 |
| Precision | 0.000 | 0.143 | 0.143 |
| Recall | 0.000 | 0.667 | 0.333 |

<p align="center"><img src="images/03_precision_recall_compare.png" alt="Bar chart comparing precision and recall across threshold 0.5, threshold 0.09, and class_weight balanced" width="900"></p>

> <font color="red">**🎯 Instructor Note**</font> The chart was made for the earlier version of this session and shows a 0.09 threshold, not 0.08. Use it only to show the shape of the trade-off: recall goes up and precision stays low.

> <font color='green'>**Therefore,**</font> don't ship the default-threshold model, because it is no better than doing nothing. A threshold chosen on purpose, here 0.08, catches 2 of 3 cancellations at the cost of 12 false alarms. Whether that trade is worth it is a decision for the restaurant. An AUC of 0.617 says better features would help more than any threshold.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll next to the Outcome table: compare learners' guesses with the real 12 of 120.

### <font color='green'>Summary</font>

| Learning objective | Level | Takeaway |
|:--|:-:|:--|
| Train logistic regression (CLF-005) | 3 | `.fit()` on a 0/1 target, then `predict_proba(...)[:, 1]`; return probabilities, not just labels |
| Accuracy on imbalanced data (MLEVAL-011) | 2 | With 27 : 3, "always no" scores 90% and catches nothing |
| Confusion matrix (MLEVAL-007) | 3 | Rows are actual, columns are predicted; FP is a false alarm, FN is a miss |
| Precision, recall, F1 (MLEVAL-009) | 3 | Precision is out of the flagged orders (TP + FP); recall is out of the real positives (TP + FN) |
| Threshold (MLEVAL-019) | 3 | Write `proba >= t` with `t` chosen on purpose; lower `t` raises recall and adds false alarms |
| ROC and AUC (MLEVAL-016) | 3 | Use probabilities; labels give a wrong AUC of 0.5 |
| **Practical value** | | Choosing the threshold on purpose turns a model that is accurate but useless into one that flags real risk |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
