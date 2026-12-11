# <font color='#1d4ed8'>Lecture Script: Logistic Regression & Classification Metrics</font>

---

## <font color='blue'>Agenda</font>

The lecture runs as four topics. Each topic ends with a quiz.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Train the cancellation model | Train a logistic regression model for a binary target | 30 |
| 2 | Read the confusion matrix | Construct a confusion matrix from predicted and actual labels<br>Explain why accuracy misleads on a heavily imbalanced dataset | 30 |
| 3 | Score it properly, and move the threshold | Compute precision, recall and F1 from a confusion matrix<br>Convert predicted probabilities into class labels at a chosen threshold | 30 |
| 4 | See every threshold at once | Compute an ROC curve and its AUC from predicted probabilities | 15 |
| — | Closing: Outcome & Summary | | 15 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: Topic 2 is where the "90% accuracy" trap lands — do not rush it. Topic 4 is short because the ROC curve mostly restates what Topic 3 already built, one threshold at a time.

---

## <font color='blue'>Scenario</font>

The same Patna food-delivery platform now wants to warn a restaurant partner before an order is likely to be cancelled, so the kitchen can hold off starting it.

| Today | Goal |
|:--|:--|
| The kitchen starts cooking the moment an order is placed, even the 1 in 10 that later cancel | A warning flag on the orders most likely to cancel, before the kitchen starts |

> <font color="red">**🎯 Instructor Note**</font> Continuing the same 120 invented orders used in Topic 1 of the last session, now with the `is_cancelled` column as the target: 12 of 120 orders were cancelled.

---

## <font color='blue'>Problem Statement</font>

A restaurant partner complains: they started cooking 3 orders yesterday that all cancelled, wasting ingredients each time. They ask the platform for a warning before they start.

> <font color='purple'>**Can we flag an order as "likely to cancel" before the kitchen starts cooking it?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "Out of 120 orders, how many do you think get cancelled?" Give learners 30 seconds to respond in chat. Reveal 12 in the Closing.

---

## <font color='blue'>What We Will Use</font>

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | `LogisticRegression` | Fits a yes/no model that outputs a probability |
| 2 | `confusion_matrix` | Counts every combination of predicted and actual label |
| 3 | `precision_score`, `recall_score`, `f1_score` | Score the positive (cancelled) class specifically |
| 4 | `roc_curve`, `roc_auc_score` | Score the model across every possible threshold at once |

> <font color='#b45309'>**Watch out for**</font>
> - Logistic regression predicts a probability between 0 and 1, then a threshold turns it into yes/no.
> - With 108 "not cancelled" orders and 12 "cancelled", always guessing "not cancelled" already scores 90% accuracy.
> - Precision and recall are each about the positive class (here, "cancelled"); read which one a question is really asking about.
> - Lowering the threshold raises recall and tends to lower precision — it is a trade, not a free improvement.

---

## <font color='blue'>How: Walking Through the Cancellation Flag</font>

```mermaid
flowchart LR
    A["Topic 1<br>Train the cancellation model"] --> B["Topic 2<br>Read the confusion matrix"]
    B --> C["Topic 3<br>Score it, move the threshold"]
    C --> D["Topic 4<br>See every threshold at once"]
    D --> E["Closing<br>Should we flag this order?"]
    style A fill:#dbeafe,stroke:#2563eb
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#fef3c7,stroke:#d97706
    style D fill:#ede9fe,stroke:#7c3aed
    style E fill:#fee2e2,stroke:#dc2626
```

---

## <font color='blue'>Topic 1: Train the Cancellation Model</font> `30 min`

> <font color='purple'>**Last session we predicted a number, delivery time. Cancelled or not is a yes/no — does the same tool still work?**</font>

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
- **Line 7** Splits into 90 training and 30 test rows, `stratify=y` keeps the cancellation rate steady in both.
- **Line 8** Prints each split's size and cancelled-order count.

> <font color='green'>**Result**</font> 9 of 90 training orders are cancelled and 3 of 30 test orders are cancelled — both close to the overall 1-in-10 rate.

### <font color='green'>Extending it: fit logistic regression and read its coefficients</font>

```python
from sklearn.linear_model import LogisticRegression

model = LogisticRegression(max_iter=1000).fit(Xtr, ytr)
for name, coef in zip(feat_cols, model.coef_[0]):
    print(name, round(coef, 4))
print("intercept", round(model.intercept_[0], 4))
```

**Output**

```
distance_km -0.0454
order_value 0.0015
item_count -0.6452
discount_amount 0.0004
intercept -0.8627
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Imports logistic regression.
- **Line 3** Fits it on the training rows.
- **Line 4–5** Prints each feature's coefficient.
- **Line 6** Prints the intercept.

> <font color='green'>**Result**</font> `item_count`'s coefficient (-0.6452) is the largest in size: more items in the order is associated with a lower chance of cancellation. The others are close to 0.

### <font color='green'>Extending it: ask for a probability, not just a label</font>

> <font color='purple'>**What does the model actually output before any yes/no decision is made?**</font>

```python
proba = model.predict_proba(Xte)[:, 1]
print(proba[:5].round(3))
```

**Output**

```
[0.122 0.097 0.081 0.154 0.061]
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `predict_proba` returns two columns (probability of 0, probability of 1); `[:, 1]` keeps the "cancelled" probability.
- **Line 2** Prints the first 5 test orders' cancellation probability.

> <font color='green'>**Result**</font> Every probability here is under 0.2 — none of these 5 orders looks likely to cancel on its own. Turning these into a yes/no flag is Topic 3's job.

### <font color='purple'>Quiz 1</font>

**Question:** `model.predict_proba(Xte)[:, 1]` returns values like 0.122 and 0.061. What do these numbers represent?

**Options:**
- A) The model's confidence that the order will NOT cancel
- B) The predicted probability that the order will cancel
- C) The order's distance in kilometres, rescaled
- D) The final yes/no decision, already made

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: that is column 0 of `predict_proba`'s output; `[:, 1]` selects the cancellation probability specifically.
- **B)** Correct: logistic regression outputs a probability for the positive class (here, cancelled), before any threshold is applied.
- **C)** Wrong: these numbers come from the fitted model, not directly from any one input column.
- **D)** Wrong: a probability is not yet a decision — Topic 3 shows how a threshold turns it into one.

---

## <font color='blue'>Topic 2: Read the Confusion Matrix</font> `30 min`

> <font color='purple'>**If this model simply said "not cancelled" for every order, how good would it look on paper?**</font>

### <font color='green'>Example: the accuracy trap</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Ask learners to guess the accuracy of always predicting "not cancelled" before revealing. Expected: a surprisingly high number.

```python
from sklearn.metrics import accuracy_score

always_not_cancelled = pd.Series(0, index=yte.index)
acc = accuracy_score(yte, always_not_cancelled)
print(round(acc, 3))
```

**Output**

```
0.9
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Imports the accuracy function.
- **Line 3** Builds a prediction of 0 ("not cancelled") for every single test order.
- **Line 4–5** Computes and prints the accuracy of this prediction.

> <font color='green'>**Result**</font> Guessing "not cancelled" every time, without looking at a single feature, already scores 90% accuracy — because 27 of the 30 test orders genuinely were not cancelled.

### <font color='green'>Extending it: build the confusion matrix for the real model</font>

```python
from sklearn.metrics import confusion_matrix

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

- **Line 1** Imports the confusion matrix function.
- **Line 3** Turns each probability into a label at the default 0.5 threshold.
- **Line 4–5** Builds and prints the confusion matrix: rows are actual labels, columns are predicted labels.
- **Line 6** Prints accuracy for comparison.

<p align="center"><img src="images/01_confusion_matrix.png" alt="Confusion matrix for the logistic regression at threshold 0.5: 27 true negatives, 0 false positives, 3 false negatives, 0 true positives" width="900"></p>

> <font color='green'>**Result**</font> The model predicted "not cancelled" for all 30 test orders. It caught 0 of the 3 real cancellations, yet its accuracy is still 0.9 — identical to simply guessing "not cancelled" every time.

> <font color='#b45309'>**Common mistake**</font> Reporting accuracy alone on an imbalanced target. A model can score the same as doing nothing useful and still look fine on that one number.

### <font color='purple'>Quiz 2</font>

**Question:** Both "always predict not cancelled" and the fitted model score 0.9 accuracy on the test set. Why is accuracy a misleading headline number here?

**Options:**
- A) Accuracy is never a valid metric for any classifier
- B) With only 3 of 30 test orders cancelled, predicting the majority class alone already reaches 90%, so accuracy cannot tell the two approaches apart
- C) The confusion matrix must be wrong if accuracy is this high
- D) 0.9 is too low to be meaningful

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: accuracy is useful on a roughly balanced target; the problem here is the 9-to-1 imbalance.
- **B)** Correct: when one class dominates this heavily, a model that never predicts the rare class can still match or beat a genuinely useful one on accuracy alone.
- **C)** Wrong: the confusion matrix is correct; it is exactly what reveals the problem accuracy hides.
- **D)** Wrong: 0.9 sounds high, which is precisely why it misleads without the confusion matrix alongside it.

---

## <font color='blue'>Topic 3: Score It Properly, and Move the Threshold</font> `30 min`

> <font color='purple'>**The confusion matrix shows 0 cancellations caught. What single numbers describe that failure, and can we fix it?**</font>

### <font color='green'>Example: precision, recall and F1 at the default threshold</font>

```python
from sklearn.metrics import precision_score, recall_score, f1_score

prec = precision_score(yte, pred, zero_division=0)
rec = recall_score(yte, pred, zero_division=0)
f1 = f1_score(yte, pred, zero_division=0)
print(round(prec, 3), round(rec, 3), round(f1, 3))
```

**Output**

```
0.0 0.0 0.0
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Imports the three metric functions.
- **Line 3** Precision: of the orders flagged "cancelled," what share really were? (Here, none were flagged, so it is 0.)
- **Line 4** Recall: of the orders that really cancelled, what share did we catch? (None.)
- **Line 5** F1: the balance of precision and recall, also 0 here.

> <font color='green'>**Result**</font> All three scores are 0.0, which is the honest picture the 0.9 accuracy hid: this model, at this threshold, catches no cancellations at all.

### <font color='green'>Extending it: lower the threshold to catch more</font>

> <font color='purple'>**What if we flag an order as "likely to cancel" at a lower probability, say 0.09 instead of 0.5?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: recall rises above 0, precision stays low, because the rare class is hard to separate cleanly.

```python
pred_low = (proba >= 0.09).astype(int)
cm_low = confusion_matrix(yte, pred_low)
print(cm_low)
print(round(precision_score(yte, pred_low, zero_division=0), 3),
      round(recall_score(yte, pred_low, zero_division=0), 3))
```

**Output**

```
[[19  8]
 [ 2  1]]
0.111 0.333
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Flags an order "cancelled" whenever its probability is 0.09 or higher.
- **Line 2–3** Builds and prints the new confusion matrix.
- **Line 4–5** Prints precision and recall at this lower threshold.

> <font color='green'>**Result**</font> Recall rose from 0.0 to 0.333 (1 of 3 cancellations caught) but precision dropped to 0.111 — 8 orders were flagged that did not actually cancel. Lowering the threshold traded false alarms for one more catch.

### <font color='green'>Extending it: let the model itself rebalance, with class_weight</font>

> <font color='purple'>**Instead of hand-picking a threshold, can the model weigh the rare class more heavily while training?**</font>

```python
model_bal = LogisticRegression(max_iter=1000, class_weight="balanced").fit(Xtr, ytr)
pred_bal = (model_bal.predict_proba(Xte)[:, 1] >= 0.5).astype(int)
print(confusion_matrix(yte, pred_bal))
print(round(precision_score(yte, pred_bal, zero_division=0), 3),
      round(recall_score(yte, pred_bal, zero_division=0), 3),
      round(f1_score(yte, pred_bal, zero_division=0), 3))
```

**Output**

```
[[21  6]
 [ 2  1]]
0.143 0.333 0.2
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Refits logistic regression with `class_weight="balanced"`, which penalises mistakes on the rare class more during training.
- **Line 2** Predicts at the ordinary 0.5 threshold this time.
- **Line 3** Prints the new confusion matrix.
- **Line 4–6** Prints precision, recall and F1.

> <font color='green'>**Result**</font> `class_weight="balanced"` reaches the same recall (0.333) as the lowered threshold, with fewer false alarms (6 instead of 8) and a slightly better F1 (0.2 vs 0.167) — a cleaner way to rebalance than hand-picking a threshold.

### <font color='purple'>Quiz 3</font>

**Question:** Lowering the threshold from 0.5 to 0.09 changed recall from 0.0 to 0.333 and precision from 0.0 to 0.111. What general rule does this illustrate?

**Options:**
- A) Lowering the threshold always improves every metric
- B) Lowering the threshold flags more orders as positive, which tends to raise recall and lower precision
- C) The threshold has no effect once the model is trained
- D) Precision and recall must always be equal

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: precision fell as recall rose; the two moved in opposite directions, not both up.
- **B)** Correct: a lower threshold means more orders cross it and get flagged positive, catching more true positives (higher recall) but also more false positives (lower precision).
- **C)** Wrong: the same trained model gave completely different confusion matrices at 0.5 and 0.09 — only the threshold changed.
- **D)** Wrong: here they are 0.111 and 0.333, clearly not equal; they only tend to trade off, not match.

---

## <font color='blue'>Topic 4: See Every Threshold at Once</font> `15 min`

> <font color='purple'>**Instead of checking 0.5, then 0.09, one at a time, can we see how the model performs at every possible threshold?**</font>

### <font color='green'>Example: build the ROC curve</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: an AUC above 0.5 (better than random) but well below 1.0, matching how weak these 4 features are at separating the classes.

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

- **Line 1** Imports the ROC curve and AUC functions.
- **Line 3** Computes the true-positive rate and false-positive rate at every threshold the data supports.
- **Line 4** Computes the area under that curve (AUC), a single-number summary across all thresholds.
- **Line 5** Prints how many thresholds were checked and the AUC.

<p align="center"><img src="images/02_roc_curve.png" alt="ROC curve for the cancellation classifier rising above the diagonal random-guessing line, with an AUC of 0.617" width="900"></p>

> <font color='green'>**Result**</font> AUC is 0.617 — better than the 0.5 a random guess would score, but far from the 1.0 of a perfect separator. The 4 features carry some signal about cancellation, but not a strong one.

<p align="center"><img src="images/03_precision_recall_compare.png" alt="Bar chart comparing precision and recall across three approaches: threshold 0.5, threshold 0.09, and class_weight balanced" width="900"></p>

### <font color='purple'>Quiz 4</font>

**Question:** An ROC curve's AUC is 0.617. What does this value mean?

**Options:**
- A) The model is 61.7% accurate
- B) Given one cancelled and one non-cancelled order at random, the model ranks the cancelled one higher about 61.7% of the time
- C) 61.7% of orders were correctly flagged as cancelled
- D) The model should be discarded because AUC is below 1.0

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: AUC is not accuracy; it summarises ranking quality across every threshold, not one accuracy number.
- **B)** Correct: this is the precise meaning of AUC — the probability the model scores a random positive example higher than a random negative one.
- **C)** Wrong: that is closer to recall at one specific threshold, not what AUC measures.
- **D)** Wrong: AUC of 1.0 is a perfect, usually unrealistic, separator; 0.617 shows real but weak signal, which is a normal, usable result worth improving rather than discarding.

---

## <font color='blue'>Closing: Outcome & Summary</font> `15 min`

Back to the problem: can we warn the kitchen before an order cancels? We answer it using each topic once.

> <font color='purple'>**1. Does the model produce something we can threshold?**</font>

Yes: `predict_proba` gives a cancellation probability for every order, like 0.061 to 0.203 across the 30 test orders.

> <font color='purple'>**2. Why can't we just trust the headline accuracy?**</font>

Because guessing "not cancelled" for everyone already scores 90% accuracy, the same as the trained model at its default threshold — and that model caught 0 of 3 real cancellations.

> <font color='purple'>**3. What actually works, and how well?**</font>

```python
print("default:     precision 0.0   recall 0.0")
print("threshold 0.09: precision 0.111 recall 0.333")
print("balanced:    precision 0.143 recall 0.333, AUC", round(auc, 3))
```

**Output**

```
default:     precision 0.0   recall 0.0
threshold 0.09: precision 0.111 recall 0.333
balanced:    precision 0.143 recall 0.333, AUC 0.617
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1–3** Restates each approach's score from Topics 2–4 side by side for the final comparison.

<p align="center"><img src="images/03_precision_recall_compare.png" alt="Bar chart comparing precision and recall across threshold 0.5, threshold 0.09, and class_weight balanced, used again to summarise the Closing" width="900"></p>

### <font color='green'>Outcome</font>

| | Default (0.5) | Threshold 0.09 | class_weight='balanced' |
|:--|:-:|:-:|:-:|
| Cancellations caught (of 3) | 0 | 1 | 1 |
| False alarms | 0 | 8 | 6 |
| Precision | 0.000 | 0.111 | 0.143 |
| Recall | 0.000 | 0.333 | 0.333 |

> <font color='green'>**Therefore,**</font> the platform should not ship the default-threshold model — it is accuracy-equivalent to doing nothing. `class_weight="balanced"` reaches the same recall as a hand-picked low threshold with fewer false alarms, so it is the better starting point for a kitchen warning flag, even though an AUC of 0.617 says there is real room to improve with better features.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll next to the Outcome table: compare learners' guesses for the cancellation count with the real 12 of 120.

### <font color='green'>Summary</font>

| Learning objective | Takeaway |
|:--|:--|
| Train logistic regression | `LogisticRegression().fit(X, y)` on a 0/1 target learns one coefficient per feature plus an intercept |
| Confusion matrix | A 2×2 table of actual vs predicted labels, the starting point for every classification metric |
| Accuracy on imbalanced data | With 108 "not cancelled" vs 12 "cancelled", 90% accuracy can mean catching nothing |
| Precision, recall, F1 | Precision asks "of flagged orders, how many really cancelled?"; recall asks "of real cancellations, how many did we catch?" |
| Threshold tuning | Lowering the threshold raises recall and lowers precision — a trade, not a free win |
| ROC curve and AUC | AUC (0.617) summarises ranking quality across every threshold in one number |
| **Practical value** | Choosing the right threshold, or letting `class_weight` rebalance training, turns a technically-accurate but useless model into one that actually flags some real risk |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
