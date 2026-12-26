# <font color='#1d4ed8'>Lecture Script: First Look: Nulls, Duplicates, Histograms</font>

---

## <font color='blue'>Topics and LO Levels</font>

> <font color="red">**🎯 Instructor Note**</font> The level of each LO comes from the LO bank. **Level 3 (Apply)**: learners write and run the code themselves today. **Level 2 (Understand)**: learners describe or interpret in their own words; no coding task.

| Topic | LO_ID | Learning objective | Level | Type |
|:-:|:--|:--|:-:|:-:|
| 1 | EDA-001 | Describe the grain of a dataset, stating what a single row represents | 2 | Understand |
| 2 | ETL-017 | Remove exact duplicate rows from a dataset | 3 | Apply |
| 3 | EDA-005 | Compute the missingness rate for every column and rank columns by it | 3 | Apply |
| 4 | ETL-008 | Impute missing numeric values using the column mean or median | 3 | Apply |
| 5 | VIZ-004 | Build a histogram of a continuous variable, choosing a bin width | 3 | Apply |
| 6 | EDA-008 | Interpret a histogram to describe a variable's distribution shape and modality | 2 | Understand |

Not today's LOs, so mention only briefly: boxplots and outlier rules (Session 8.1), model-based ways of filling gaps, and near-duplicates such as two spellings of one name.

---

## <font color='blue'>Agenda</font>

The lecture runs as six topics. Each topic ends with an **optional** quiz, which is not counted in the planned minutes; use it if time allows. The content below is planned for 104 minutes (about 87%). The remaining 16 minutes are buffer time, so planned content plus buffer makes the full 120 minutes.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | What is one row? | Describe the grain of a dataset, stating what a single row represents | 12 |
| 2 | Remove exact duplicates, and count them | Remove exact duplicate rows from a dataset | 14 |
| 3 | How much is missing, and where? | Compute the missingness rate for every column and rank columns by it | 16 |
| 4 | Fill the gaps with the mean or the median | Impute missing numeric values using the column mean or median | 18 |
| 5 | See the shape with a histogram | Build a histogram of a continuous variable, choosing a bin width | 18 |
| 6 | Read the shape out loud | Interpret a histogram to describe a variable's distribution shape and modality | 14 |
| — | Closing: Outcome & Summary | | 12 |
| | **Planned content** | | **104** |
| — | Buffer: edge cases and doubts, picked by the IM | | 16 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: Topics 1 and 6 are level 2: learners talk, you run the code. Topics 2 to 5 are hands-on, each with a student try. Duplicates come before nulls and filling, because repeated rows distort every count and median that follows. Learners need `data/december_bills.csv` uploaded to Colab (in a `data` folder) before class. The 16-minute buffer has no set content. Use it for edge cases and doubts you choose, as they come up during the session. If it isn't needed, finish with open doubts.

---

## <font color='blue'>Scenario</font>

In Session 7.1, Meera's investor saw daily totals for 1 to 14 December. Now he wants to know about the **customers**: how much they spend and how long they wait. Meera's billing app exports every bill from 15 to 28 December (`data/december_bills.csv`), and nobody has checked the file.

| Today | Goal |
|:--|:--|
| 312 rows from the billing app, with gaps and repeated rows | A file we understand and trust, and a one-sentence description of how customers spend and wait |

> <font color="red">**🎯 Instructor Note**</font> All data is invented. `cup_temp_c` is the temperature of the first cup on the bill, from a sensor on the counter; `rating` is optional, on a 1 to 5 scale. Outputs are from pandas 2.3. In pandas 3, text columns show as `str` instead of `object`. Chart images were made from this exact code.

---

## <font color='blue'>Problem Statement</font>

Meera's cousin adds up the `bill_amount` column and announces the fortnight's sales. The number is ₹2,045 too high, and he also reports "a typical bill of ₹170", an amount that almost nobody paid.

> <font color='purple'>**Before we trust any number from a new file, what should we look at first?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "The average bill is ₹170. How many customers paid between ₹150 and ₹200?" Options: Most of them / About half / Very few / Can't be known. Give learners 30 seconds. Reveal in the Closing (very few; the histogram shows two separate groups).

---

## <font color='blue'>What We Will Use</font>

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | `head`, `nunique` | What does one row stand for, and which column proves it? |
| 2 | `duplicated`, `drop_duplicates` | Find exact repeats, remove them, report the count |
| 3 | `isna().mean()`, `sort_values` | Percentage missing per column, worst first |
| 4 | `median`, `mean`, `fillna` | Fill a number column from its own values |
| 5 | `plt.hist`, `bins=range(...)` | Count how many values fall in each range |
| 6 | Skew, peaks | One sentence that describes the shape |

> <font color='#b45309'>**Watch out for**</font>
> - Work on a **copy**. Keep the original file and table as they arrived.
> - A repeated bill ID is a warning; a repeated **amount** is normal.
> - A blank isn't zero. "No rating" doesn't mean a rating of 0.
> - Filling gaps invents values. Say how many you filled, and with what.

---

## <font color='blue'>How: From an Unknown File to a Trusted One</font>

```mermaid
flowchart LR
    A["Topic 1<br>One row = ?"] --> B["Topic 2<br>Remove duplicates"]
    B --> C["Topic 3<br>Rank the gaps"]
    C --> D["Topic 4<br>Fill the gaps"]
    D --> E["Topic 5<br>Histogram, bin width"]
    E --> G["Topic 6<br>Read the shape"]
    G --> F["Closing<br>Is the data ready?"]
    style A fill:#fef3c7,stroke:#d97706
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#dcfce7,stroke:#16a34a
    style D fill:#dcfce7,stroke:#16a34a
    style E fill:#dcfce7,stroke:#16a34a
    style G fill:#fef3c7,stroke:#d97706
    style F fill:#fee2e2,stroke:#dc2626
```

> <font color="red">**🎯 Instructor Note**</font> Amber is level 2 (describe or interpret), and green is level 3 (learners code it).

---

## <font color='blue'>Topic 1: What is one row?</font> `12 min`

> **EDA-001 · Level 2.** Learners must be able to say in one line what a single row represents and name the column that should be unique.

> <font color='purple'>**312 rows. 312 of **what**?**</font>

> <font color="red">**🎯 Instructor Note**</font> Run this yourself; learners only watch and answer the question.

**Predict before running: Is one row a customer, a bill, a day or a stall?**

```python
import pandas as pd
import matplotlib.pyplot as plt

pd.set_option("display.width", 120)
pd.set_option("display.max_columns", None)
raw = pd.read_csv("data/december_bills.csv")
print(raw.head(3))
print("rows:", len(raw))
print(raw.nunique())
```

**Output**

```
  bill_id        date    stall  bill_amount  wait_min  cup_temp_c  rating payment
0   B1057  2026-12-15    Baner        315.0       6.2        67.8     3.0     UPI
1   B1216  2026-12-15  Kothrud         45.0       6.0        68.1     NaN    Cash
2   B1256  2026-12-15    Baner        325.0       3.2        65.2     5.0    Card
rows: 312
bill_id        300
date            14
stall            3
bill_amount     69
wait_min       113
cup_temp_c     109
rating           5
payment          3
dtype: int64
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 4–5** Display options so every column prints.
- **Line 9** `nunique` counts the different values in each column. We're looking for a column with a different value in **every** row.

> <font color='green'>**Result**</font> There are 14 dates and 3 stalls, so a row isn't a day or a stall. `bill_id` is the only column that looks like a label for each row: a row is **one bill**. But there are 312 rows and only 300 different bill IDs. Something is wrong, and Topic 2 finds out what.

### <font color='green'>Say it in two sentences</font>

| Table | One row is… | Column that should be unique |
|:--|:--|:--|
| `stall_daily.csv` (Session 7.1) | One stall on one day | `date` and `stall` together |
| `december_bills.csv` | One bill | `bill_id` |
| A class attendance sheet | One student on one day | Student and date together |

> <font color='green'>**The explanation learners should be able to give**</font> The **grain** of a table is what one row stands for. Here, one row is one bill, so `bill_id` should never repeat. I check by comparing the number of rows with the number of different IDs; if they differ, some rows are repeated or my idea of the grain is wrong.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners, "Can we say how many **customers** came?" (No. The file has bills, not customers. One person may have several bills, and a family may share one.) That's why the grain comes first: it decides which questions the file can answer.

> <font color='#b45309'>**Common mistake**</font> Assuming that rows are customers. "312 rows, so 312 customers" would be wrong twice here: rows are bills, and some bills appear twice.

### <font color='purple'>Quiz 1 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** A file has one row for each product on each order. Order 501 has 3 products. How many rows does order 501 have, and what is unique?

**Options:**
- A) 1 row; the order ID is unique
- B) 3 rows; the order ID and product together are unique
- C) 3 rows; the order ID is unique
- D) 3 rows; nothing can be unique

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: that would be a file with one row per order.
- **B)** Correct: one row is one product on one order.
- **C)** Wrong: the order ID appears 3 times.
- **D)** Wrong: the pair of order and product is unique.

---

## <font color='blue'>Topic 2: Remove exact duplicates, and count them</font> `14 min`

> **ETL-017 · Level 3.** Every learner removes exact duplicate rows, reports how many were removed, and keeps the original table untouched.

> <font color='purple'>**312 rows but only 300 bill IDs. Were 12 bills entered twice?**</font>

### <font color='green'>Example: look before deleting</font>

**Predict before running: If a bill was exported twice, will the two rows be exactly the same in every column?**

```python
print("repeated rows:", raw.duplicated().sum())
repeated = raw[raw.duplicated(keep=False)].sort_values("bill_id")
print(repeated.head(4))
```

**Output**

```
repeated rows: 12
    bill_id        date    stall  bill_amount  wait_min  cup_temp_c  rating payment
145   B1017  2026-12-21  Kothrud         85.0       NaN        64.0     5.0    Cash
155   B1017  2026-12-21  Kothrud         85.0       NaN        64.0     5.0    Cash
122   B1026  2026-12-20  Kothrud         70.0      10.5        67.4     2.0     UPI
117   B1026  2026-12-20  Kothrud         70.0      10.5        67.4     2.0     UPI
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `duplicated()` marks a row `True` when an **identical** row appeared earlier. `sum()` counts them.
- **Line 2** `keep=False` marks both copies, so we can see the pairs side by side.

> <font color='green'>**Result**</font> 12 rows are exact copies: same bill, same amount, same wait. They're export errors, not extra sales.

### <font color='green'>Extending it: remove, count and keep the original</font>

```python
bills = raw.drop_duplicates()
print("before:", len(raw), " after:", len(bills), " removed:", len(raw) - len(bills))
print("bill_id is unique now:", bills["bill_id"].is_unique)
print("sales before:", raw["bill_amount"].sum(), " after:", bills["bill_amount"].sum())
```

**Output**

```
before: 312  after: 300  removed: 12
bill_id is unique now: True
sales before: 51405.0  after: 49360.0
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `drop_duplicates()` returns a **new** table that keeps the first copy of each row. `raw` doesn't change.
- **Line 2** The report every cleaning step needs: how many rows went.
- **Line 3** The grain check from Topic 1 now passes.

> <font color='green'>**Result**</font> The 12 repeats had added ₹2,045 of sales that never happened.

> <font color='#b45309'>**Common mistake**</font> Removing rows that only **look** alike, for example with `drop_duplicates(subset=["date", "stall", "bill_amount"])`. Two people can buy the same thing at the same stall on the same day. Those are real sales.

### <font color='green'>Student try</font> `5 min`

Show that the mistake above would be costly. From `raw`, create `too_strict` with `drop_duplicates(subset=["date", "stall", "bill_amount"])`. Print how many rows it removes, compare that with the correct 12, and check that `raw` still has 312 rows.

> <font color="red">**🎯 Instructor Note**</font> This checks ETL-017: marked on the removed count being reported and on the original being kept separately. Solution:

```python
too_strict = raw.drop_duplicates(subset=["date", "stall", "bill_amount"])
print("too strict removes:", len(raw) - len(too_strict), " exact copies:", len(raw) - len(raw.drop_duplicates()))
print("real bills lost:", len(bills) - len(too_strict))
print("raw still has", len(raw), "rows")
```

**Output**

```
too strict removes: 43  exact copies: 12
real bills lost: 31
raw still has 312 rows
```

### <font color='purple'>Quiz 2 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** `df` has 500 rows and `df.duplicated().sum()` prints 20. You run `df.drop_duplicates()` without saving the result. How many rows does `df` have now?

**Options:**
- A) 480
- B) 500
- C) 460
- D) 20

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: that would be the new table, which wasn't saved.
- **B)** Correct: `drop_duplicates` returns a new table, and `df` is unchanged.
- **C)** Wrong: `duplicated` counts only the extra copies, and nothing was saved anyway.
- **D)** Wrong: that's the number of repeated rows.

---

## <font color='blue'>Topic 3: How much is missing, and where?</font> `16 min`

> **EDA-005 · Level 3.** Every learner builds a table of missing percentages for all columns, sorted, using the number of rows as the denominator.

> <font color='purple'>**Which column has the most gaps, and is it a small problem or a big one?**</font>

### <font color='green'>Example: a ranked table of gaps</font>

**Predict before running: Which column will be missing most often: the amount, the wait or the rating?**

```python
missing = pd.DataFrame({
    "missing": bills.isna().sum(),
    "percent": (bills.isna().mean() * 100).round(1),
}).sort_values("percent", ascending=False)
print(missing)
```

**Output**

```
             missing  percent
rating            96     32.0
wait_min          24      8.0
bill_amount        9      3.0
bill_id            0      0.0
date               0      0.0
stall              0      0.0
cup_temp_c         0      0.0
payment            0      0.0
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** `isna()` gives True for each empty cell; `sum()` counts them per column.
- **Line 3** `mean()` of True/False is the share that is True. The denominator is **all** rows (300), so 96 ÷ 300 = 32%.
- **Line 4** The worst column comes first, so nobody has to search.

> <font color='green'>**Result**</font> Almost a third of the ratings are missing, 8% of the waits and 3% of the amounts. Five columns are complete.

### <font color='green'>Extending it: ask why</font>

| Column | Missing | A likely reason | What it means for us |
|:--|:-:|:--|:--|
| `rating` | 32% | Rating is optional, and most people walk away | Don't fill it. Report "204 of the 300 bills have a rating" |
| `wait_min` | 8% | The timer wasn't started | Few gaps; filling is reasonable |
| `bill_amount` | 3% | The app lost connection? | It's money: ask Meera before filling |

> <font color='#b45309'>**Common mistake**</font> Dividing by the number of **filled** cells: 96 ÷ 204 = 47%. The question is "what share of all rows has a gap?", so the denominator is the row count.

### <font color='green'>Student try</font> `5 min`

Do the gaps come from one stall? For the `Kothrud` bills only, build the same ranked table with the count and the percentage. Is Kothrud better or worse than the file as a whole for `wait_min`?

> <font color="red">**🎯 Instructor Note**</font> This checks EDA-005: marked on the table being sorted and on the denominator being the row count (Kothrud's rows, not 300, and not the filled cells). Solution:

```python
kothrud = bills[bills["stall"] == "Kothrud"]
k_missing = pd.DataFrame({
    "missing": kothrud.isna().sum(),
    "percent": (kothrud.isna().mean() * 100).round(1),
}).sort_values("percent", ascending=False)
print("Kothrud rows:", len(kothrud))
print(k_missing.head(3))
```

**Output**

```
Kothrud rows: 122
             missing  percent
rating            33     27.0
wait_min          12      9.8
bill_amount        5      4.1
```

> <font color="red">**🎯 Instructor Note**</font> Kothrud is slightly worse on waits (9.8% against 8.0%) and better on ratings (27% against 32%). The gaps are spread over all stalls, so this isn't one broken machine.

### <font color='purple'>Quiz 3 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** A table has 200 rows. The `phone` column has 150 filled cells. What is its missing percentage?

**Options:**
- A) 25%
- B) 33%
- C) 50%
- D) 75%

**Correct Answer:** A

**Explanation:**
- **A)** Correct: 50 missing ÷ 200 rows.
- **B)** Wrong: 50 ÷ 150 uses the filled cells as the denominator.
- **C)** Wrong: 50 is the count of missing cells, not a percentage.
- **D)** Wrong: that's the share that is filled.

---

## <font color='blue'>Topic 4: Fill the gaps with the mean or the median</font> `18 min`

> **ETL-008 · Level 3.** Every learner fills a numeric column with a value calculated from the column itself, states that value, and shows that no gaps remain.

> <font color='purple'>**24 waits are blank. If we have to put a number there, which number is the least wrong?**</font>

### <font color='green'>Example: mean or median?</font>

**Predict before running: A few customers waited a very long time. Will that pull the mean up or down?**

```python
wait_mean = bills["wait_min"].mean()
wait_median = bills["wait_min"].median()
print("mean:", round(wait_mean, 1), " median:", round(wait_median, 1), " longest:", bills["wait_min"].max())
print("customers who waited less than the mean:", f"{(bills['wait_min'].dropna() < wait_mean).mean():.0%}")
```

**Output**

```
mean: 5.8  median: 4.7  longest: 33.2
customers who waited less than the mean: 60%
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1–2** Both ignore the empty cells.
- **Line 4** Most customers waited less than the mean, because a few long waits pull it up.

> <font color='green'>**Result**</font> The mean is above the median, so the waits are skewed by a few long ones. The **median** is the better stand-in for a typical wait. This is the choice you learned in Masterclass 2.

### <font color='green'>Extending it: fill, and say what you did</font>

```python
clean = bills.copy()
clean["wait_was_missing"] = clean["wait_min"].isna()
clean["wait_min"] = clean["wait_min"].fillna(wait_median)
print("filled:", clean["wait_was_missing"].sum(), "cells with", wait_median)
print("still missing:", clean["wait_min"].isna().sum())
```

**Output**

```
filled: 24 cells with 4.7
still missing: 0
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** A copy, so `bills` keeps its real gaps.
- **Line 2** Remember **which** rows were filled, before filling them. Later, anyone can leave them out.
- **Line 3** `fillna` puts the median in every empty cell. The value comes from the column (`wait_median`), so it stays right when the file changes.

> <font color='green'>**Result**</font> 24 cells filled with the median, none left empty, and the filled rows are marked.

> <font color='#b45309'>**Common mistake**</font> Typing the number yourself: `fillna(4.7)`. Next month's median will be different, and the old number will stay in the code. Another one is `fillna(0)`: it says 24 people were served instantly, and pulls the average down.

### <font color='green'>Student try</font> `6 min`

Meera checked: the 9 blank bill amounts can't be recovered, and she's happy with an estimate. In `clean`, fill `bill_amount`. Compare the mean and the median first, choose one, mark the filled rows in `amount_was_missing`, and print the fill value and the gaps left.

> <font color="red">**🎯 Instructor Note**</font> This checks ETL-008: marked on the value being calculated from the column, not typed as a constant. Solution:

```python
print("mean:", round(bills["bill_amount"].mean(), 1), " median:", bills["bill_amount"].median())
amount_median = bills["bill_amount"].median()
clean["amount_was_missing"] = clean["bill_amount"].isna()
clean["bill_amount"] = clean["bill_amount"].fillna(amount_median)
print("filled:", clean["amount_was_missing"].sum(), "cells with", amount_median, " still missing:", clean["bill_amount"].isna().sum())
```

**Output**

```
mean: 169.6  median: 110.0
filled: 9 cells with 110.0  still missing: 0
```

> <font color="red">**🎯 Instructor Note**</font> The median (₹110) is the safer choice here, because the mean (₹170) is an amount hardly anyone pays. Don't explain why yet; Topic 5 shows it. If a learner asks about `rating`, repeat Topic 3: with 32% missing, filling would invent about a third of the column.

### <font color='purple'>Quiz 4 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** House prices in a town are mostly ₹40–60 lakh, with two at ₹9 crore. 5 prices are missing. Which fill value is more sensible?

**Options:**
- A) 0
- B) The mean
- C) The median
- D) The highest price

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: no house costs nothing.
- **B)** Wrong: the two very expensive houses pull it far above a typical price.
- **C)** Correct: it stays near the middle house and isn't moved by two extremes.
- **D)** Wrong: that makes five ordinary houses look like mansions.

---

## <font color='blue'>Topic 5: See the shape with a histogram</font> `18 min`

> **VIZ-004 · Level 3.** Every learner draws the same column at two bin widths and picks one, justified by what the shape shows.

> <font color='purple'>**The mean bill is ₹170 and the median is ₹110. Why are they so far apart?**</font>

### <font color='green'>Example: count the bills in each price range</font>

> <font color="red">**🎯 Instructor Note**</font> We plot `bills`, not `clean`. Filled values would add a false pile at ₹110.

**Predict before running: Will most bills sit in the middle, around ₹170?**

```python
amounts = bills["bill_amount"].dropna()
plt.figure(figsize=(8, 4))
plt.hist(amounts, bins=range(0, 501, 50), edgecolor="white", color="#2563eb")
plt.title("Bills by amount (₹50 bins)")
plt.xlabel("Bill amount (₹)")
plt.ylabel("Number of bills")
plt.show()
print("bills between 150 and 199:", ((amounts >= 150) & (amounts < 200)).sum(), "of", len(amounts))
```

<p align="center"><img src="images/01_bill_hist_50.png" alt="Histogram of bill amounts with 50-rupee bins showing two separate peaks, a tall one between 50 and 150 rupees and a lower one between 300 and 400 rupees" width="650"></p>

**Output**

```
bills between 150 and 199: 9 of 291
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** A histogram can't count empty cells, so drop them.
- **Line 3** `bins=range(0, 501, 50)` cuts the amounts into ranges ("bins") that are ₹50 wide: 0 to 50, 50 to 100, and so on. The height of a bar is how many bills fall in that range.
- **Line 4–6** The title states the bin width, so readers know what each bar covers.

> <font color='green'>**Result**</font> Two groups: small bills around ₹50 to ₹150, and big ones around ₹300 to ₹400. Almost nobody is in between, exactly where the mean sits.

### <font color='green'>Extending it: the wrong bin width hides the story</font>

```python
plt.figure(figsize=(8, 4))
plt.hist(amounts, bins=range(0, 601, 200), edgecolor="white", color="#94a3b8")
plt.title("The same bills (₹200 bins)")
plt.xlabel("Bill amount (₹)")
plt.ylabel("Number of bills")
plt.show()
```

<p align="center"><img src="images/02_bill_hist_200.png" alt="Histogram of the same bill amounts with 200-rupee bins, showing only three falling bars and no sign of two groups" width="650"></p>

> <font color='green'>**Result**</font> With ₹200 bins, the two groups vanish and the chart says "bills just get rarer". The data didn't change; only the bin width did. Too **narrow** also fails: with ₹5 bins you'd see dozens of spikes and no shape.

> <font color='#b45309'>**Common mistake**</font> Accepting the default (10 bins) without a thought. Try at least two widths, and keep the one that shows the real shape without random spikes.

> <font color="red">**🎯 Instructor Note**</font> Bar chart or histogram? In Session 7.1's bar chart, each bar was a **category**, and we sorted the bars. In a histogram, each bar is a **range of numbers**, so the order is fixed and the bars touch.

### <font color='green'>Student try</font> `7 min`

Draw two histograms of `bills["wait_min"]`: one with 2-minute bins and one with 10-minute bins (0 to 40). Label them. Then write one line: which width do you choose, and what does it show that the other hides?

> <font color="red">**🎯 Instructor Note**</font> This checks VIZ-004: marked on the choice being justified by what the shape reveals. Solution:

```python
waits = bills["wait_min"].dropna()
fig, axes = plt.subplots(1, 2, figsize=(11, 4))
axes[0].hist(waits, bins=range(0, 41, 2), edgecolor="white", color="#16a34a")
axes[0].set_title("Wait (2-minute bins)")
axes[1].hist(waits, bins=range(0, 41, 10), edgecolor="white", color="#94a3b8")
axes[1].set_title("Wait (10-minute bins)")
for ax in axes:
    ax.set_xlabel("Minutes")
    ax.set_ylabel("Number of bills")
plt.show()
print("10 minutes or less:", (waits <= 10).sum(), "of", len(waits))
```

<p align="center"><img src="images/03_wait_hist_two_widths.png" alt="Two histograms of waiting time: with 2-minute bins the peak at 2 to 4 minutes and the long right tail are visible, with 10-minute bins almost everything falls in one bar" width="900"></p>

**Output**

```
10 minutes or less: 240 of 276
```

> <font color="red">**🎯 Instructor Note**</font> A strong line: "2-minute bins, because they show that most people wait under 8 minutes and a few wait very long; with 10-minute bins, nearly everyone falls into one bar." Reject "2 minutes, because it looks nicer".

### <font color='purple'>Quiz 5 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** You plot the ages of 1,000 people using bins 50 years wide. What is the problem?

**Options:**
- A) The bins are too wide, so different shapes would look the same
- B) The bins are too narrow, so the chart is spiky
- C) Histograms can't be used for ages
- D) The bars should be sorted by height

**Correct Answer:** A

**Explanation:**
- **A)** Correct: two or three bars can't show where people cluster.
- **B)** Wrong: 50 years is very wide for ages.
- **C)** Wrong: age is a number, so a histogram suits it.
- **D)** Wrong: histogram bars stay in number order.

---

## <font color='blue'>Topic 6: Read the shape out loud</font> `14 min`

> **EDA-008 · Level 2.** Learners must be able to describe a histogram in one sentence, naming the direction of any skew and any second peak.

> <font color='purple'>**You have the picture. Can you describe it to Meera on the phone, in one sentence?**</font>

> <font color="red">**🎯 Instructor Note**</font> Run this yourself; learners only watch, then describe each chart.

**Predict before running: Three columns, three shapes. Which one will look even on both sides?**

```python
fig, axes = plt.subplots(1, 3, figsize=(14, 4))
axes[0].hist(bills["cup_temp_c"], bins=range(56, 81, 2), edgecolor="white", color="#c2410c")
axes[0].set_title("Cup temperature (°C)")
axes[1].hist(waits, bins=range(0, 41, 2), edgecolor="white", color="#16a34a")
axes[1].set_title("Wait (minutes)")
axes[2].hist(amounts, bins=range(0, 501, 50), edgecolor="white", color="#2563eb")
axes[2].set_title("Bill amount (₹)")
plt.show()
for name in ["cup_temp_c", "wait_min", "bill_amount"]:
    print(f"{name:<12} mean {bills[name].mean():.1f}  median {bills[name].median():.1f}")
```

<p align="center"><img src="images/04_three_shapes.png" alt="Three histograms side by side: cup temperature symmetric around 68, waiting time skewed to the right, bill amount with two peaks" width="950"></p>

**Output**

```
cup_temp_c   mean 67.6  median 67.8
wait_min     mean 5.8  median 4.7
bill_amount  mean 169.6  median 110.0
```

### <font color='green'>Say it in two sentences</font>

| Column | Peaks | Shape | Mean and median | In one sentence |
|:--|:-:|:--|:--|:--|
| `cup_temp_c` | One | Symmetric | Almost equal | Most cups are close to 68°C, about as many above as below |
| `wait_min` | One | **Right-skewed**: a long tail to the right | Mean above median | Most people wait under 8 minutes; a few wait far longer |
| `bill_amount` | **Two** | Bimodal: two separate groups | Mean falls in the gap | Small bills around ₹100 and big ones around ₹340, with almost nothing between |

> <font color='green'>**The explanation learners should be able to give**</font> I read a histogram in two steps. First I count the peaks: one group or two? Then I look for a tail: the skew is named after the side with the **long tail**, not the side with the tall bars. If there are two peaks, one average can't describe everyone.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners to describe one chart each, in one sentence, without saying "it goes up and down". They must name the skew direction, or say there's none, and mention the second peak in the bill chart. Follow up with "What might the two groups of bills be?" (Single customers and office or family orders, perhaps. The chart shows that two groups exist, not who they are.)

> <font color='#b45309'>**Common mistake**</font> Calling the wait chart "left-skewed" because the tall bars are on the left. Look at the tail: it stretches to the right, so it's right-skewed.

### <font color='purple'>Quiz 6 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Marks in an easy test: most students score 80 to 100, and a few score as low as 20. How would you describe the histogram?

**Options:**
- A) Right-skewed, because the tall bars are on the right
- B) Left-skewed, with one peak
- C) Symmetric
- D) Bimodal

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: skew is named after the long tail, not the tall bars.
- **B)** Correct: the long tail stretches to the low marks on the left.
- **C)** Wrong: the few low marks stretch one side only.
- **D)** Wrong: there's only one group of tall bars.

---

## <font color='blue'>Closing: Outcome & Summary</font> `12 min`

Back to the problem: before we trust any number from a new file, what should we look at first? We answer it using each topic once.

> <font color='purple'>**1. What is one row, and is any row repeated? (Topics 1 and 2)**</font>

One row is one bill. 12 exact copies were removed, and with them ₹2,045 of sales that never happened.

> <font color='purple'>**2. What's missing, and what did we do about it? (Topics 3 and 4)**</font>

32% of ratings, 8% of waits and 3% of amounts. Waits and amounts were filled with the median and marked; ratings were left alone.

> <font color='purple'>**3. What do typical customers look like? (Topics 5 and 6)**</font>

Two groups of spenders, and a wait that's short for most and very long for a few.

```python
small, big = amounts[amounts < 225], amounts[amounts >= 225]
print("small bills:", len(small), " typical:", small.median())
print("big bills:  ", len(big), " typical:", big.median(), f" share of sales: {big.sum() / amounts.sum():.0%}")
```

**Output**

```
small bills: 201  typical: 85.0
big bills:   90  typical: 342.5  share of sales: 62%
```

### <font color='green'>Outcome</font>

| Check | What we found | What we did |
|:--|:--|:--|
| Grain | One row = one bill | Compared 312 rows with 300 bill IDs |
| Duplicates | 12 exact copies | Removed and reported; original kept |
| Missing | Rating 32%, wait 8%, amount 3% | Ranked by percentage of all rows |
| Filling | 24 waits and 9 amounts | Median, with the filled rows marked |
| Shape | Bills: two peaks. Waits: right-skewed | One sentence each for the investor |

> <font color='green'>**Therefore,**</font> Meera's cousin was wrong for two reasons a first look would have caught. Copies inflated the total, and the "typical bill of ₹170" falls in the gap between two groups. The honest answer is that about two in three bills are small, around ₹85, while the big ones, around ₹340, bring in most of the money.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll next to the Outcome table: very few. Only 9 of 291 bills were between ₹150 and ₹199.

### <font color='green'>Summary</font>

| Learning objective | Level | Takeaway |
|:--|:-:|:--|
| Grain (EDA-001) | 2 | Say what one row is, and check that its ID is unique |
| Duplicates (ETL-017) | 3 | `duplicated().sum()`, look, `drop_duplicates()` into a new table, report the count |
| Missing rates (EDA-005) | 3 | `isna().mean()`, sorted; the denominator is all rows |
| Fill gaps (ETL-008) | 3 | Median when skewed; calculate it, state it, mark the filled rows |
| Histogram (VIZ-004) | 3 | Try two bin widths; keep the one that shows the real shape |
| Read the shape (EDA-008) | 2 | Count the peaks, then name the skew after the long tail |
| **Practical value** | | A five-minute first look that stops a wrong number from reaching an investor |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
