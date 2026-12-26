# <font color='#1d4ed8'>Lecture Script: Features, Outliers and Relationships</font>

---

## <font color='blue'>Topics and LO Levels</font>

> <font color="red">**🎯 Instructor Note**</font> The level of each LO comes from the LO bank. **Level 4 (Analyze)**: learners reason from evidence to a conclusion and defend it. **Level 2 (Understand)**: learners read a chart or number and say what it means; no coding task. **Level 1 (Remember)**: learners recognise and label.

| Topic | LO_ID | Learning objective | Level | Type |
|:-:|:--|:--|:-:|:-:|
| 1 | MLFOUND-004 | Identify the features and the target in a described dataset | 1 | Remember |
| 2 | EDA-009 | Interpret a boxplot to locate extreme values in a variable | 2 | Understand |
| 3 | EDA-011 | Interpret a scatterplot to state the direction, form and strength of a relationship | 2 | Understand |
| 4 | STAT-012 | Interpret the sign and strength of a correlation coefficient | 2 | Understand |
| 5 | EDA-012 | Interpret a correlation matrix to shortlist candidate drivers of a target variable | 2 | Understand |
| 6 | EDA-013 | Analyze a cross-tabulation of two categorical variables to identify an association | 4 | Analyze |
| 7 | EDA-014 | Compare a metric's distribution across two segments, naming where they diverge | 2 | Understand |

Not today's LOs, so mention only briefly: removing or capping outliers, the correlation formula, statistical tests, and cause and effect (Masterclass in Session 15.3).

---

## <font color='blue'>Agenda</font>

The lecture runs as seven topics. Each topic ends with an **optional** quiz, which is not counted in the planned minutes; use it if time allows. The content below is planned for 104 minutes (about 87%). The remaining 16 minutes are buffer time, so planned content plus buffer makes the full 120 minutes.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | What are we explaining, and with what? | Identify the features and the target in a described dataset | 8 |
| 2 | Spot the extreme values with a boxplot | Interpret a boxplot to locate extreme values in a variable | 14 |
| 3 | Read a scatterplot: direction, form, strength | Interpret a scatterplot to state the direction, form and strength of a relationship | 12 |
| 4 | One number for a relationship: correlation | Interpret the sign and strength of a correlation coefficient | 12 |
| 5 | Which columns move with the target? | Interpret a correlation matrix to shortlist candidate drivers of a target variable | 16 |
| 6 | Two categories: compare shares, not counts | Analyze a cross-tabulation of two categorical variables to identify an association | 18 |
| 7 | Rainy days and dry days: what exactly differs? | Compare a metric's distribution across two segments, naming where they diverge | 12 |
| — | Closing: Outcome & Summary | | 12 |
| | **Planned content** | | **104** |
| — | Buffer: edge cases and doubts, picked by the IM | | 16 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: Five of the seven LOs are level 2 and one is level 1. In those topics you run the code, and learners do the talking: aim for several voices in every room check. Topic 6 is the only level 4 LO and has the student try, so protect its 18 minutes. Learners need `data/chai_deliveries.csv` uploaded to Colab (in a `data` folder) before class. The 16-minute buffer has no set content. Use it for edge cases and doubts you choose, as they come up during the session. If it isn't needed, finish with open doubts.

---

## <font color='blue'>Scenario</font>

Meera's Chai Adda now delivers. The menu promises "within 30 minutes", and some customers are complaining. She has 240 delivery records (`data/chai_deliveries.csv`) and a theory: "It's the rain."

| Today | Goal |
|:--|:--|
| 240 rows, 11 columns, and one theory | A shortlist of what really goes with slow deliveries, backed by charts and shares, and an honest answer about the rain |

> <font color="red">**🎯 Instructor Note**</font> All data is invented and already clean; cleaning was Session 7.2. `late` is "Late" when `delivery_min` is above 30. `prep_min` is the kitchen's time, and `delivery_min` is the total from order to door. Outputs are from pandas 2.3 and Seaborn 0.13.

---

## <font color='blue'>Problem Statement</font>

Meera counts the late deliveries: 39 on rainy days and 37 on dry days. "See, almost the same. So it isn't the rain after all."

> <font color='purple'>**Is Meera right to drop her theory? And if we want to know what goes with a slow delivery, where do we look?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "39 late deliveries in the rain, 37 when dry. Does rain matter?" Options: No, the counts are almost the same / Yes / We need one more number. Give learners 30 seconds. Reveal in the Closing (we need the totals: there were far fewer rainy deliveries).

---

## <font color='blue'>What We Will Use</font>

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | Target, feature, neither | Name what we explain, and what might explain it |
| 2 | `sns.boxplot`, the 1.5 × IQR rule | Which values are unusually far out? |
| 3 | `sns.scatterplot` | Direction, form, strength |
| 4 | `.corr()` | One number from −1 to 1 for a straight-line pattern |
| 5 | `sns.heatmap` | All correlations at once |
| 6 | `pd.crosstab(normalize="index")` | Shares within each row |
| 7 | `sns.histplot`, `describe` | Two groups on one chart |

> <font color='#b45309'>**Watch out for**</font>
> - An outlier is a question, not a mistake. Find out first; delete later, if ever.
> - A correlation near 0 means "no **straight-line** pattern". There may be a curve. Look at the plot.
> - Groups of different sizes can't be compared by counts. Use shares.
> - "Goes with" isn't "causes".

---

## <font color='blue'>How: From One Theory to a Tested Shortlist</font>

```mermaid
flowchart LR
    A["Topic 1<br>Features and target"] --> B["Topic 2<br>Boxplot"]
    B --> C["Topic 3<br>Scatterplot"]
    C --> D["Topic 4<br>Correlation"]
    D --> E["Topic 5<br>Correlation matrix"]
    E --> G["Topic 6<br>Cross-tabulation"]
    G --> H["Topic 7<br>Compare two groups"]
    H --> F["Closing<br>What makes a delivery late?"]
    style A fill:#f3f4f6,stroke:#6b7280
    style B fill:#fef3c7,stroke:#d97706
    style C fill:#fef3c7,stroke:#d97706
    style D fill:#fef3c7,stroke:#d97706
    style E fill:#fef3c7,stroke:#d97706
    style G fill:#dbeafe,stroke:#2563eb
    style H fill:#fef3c7,stroke:#d97706
    style F fill:#fee2e2,stroke:#dc2626
```

> <font color="red">**🎯 Instructor Note**</font> Grey is level 1 (recognise and label), amber is level 2 (read and explain), and blue is level 4 (learners analyse and defend).

---

## <font color='blue'>Topic 1: What are we explaining, and with what?</font> `8 min`

> **MLFOUND-004 · Level 1.** Learners must be able to mark each column as target, feature or neither.

> <font color='purple'>**"Why are deliveries slow?" Which column holds the thing we're asking about?**</font>

> <font color="red">**🎯 Instructor Note**</font> Run this yourself; learners only watch.

**Predict before running: How many of the 11 columns could help explain delivery time?**

```python
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

pd.set_option("display.width", 140)
pd.set_option("display.max_columns", None)
orders = pd.read_csv("data/chai_deliveries.csv")
print(orders.shape)
print(orders.head(3).to_string())
```

**Output**

```
(240, 11)
  order_id    stall  order_hour  distance_km  items  bill_amount  prep_min  temp_c  rain  delivery_min     late
0     D501    Baner           9          1.2      3          130       4.0    22.6  Rain          21.6  On time
1     D502  Kothrud          10          3.4      7          310      10.9    28.8   Dry          27.1  On time
2     D503    Baner          12          3.6      7          300      11.9    29.6   Dry          31.9     Late
```

| Role | Meaning | Columns here |
|:--|:--|:--|
| **Target** | The thing we want to explain or predict | `delivery_min` |
| **Feature** | Something that might help explain it | `stall`, `order_hour`, `distance_km`, `items`, `bill_amount`, `prep_min`, `temp_c`, `rain` |
| **Neither** | No use as an explanation | `order_id` (just a label), `late` (made from the target itself) |

> <font color='green'>**Result**</font> One target, eight features, and two columns that are neither.

> <font color="red">**🎯 Instructor Note**</font> One-line check: read out five columns and let learners answer "target", "feature" or "neither" together. Spend a moment on `late`. It looks like a perfect clue, but it's calculated from `delivery_min`, so it only repeats the answer.

> <font color='#b45309'>**Common mistake**</font> Listing every column except the target as a feature. An ID means nothing, and a column made from the target gives the answer away.

### <font color='purple'>Quiz 1 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** A bank wants to predict whether a customer will repay a loan. Which column is **neither** a feature nor the target?

**Options:**
- A) Monthly income
- B) Repaid (yes or no)
- C) Application number
- D) Existing loans

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: it could help predict repayment, so it's a feature.
- **B)** Wrong: that's the target.
- **C)** Correct: it's only a label and says nothing about repayment.
- **D)** Wrong: it could help predict repayment, so it's a feature.

---

## <font color='blue'>Topic 2: Spot the extreme values with a boxplot</font> `14 min`

> **EDA-009 · Level 2.** Learners must be able to state the whisker rule and say which points fall outside it.

> <font color='purple'>**One delivery took 57 minutes. Is that "a bit slow" or truly unusual? Who decides?**</font>

> <font color="red">**🎯 Instructor Note**</font> Run this yourself; learners only watch and read the chart.

**Predict before running: How many dots will appear outside the whiskers?**

```python
plt.figure(figsize=(8, 2.6))
sns.boxplot(x=orders["delivery_min"], color="#93c5fd")
plt.title("Delivery time (minutes)")
plt.show()

q1, q3 = orders["delivery_min"].quantile([0.25, 0.75])
iqr = q3 - q1
print("Q1:", round(q1, 1), " median:", round(orders["delivery_min"].median(), 1), " Q3:", round(q3, 1), " IQR:", round(iqr, 1))
print("lower limit:", round(q1 - 1.5 * iqr, 1), " upper limit:", round(q3 + 1.5 * iqr, 1))
outside = orders[(orders["delivery_min"] > q3 + 1.5 * iqr) | (orders["delivery_min"] < q1 - 1.5 * iqr)]
print(outside[["order_id", "stall", "distance_km", "rain", "delivery_min"]].to_string(index=False))
```

<p align="center"><img src="images/01_boxplot_delivery.png" alt="Boxplot of delivery time with the box from 22 to 32 minutes, a median near 27, whiskers from 11 to about 47 and four separate points above 50" width="650"></p>

**Output**

```
Q1: 21.9  median: 26.6  Q3: 32.4  IQR: 10.5
lower limit: 6.2  upper limit: 48.1
order_id   stall  distance_km rain  delivery_min
    D580   Aundh          1.0  Dry          52.2
    D618   Baner          3.3 Rain          51.2
    D631   Aundh          8.5  Dry          53.4
    D694 Kothrud          3.5  Dry          56.9
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** The box covers the middle half of the deliveries, from Q1 to Q3, and the line inside is the median.
- **Line 6–7** The quartiles and the IQR, from Masterclass 2.
- **Line 9** The **whisker rule**: whiskers reach the last points within 1.5 × IQR of the box. Anything beyond is drawn as a separate dot.
- **Line 10–11** The same rule in code, to see **which** orders the dots are.

> <font color='green'>**Result**</font> The upper limit is 48.1 minutes, and four deliveries are beyond it, all above 50 minutes. No delivery was unusually fast.

### <font color='green'>Say it in two sentences</font>

| Part of the plot | What it says here |
|:--|:--|
| Box | Half of all deliveries take 22 to 32 minutes |
| Line in the box | The median: 26.6 minutes |
| Whiskers | The ordinary range: 11 to about 47 minutes |
| Dots | Four unusual deliveries, from 51 to 57 minutes |

> <font color='green'>**The explanation learners should be able to give**</font> The box holds the middle half of the values. The whiskers go out to the last value within 1.5 times the box's length, and any dot beyond them is unusually far from the rest. A dot tells me where to look; it doesn't tell me that the value is wrong.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners to state the whisker rule and name the orders outside it. Then ask, "Should we delete them?" (Not yet. D631 was the farthest order of all, 8.5 km, so its time makes sense. D580 took 52 minutes for 1 km, which distance can't explain. Ring the stalls first: was there a breakdown or a wrong address?)

> <font color='#b45309'>**Common mistake**</font> Deleting every dot automatically. These four customers waited nearly an hour. They may be the most important rows in the file.

### <font color='purple'>Quiz 2 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Q1 is 20, Q3 is 30. Which value would a boxplot show as a separate dot?

**Options:**
- A) 10
- B) 31
- C) 44
- D) 50

**Correct Answer:** D

**Explanation:**
- **A)** Wrong: the lower limit is 20 − 15 = 5, so 10 is inside.
- **B)** Wrong: just above the box, but well inside the whisker range.
- **C)** Wrong: the upper limit is 30 + 15 = 45, so 44 is just inside.
- **D)** Correct: the IQR is 10, so the upper limit is 30 + 1.5 × 10 = 45, and 50 is beyond it.

---

## <font color='blue'>Topic 3: Read a scatterplot: direction, form, strength</font> `12 min`

> **EDA-011 · Level 2.** Learners must be able to describe a scatterplot in one line and tell a curved pattern from a weak straight one.

> <font color='purple'>**In Session 7.1 you drew scatterplots. Today: what exactly do they say?**</font>

> <font color="red">**🎯 Instructor Note**</font> Run this yourself; learners only watch, then describe the four charts.

**Predict before running: Which of the four will show a pattern that isn't a straight line?**

```python
pairs = [("distance_km", "delivery_min"), ("items", "bill_amount"), ("order_hour", "temp_c"), ("temp_c", "delivery_min")]
fig, axes = plt.subplots(2, 2, figsize=(11, 8))
for ax, (x, y), name in zip(axes.flat, pairs, "ABCD"):
    sns.scatterplot(data=orders, x=x, y=y, ax=ax)
    ax.set_title(f"{name}: {x} and {y}")
plt.tight_layout()
plt.show()
```

<p align="center"><img src="images/02_four_scatterplots.png" alt="Four scatterplots: A distance and delivery time rising together, B items and bill amount rising tightly, C temperature rising until early afternoon and falling after, D temperature and delivery time with no pattern" width="850"></p>

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Four pairs of numeric columns, written as (x, y).
- **Line 3–5** One small chart per pair, labelled A to D.

### <font color='green'>Say it in two sentences</font>

Describe every scatterplot with three words:

| Chart | Direction | Form | Strength | In one line |
|:-:|:--|:--|:--|:--|
| A | Up | Straight | Fairly strong | Farther deliveries take longer, with some scatter |
| B | Up | Straight | Very strong | More items, bigger bill, almost on a line |
| C | Up, then down | **Curved** | Clear | It gets warmer until early afternoon, then cooler |
| D | None | None | None | Temperature says nothing about delivery time |

> <font color='green'>**The explanation learners should be able to give**</font> I look at three things: does the cloud go up or down (direction), is it a straight line or a curve (form), and how tightly do the dots follow the pattern (strength). A tight curve is a strong relationship, even though it isn't a line.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners to describe one chart each, using all three words. Then compare C and D: "Neither is a straight line. So what's the difference?" In C the dots follow a clear shape; in D they follow nothing. Separating those two is what this LO asks for.

> <font color='#b45309'>**Common mistake**</font> Calling chart C "a weak relationship". It's a strong one that bends.

### <font color='purple'>Quiz 3 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** A scatterplot of practice hours and mistakes in typing shows dots falling steadily from top left to bottom right, close to a line. Which description fits?

**Options:**
- A) Up, straight, strong
- B) Down, straight, strong
- C) Down, curved, weak
- D) No relationship

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: the dots go down as hours increase.
- **B)** Correct: more practice goes with fewer mistakes, and the dots stay near a line.
- **C)** Wrong: the dots are close to a straight line.
- **D)** Wrong: there's a clear downward pattern.

---

## <font color='blue'>Topic 4: One number for a relationship: correlation</font> `12 min`

> **STAT-012 · Level 2.** Learners must be able to put a coefficient into words about the two columns, without overstating it.

> <font color='purple'>**"Fairly strong" to me may be "weak" to you. Can we put a number on it?**</font>

> <font color="red">**🎯 Instructor Note**</font> Run this yourself; learners only watch.

**Predict before running: Chart C had a very clear pattern. Will its number be close to 1?**

```python
for (x, y), name in zip(pairs, "ABCD"):
    r = orders[x].corr(orders[y])
    print(f"{name}: {x} and {y}: r = {r:.2f}")
```

**Output**

```
A: distance_km and delivery_min: r = 0.74
B: items and bill_amount: r = 0.97
C: order_hour and temp_c: r = -0.11
D: temp_c and delivery_min: r = -0.03
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** `.corr()` gives the **correlation coefficient**, *r*: a number from −1 to 1 that says how closely two columns follow a **straight** line.

> <font color='green'>**Result**</font> B is almost a perfect line (0.97), and A is fairly strong (0.74). D is about zero, as expected. But C is only −0.11, although we saw a clear shape: *r* can't see curves.

### <font color='green'>Say it in two sentences</font>

| *r* | Sign and strength | How to say it |
|:-:|:--|:--|
| 0.97 | Positive, very strong | Bills grow almost exactly in line with the number of items |
| 0.74 | Positive, fairly strong | Farther deliveries tend to take longer |
| 0.26 | Positive, weak | Orders with a longer prep time tend to arrive slightly later |
| −0.03 | Practically zero | Temperature and delivery time show no straight-line link |

> <font color='green'>**The explanation learners should be able to give**</font> The sign tells me the direction: plus means both go up together, minus means one goes up while the other goes down. The distance from zero tells me the strength. I say it in words about the columns, and I say "tend to" unless *r* is very close to 1 or −1.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners to turn a number into one sentence. (1) Phone age and battery life, −0.9: older phones have clearly shorter battery life. (2) Rain and umbrella sales, 0.6: rainier days tend to sell more umbrellas. (3) Shoe size and exam marks, 0.02: no straight-line link. (4) Price and rating, 0.2: dearer items are rated only slightly higher. Stop anyone who says "0.2 means 20%" or "proves".

> <font color='#b45309'>**Common mistake**</font> Reading 0.26 as "prep time explains delivery time". It's a weak tendency. Also remember that −0.9 is **stronger** than 0.6: strength is the distance from zero, not the size of the number.

### <font color='purple'>Quiz 4 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Which correlation shows the strongest relationship?

**Options:**
- A) 0.55
- B) −0.82
- C) 0.10
- D) −0.30

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: 0.55 is closer to zero than −0.82.
- **B)** Correct: strength is the distance from zero, and 0.82 is the largest distance here.
- **C)** Wrong: this is close to no straight-line link.
- **D)** Wrong: this is weak.

---

## <font color='blue'>Topic 5: Which columns move with the target?</font> `16 min`

> **EDA-012 · Level 2.** Learners must be able to name three candidate drivers of the target and one pair of columns that repeat each other.

> <font color='purple'>**Eight features. Do we need to draw eight scatterplots, or can one picture tell us where to look?**</font>

> <font color="red">**🎯 Instructor Note**</font> Run this yourself; learners only watch, then make the shortlist.

**Predict before running: Which feature will have the strongest link with `delivery_min`?**

```python
numeric = orders[["distance_km", "prep_min", "items", "bill_amount", "temp_c", "order_hour", "delivery_min"]]
matrix = numeric.corr().round(2)
plt.figure(figsize=(8, 6))
sns.heatmap(matrix, annot=True, fmt=".2f", cmap="coolwarm", vmin=-1, vmax=1)
plt.title("Correlation matrix")
plt.tight_layout()
plt.show()
print(matrix["delivery_min"].drop("delivery_min").sort_values(key=abs, ascending=False))
```

<p align="center"><img src="images/03_correlation_heatmap.png" alt="Correlation heatmap of seven numeric columns, with distance and delivery time at 0.74 and items and bill amount at 0.97" width="700"></p>

**Output**

```
distance_km    0.74
prep_min       0.26
bill_amount    0.19
items          0.18
order_hour    -0.05
temp_c        -0.03
Name: delivery_min, dtype: float64
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** The **correlation matrix**: *r* for every pair of columns. The diagonal is always 1, a column with itself.
- **Line 4** Colours the matrix. Fixing `vmin=-1, vmax=1` keeps the palest colour at zero.
- **Line 8** Only the target's column, sorted by distance from zero (`key=abs`), so strong negative links aren't pushed to the bottom.

### <font color='green'>Say it in two sentences</font>

Read the matrix in two steps.

| Step | Where to look | What we find |
|:--|:--|:--|
| 1. Candidates | The target's row or column | `distance_km` (0.74) well ahead, then `prep_min` (0.26), then `bill_amount` or `items` (0.19 and 0.18) |
| 2. Repeats | Between the features | `items` and `bill_amount` (0.97) say almost the same thing |

> <font color='green'>**Result**</font> The shortlist: distance, prep time, and order size. For order size, keep only **one** of `items` and `bill_amount`.

> <font color='green'>**The explanation learners should be able to give**</font> First I read the target's column and pick the features farthest from zero: those are my candidates. Then I look at the features against each other. If two of them have a correlation near 1, they carry the same information, so I keep one.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners to name three candidates **and** the redundant pair. A shortlist with both `items` and `bill_amount` has missed the second step. Then ask, "Where's `rain`?" It isn't here, because it's a word and not a number. Rain needs a different tool, and that's Topic 6.

> <font color='#b45309'>**Common mistake**</font> Calling the shortlist "the causes". Correlation says where to look. Orders with more items may be slower because they take longer to prepare, or for another reason; this table can't tell.

### <font color='purple'>Quiz 5 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** For the target "monthly sales", a matrix shows: ad spend 0.7, website visits 0.68, office temperature 0.03. Ad spend and website visits have a correlation of 0.96 with each other. What is the best reading?

**Options:**
- A) Use all three; more columns are always better
- B) Ad spend and website visits are both candidates, but they carry almost the same information
- C) Ad spend causes 70% of sales
- D) Office temperature is the best candidate because it's independent

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: temperature shows almost no link, and the other two repeat each other.
- **B)** Correct: both move with sales, and 0.96 marks them as a redundant pair.
- **C)** Wrong: *r* is neither a percentage nor proof of a cause.
- **D)** Wrong: 0.03 with the target means almost no link.

---

## <font color='blue'>Topic 6: Two categories: compare shares, not counts</font> `18 min`

> **EDA-013 · Level 4.** Every learner compares **shares within rows** and uses them to decide whether two categories go together.

> <font color='purple'>**Back to Meera's count: 39 late in the rain, 37 when dry. Why does that look like "no difference"?**</font>

### <font color='green'>Example: the same table, two ways</font>

**Predict before running: Were there more rainy deliveries or more dry ones?**

```python
print(pd.crosstab(orders["rain"], orders["late"], margins=True))
print((pd.crosstab(orders["rain"], orders["late"], normalize="index") * 100).round(0))
```

**Output**

```
late  Late  On time  All
rain                    
Dry     37      116  153
Rain    39       48   87
All     76      164  240
late  Late  On time
rain               
Dry   24.0     76.0
Rain  45.0     55.0
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** A **cross-tabulation**: counts for every combination of two categories, with totals.
- **Line 2** `normalize="index"` divides each cell by its **row** total, so each row adds up to 100%.

> <font color='green'>**Result**</font> The counts are close (37 and 39), but there were 153 dry deliveries and only 87 rainy ones. Within the rows: 24% of dry deliveries were late, against 45% of rainy ones. Late deliveries are almost twice as common in the rain.

### <font color='green'>Extending it: which percentage answers the question?</font>

```python
print((pd.crosstab(orders["rain"], orders["late"], normalize="columns") * 100).round(0))
```

**Output**

```
late  Late  On time
rain               
Dry   49.0     71.0
Rain  51.0     29.0
```

| Question | Divide by | Answer |
|:--|:--|:--|
| "If it rains, how often are we late?" | Row totals (`index`) | 45% of rainy deliveries |
| "Of the late ones, how many were in the rain?" | Column totals (`columns`) | 51% of late deliveries |

> <font color="red">**🎯 Instructor Note**</font> To see whether rain and lateness **go together**, compare the rows of the first percentage table with each other: 24% against 45%. The second table is correct too, but it answers a different question.

> <font color='#b45309'>**Common mistake**</font> Comparing raw counts of groups with different sizes. The bigger group nearly always has the bigger count, whatever is going on.

### <font color='green'>Student try</font> `8 min`

Meera asks, "Which stall has a problem with late deliveries?" Build the crosstab of `stall` and `late` with counts, then with row percentages. Answer in two or three sentences: which stall, what is your evidence, and why do the raw counts mislead?

> <font color="red">**🎯 Instructor Note**</font> This checks EDA-013: marked on comparing within-row shares, not raw cell counts. Solution:

```python
print(pd.crosstab(orders["stall"], orders["late"], margins=True))
print((pd.crosstab(orders["stall"], orders["late"], normalize="index") * 100).round(0))
```

**Output**

```
late     Late  On time  All
stall                      
Aundh      24       32   56
Baner      26       62   88
Kothrud    26       70   96
All        76      164  240
late     Late  On time
stall                 
Aundh    43.0     57.0
Baner    30.0     70.0
Kothrud  27.0     73.0
```

> <font color="red">**🎯 Instructor Note**</font> A strong answer: "Aundh. 43% of its deliveries are late, against 30% at Baner and 27% at Kothrud. By raw counts Aundh looks **best**, with 24 late against 26 and 26, but it made only 56 deliveries." Reject "Baner and Kothrud, because they have the most late orders".

> <font color="red">**🎯 Instructor Note**</font> For fast learners: Aundh also had a larger share of rainy deliveries (26 of 56, or 46%, against 35% and 31%). So is it the stall or the weather? This table alone can't say. Splitting by both is the next step, and it's why "goes with" isn't "causes".

### <font color='purple'>Quiz 6 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** School A: 60 of 600 students failed. School B: 30 of 100 failed. Which statement is right?

**Options:**
- A) School A has the bigger problem: 60 is more than 30
- B) School B's failure rate is higher: 30% against 10%
- C) Both are the same
- D) They can't be compared, because the sizes differ

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: School A has six times as many students.
- **B)** Correct: compare the share within each school.
- **C)** Wrong: the shares are 10% and 30%.
- **D)** Wrong: shares are made for exactly this case.

---

## <font color='blue'>Topic 7: Rainy days and dry days: what exactly differs?</font> `12 min`

> **EDA-014 · Level 2.** Learners must be able to say whether two groups differ in centre, spread or tail, and not only that they differ.

> <font color='purple'>**Rain goes with more late deliveries. Is **every** rainy delivery a bit slower, or are a few of them terrible?**</font>

> <font color="red">**🎯 Instructor Note**</font> Run this yourself; learners only watch, then say what differs.

**Predict before running: Will the slowest deliveries of all be rainy ones?**

```python
plt.figure(figsize=(8, 4))
sns.histplot(data=orders, x="delivery_min", hue="rain", binwidth=4, stat="percent", common_norm=False, alpha=0.5)
plt.title("Delivery time: rainy and dry days")
plt.ylabel("% of that group's deliveries")
plt.show()
summary = orders.groupby("rain")["delivery_min"].describe()[["count", "25%", "50%", "75%", "max"]].round(1)
summary["middle half"] = (summary["75%"] - summary["25%"]).round(1)
print(summary)
print("above 45 minutes:", orders[orders["delivery_min"] > 45]["rain"].value_counts().to_dict())
```

<p align="center"><img src="images/04_rain_vs_dry.png" alt="Two overlaid histograms of delivery time as a percentage of each group, with the rainy group shifted to the right of the dry group and a few dry deliveries above 45 minutes" width="650"></p>

**Output**

```
      count   25%   50%   75%   max  middle half
rain                                            
Dry   153.0  20.1  24.5  29.7  56.9          9.6
Rain   87.0  25.4  28.6  35.9  51.2         10.5
above 45 minutes: {'Dry': 5, 'Rain': 1}
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** `hue="rain"` draws one histogram per group. `stat="percent"` with `common_norm=False` makes each group add up to 100%, so 87 and 153 deliveries can be compared fairly.
- **Line 6–7** The quartiles for each group; the "middle half" is the IQR, our measure of spread.
- **Line 9** Counts the very slow deliveries in each group.

### <font color='green'>Say it in two sentences</font>

| Compare | Dry | Rain | Do they differ? |
|:--|:-:|:-:|:--|
| **Centre** (median) | 24.5 min | 28.6 min | **Yes**: rain is about 4 minutes slower |
| **Spread** (middle half) | 9.6 min | 10.5 min | Hardly |
| **Tail** (above 45 min) | 5 | 1 | The extreme cases are mostly on **dry** days |

> <font color='green'>**The explanation learners should be able to give**</font> The whole rainy group is shifted to the right: the centre moves by about 4 minutes, while the spread stays about the same. The very long waits aren't a rain problem, since most of them were on dry days.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners, "Which differs: centre, spread or tail?" "Rain is slower" isn't enough; they must name the centre. Then ask what Meera should do with each: the shift suggests promising a longer time on rainy days, and the tail needs a phone call about four specific orders from Topic 2.

> <font color='#b45309'>**Common mistake**</font> Comparing only the averages. Two groups can have the same mean and very different spreads, or differ only in a few extreme values.

### <font color='purple'>Quiz 7 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Two buses both take 40 minutes on average. Bus A takes 38 to 42 minutes. Bus B takes 25 to 60. Where do they differ?

**Options:**
- A) Centre
- B) Spread
- C) They don't differ
- D) Only in the number of trips

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: both average 40 minutes.
- **B)** Correct: Bus B's times vary far more around the same centre.
- **C)** Wrong: you'd leave home much earlier for Bus B.
- **D)** Wrong: we weren't told anything about that.

---

## <font color='blue'>Closing: Outcome & Summary</font> `12 min`

Back to the problem: was Meera right to drop her theory, and what goes with a slow delivery? We answer it using each topic once.

> <font color='purple'>**1. What are we explaining, and which cases are extreme? (Topics 1 and 2)**</font>

`delivery_min` is the target. Four deliveries lie beyond the 48-minute limit; each needs a call, not a delete.

> <font color='purple'>**2. Which numbers move with delivery time? (Topics 3, 4 and 5)**</font>

Distance most of all (0.74), then prep time (0.26) and order size (about 0.19). Temperature and the hour show no straight-line link.

> <font color='purple'>**3. And the categories? (Topics 6 and 7)**</font>

Rain: 45% late against 24%, a shift of about 4 minutes in the centre. Aundh: 43% late.

```python
orders["far"] = (orders["distance_km"] > orders["distance_km"].median()).map({True: "Far", False: "Near"})
share = pd.crosstab([orders["far"], orders["rain"]], orders["late"], normalize="index")["Late"] * 100
print(share.round(0))
```

**Output**

```
far   rain
Far   Dry     45.0
      Rain    89.0
Near  Dry      1.0
      Rain    12.0
Name: Late, dtype: float64
```

### <font color='green'>Outcome</font>

| Question | Tool | Answer |
|:--|:--|:--|
| Unusual deliveries? | Boxplot | 4 above 48 minutes; ring the stalls |
| Strongest link? | Scatterplot, *r* | Distance, 0.74 |
| Shortlist? | Correlation matrix | Distance, prep time, one of items or bill amount |
| Does rain matter? | Crosstab, row shares | Yes: 45% late against 24% |
| How does rain matter? | Two distributions | The centre shifts by 4 minutes; the spread hardly changes |

> <font color='green'>**Therefore,**</font> Meera's theory was right, and her count was misleading. Rain goes with nearly twice the share of late deliveries. But distance is the bigger story: far deliveries are late much more often, in any weather, and far **and** rainy is the worst mix. She can promise 30 minutes nearby, and a longer time for far or rainy orders.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll next to the Outcome table: "We need one more number", the total for each group. Remind learners that everything today says "goes with", not "causes".

### <font color='green'>Summary</font>

| Learning objective | Level | Takeaway |
|:--|:-:|:--|
| Features and target (MLFOUND-004) | 1 | Target, feature or neither; IDs and copies of the target are neither |
| Boxplot (EDA-009) | 2 | Beyond 1.5 × IQR from the box is a dot; a dot is a question |
| Scatterplot (EDA-011) | 2 | Direction, form, strength; a curve isn't a weak line |
| Correlation (STAT-012) | 2 | Sign = direction, distance from zero = strength; say it in words |
| Correlation matrix (EDA-012) | 2 | Read the target's column, then look for pairs that repeat each other |
| Cross-tabulation (EDA-013) | 4 | Compare shares within rows, never raw counts |
| Compare two groups (EDA-014) | 2 | Name what differs: centre, spread or tail |
| **Practical value** | | A tested shortlist in place of a guess, and a delivery promise that can be kept |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
