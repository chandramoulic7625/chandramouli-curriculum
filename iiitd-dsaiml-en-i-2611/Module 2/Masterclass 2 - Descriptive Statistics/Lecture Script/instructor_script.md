# <font color='#1d4ed8'>Lecture Script: Descriptive Statistics</font>

---

## <font color='blue'>Topics and LO Levels</font>

> <font color="red">**🎯 Instructor Note**</font> The level of each LO comes from the LO bank. **Level 5 (Evaluate)**: learners make a choice and defend it with evidence. **Level 3 (Apply)**: learners calculate it themselves today. **Level 2 (Understand)**: learners interpret or describe in their own words; no coding task.

| Topic | LO_ID | Learning objective | Level | Type |
|:-:|:--|:--|:-:|:-:|
| 1 | STAT-002 | Compute the mean, median and mode of a numeric dataset | 3 | Apply |
| 2 | STAT-004 | Compute the range, variance and standard deviation of a dataset | 3 | Apply |
| 2 | STAT-005 | Interpret a standard deviation in the units and context of the variable | 2 | Understand |
| 3 | STAT-006 | Compute the quartiles and interquartile range of a dataset | 3 | Apply |
| 4 | STAT-008 | Compute a z-score expressing how far a value sits from the mean | 3 | Apply |
| 5 | STAT-009 | Describe the shape of a distribution as symmetric, right-skewed or left-skewed | 2 | Understand |
| 6 | STAT-003 | Select between the mean and the median as the centre measure, justifying by skew and outliers | 5 | Evaluate |

Not today's LOs, so mention only briefly: histograms (Session 7.2), boxplots (Session 8.1), and the formula for skewness.

---

## <font color='blue'>Agenda</font>

The lecture runs as six topics. Each topic ends with an **optional** quiz, which is not counted in the planned minutes; use it if time allows. The content below is planned for 104 minutes (about 87%). The remaining 16 minutes are buffer time, so planned content plus buffer makes the full 120 minutes.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Where is the middle? | Compute the mean, median and mode of a numeric dataset | 16 |
| 2 | How spread out is it? | Compute the range, variance and standard deviation of a dataset<br>Interpret a standard deviation in the units and context of the variable | 20 |
| 3 | The middle half: quartiles and IQR | Compute the quartiles and interquartile range of a dataset | 14 |
| 4 | How unusual is this value? | Compute a z-score expressing how far a value sits from the mean | 12 |
| 5 | Which way does it lean? | Describe the shape of a distribution as symmetric, right-skewed or left-skewed | 8 |
| 6 | Mean or median: make the call | Select between the mean and the median as the centre measure, justifying by skew and outliers | 22 |
| — | Closing: Outcome & Summary | | 12 |
| | **Planned content** | | **104** |
| — | Buffer: edge cases and doubts, picked by the IM | | 16 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: Topic 6 is the session's one level 5 LO and gets the most time, because it pulls together everything before it. Topic 5 is level 2 and short on purpose. Interpreting a standard deviation (STAT-005, level 2) is a room check inside Topic 2. Every calculation is shown by hand first, then in pandas. The 16-minute buffer has no set content. Use it for edge cases and doubts you choose, as they come up during the session. If it isn't needed, finish with open doubts.

---

## <font color='blue'>Scenario</font>

Meera's Chai Adda has three stalls in Pune and a delivery partner. She has three lists of numbers: daily cups sold at Kothrud for 8 days, delivery times for 9 orders, and the bill amounts of 9 orders, one of them a large office order.

| Today | Goal |
|:--|:--|
| "Average delivery time is 21 minutes" goes on the menu card, but most customers wait about 16 | For each list, the right centre, the right spread, and a one-line reason for each choice |

> <font color="red">**🎯 Instructor Note**</font> All numbers are invented. Outputs are from pandas 2.3. pandas' `.std()` and `.var()` use the **sample** formula (divide by n − 1) by default; NumPy's `np.std` divides by n. Topic 2 shows the difference.

---

## <font color='blue'>Problem Statement</font>

The delivery partner reports: "Average delivery time: 20.9 minutes." Meera wants to print "Delivered in about 21 minutes" on the menu. But 7 of the 9 orders arrived in 19 minutes or less.

> <font color='purple'>**Is the average always the best "typical" number, and how do we decide what to report?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "For delivery times of 12, 14, 15, 15, 16, 18, 19, 21 and 58 minutes, what should go on the menu card?" Options: about 21 minutes (the mean) / about 16 minutes (the median) / about 15 minutes (the mode) / 12 to 58 minutes (the range). Give learners 30 seconds. Reveal in the Closing.

---

## <font color='blue'>What We Will Use</font>

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | `.mean()`, `.median()`, `.mode()` | Three ways to say "typical" |
| 2 | `.max() - .min()`, `.var()`, `.std()` | How far values usually sit from the mean |
| 3 | `.quantile(0.25)`, `.quantile(0.75)`, `.describe()` | The middle half of the data, which ignores extreme values |
| 4 | `(x - mean) / std` | How many standard deviations a value is from the mean |
| 5 | Mean vs median, `.skew()` | Which way the data leans |
| 6 | All of the above | Choose and justify a centre measure |

> <font color='#b45309'>**Watch out for**</font>
> - With an even count, the median is the **average of the two middle values**.
> - A standard deviation is in the **same units** as the data (cups, minutes, rupees). Variance is in squared units.
> - pandas `.std()` divides by n − 1 (sample); `np.std()` divides by n. Say which one you used.
> - One extreme value moves the mean, the standard deviation and the range a lot, but barely moves the median or the IQR.

---

## <font color='blue'>How: From Raw Lists to a Justified Summary</font>

```mermaid
flowchart LR
    A["Topic 1<br>Mean, median, mode"] --> B["Topic 2<br>Range, variance, SD"]
    B --> C["Topic 3<br>Quartiles and IQR"]
    C --> D["Topic 4<br>Z-score"]
    D --> E["Topic 5<br>Shape and skew"]
    E --> G["Topic 6<br>Mean or median?"]
    G --> F["Closing<br>What goes on the menu"]
    style A fill:#dcfce7,stroke:#16a34a
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#dcfce7,stroke:#16a34a
    style D fill:#dcfce7,stroke:#16a34a
    style E fill:#fef3c7,stroke:#d97706
    style G fill:#ede9fe,stroke:#7c3aed
    style F fill:#fee2e2,stroke:#dc2626
```

> <font color="red">**🎯 Instructor Note**</font> Green boxes are level 3, where learners calculate it themselves. Topic 2 also has a level 2 interpretation check. Amber is level 2, where learners describe only. Purple is level 5, where learners make and defend a decision.

---

## <font color='blue'>Topic 1: Where Is the Middle?</font> `16 min`

> **STAT-002 · Level 3.** Every learner finds the mean, median and mode of a list, by hand and in Python, using the even-count median rule correctly.

> <font color='purple'>**Kothrud sold 230, 245, 238, 258, 245, 232, 252 and 250 cups over 8 days. What's a "typical" day?**</font>

### <font color='green'>Example: three centres for the Kothrud stall</font>

**Predict before running: Will the mean, median and mode all agree?**

```python
import pandas as pd

kothrud = pd.Series([230, 245, 238, 258, 245, 232, 252, 250])
print("mean:", kothrud.mean())
print("median:", kothrud.median())
print("mode:", list(kothrud.mode()))
```

**Output**

```
mean: 243.75
median: 245.0
mode: [245]
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** A `Series` is one labelled column of numbers, the building block of a DataFrame.
- **Line 4** The **mean** adds every value and divides by the count: 1,950 ÷ 8 = 243.75.
- **Line 5** The **median** is the middle value once the list is sorted.
- **Line 6** The **mode** is the most frequent value. `.mode()` returns a list, because there can be more than one.

### <font color='green'>Extending it: the even-count median, by hand</font>

```python
print(sorted(kothrud))
```

**Output**

```
[230, 232, 238, 245, 245, 250, 252, 258]
```

> <font color='green'>**Result**</font> With 8 values there is no single middle. The median is the average of the 4th and 5th values: (245 + 245) ÷ 2 = 245. Here the three centres are close (243.75, 245, 245), which is what a balanced list looks like.

> <font color='#b45309'>**Common mistake**</font> Taking the median of an unsorted list, or picking just the 4th value of an even-length list. Sort first; with an even count, average the two middle values.

### <font color='green'>Student try</font> `5 min`

Baner sold 180, 192, 175, 192, 205 and 186 cups over 6 days. By hand first, then in pandas: find the mean (to 2 decimals), median and mode.

> <font color="red">**🎯 Instructor Note**</font> This checks STAT-002: marked on the even-count median rule. Sorted: 175, 180, 186, 192, 192, 205, so the median is (186 + 192) ÷ 2 = 189. Solution:

```python
baner = pd.Series([180, 192, 175, 192, 205, 186])
print("mean:", round(baner.mean(), 2))
print("median:", baner.median())
print("mode:", list(baner.mode()))
```

**Output**

```
mean: 188.33
median: 189.0
mode: [192]
```

### <font color='purple'>Quiz 1 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** What is the median of 7, 3, 9, 4?

**Options:**
- A) 9
- B) 5.5
- C) 5.75
- D) 4

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: that's the 3rd value of the unsorted list.
- **B)** Correct: sorted it's 3, 4, 7, 9; the median is (4 + 7) ÷ 2 = 5.5.
- **C)** Wrong: that's the mean, 23 ÷ 4.
- **D)** Wrong: 4 is only one of the two middle values.

---

## <font color='blue'>Topic 2: How Spread Out Is It?</font> `20 min`

> **STAT-004 · Level 3 and STAT-005 · Level 2.** Every learner calculates the range, variance and standard deviation of a sample with the n − 1 denominator, and can say what the standard deviation means in the data's units.

> <font color='purple'>**Two stalls both average about 243 cups. Is that the whole story?**</font>

### <font color='green'>Example: same mean, different spread</font>

**Predict before running: Which stall is easier to plan milk for?**

```python
steady = pd.Series([240, 242, 243, 244, 245, 246])
swingy = pd.Series([200, 215, 240, 250, 270, 285])
for name, s in [("steady", steady), ("swingy", swingy)]:
    print(name, s.mean(), round(s.std(), 2))
```

**Output**

```
steady 243.33333333333334 2.16
swingy 243.33333333333334 32.2
```

> <font color='green'>**Result**</font> The same mean, but a very different spread. The centre alone can't tell them apart.

### <font color='green'>Extending it: range, variance and standard deviation for Kothrud</font>

```python
print("range:", kothrud.max() - kothrud.min())
print("variance:", round(kothrud.var(), 2))
print("std:", round(kothrud.std(), 2))
```

**Output**

```
range: 28
variance: 96.21
std: 9.81
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** **Range** = largest − smallest: 258 − 230 = 28 cups.
- **Line 2** **Variance**: subtract the mean from each value, square each gap, add them up, then divide by n − 1. Here that's 673.5 ÷ 7 = 96.21, in "cups squared".
- **Line 3** **Standard deviation** is the square root of the variance: √96.21 = 9.81 cups, back in the data's own units.

> <font color="red">**🎯 Instructor Note**</font> Work one row of the variance on the board: (230 − 243.75)² = 189.06. Learners don't need all 8 by hand; one row shows the pattern.

```python
print(round(kothrud.std(ddof=0), 2))
```

**Output**

```
9.18
```

> <font color='green'>**Result**</font> Dividing by n (8) instead of n − 1 (7) gives 9.18. For a **sample** (8 days out of the year), n − 1 is the standard choice, and it's what pandas does by default.

> <font color='#b45309'>**Common mistake**</font> Reporting the variance as if it were in cups. Variance is in squared units; report the standard deviation instead.

### <font color='green'>Student try</font> `6 min`

Aundh sold 150, 162, 141, 170, 155, 158 and 149 cups over 7 days. Calculate the range, the variance and the standard deviation, using the sample (n − 1) formula.

> <font color="red">**🎯 Instructor Note**</font> This checks STAT-004: marked on using the n − 1 denominator. The mean is 155; the squared gaps add to 540; 540 ÷ 6 = 90. Solution:

```python
aundh = pd.Series([150, 162, 141, 170, 155, 158, 149])
print("range:", aundh.max() - aundh.min())
print("variance:", round(aundh.var(), 2))
print("std:", round(aundh.std(), 2))
```

**Output**

```
range: 29
variance: 90.0
std: 9.49
```

### <font color='green'>Say it in two sentences</font>

> <font color='green'>**The explanation learners should be able to give**</font> Aundh sells about 155 cups a day, and on a typical day it's within about 9 or 10 cups of that. So Meera should expect most days between roughly 145 and 165 cups, and plan milk for that range, not for exactly 155.

> <font color="red">**🎯 Instructor Note**</font> Room check (STAT-005): ask 2 or 3 learners to say, in plain words and with units, what "Kothrud: mean 243.75 cups, standard deviation 9.81 cups" means for a day's stock. Mark on units (cups) and plain language, not on formulas.

### <font color='purple'>Quiz 2 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Delivery times have a standard deviation of 3 minutes. What does that tell Meera?

**Options:**
- A) Every order takes exactly 3 minutes longer than average
- B) Orders typically arrive within about 3 minutes of the average time
- C) 3 orders were late
- D) The fastest order took 3 minutes

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: the standard deviation is a typical distance from the mean, in either direction.
- **B)** Correct: it's in minutes, and describes how far orders usually sit from the average.
- **C)** Wrong: it isn't a count of orders.
- **D)** Wrong: that would be the minimum.

---

## <font color='blue'>Topic 3: The Middle Half: Quartiles and IQR</font> `14 min`

> **STAT-006 · Level 3.** Every learner finds Q1, Q3 and the IQR of an ordered list, getting the quartile positions right.

> <font color='purple'>**One delivery took 58 minutes. Can we describe the spread in a way that one slow order can't distort?**</font>

### <font color='green'>Example: quartiles of the delivery times</font>

**Predict before running: Will the 58-minute order change Q3?**

```python
delivery = pd.Series([12, 14, 15, 15, 16, 18, 19, 21, 58])
q1 = delivery.quantile(0.25)
q3 = delivery.quantile(0.75)
print("Q1:", q1, "median:", delivery.median(), "Q3:", q3, "IQR:", q3 - q1)
```

**Output**

```
Q1: 15.0 median: 16.0 Q3: 19.0 IQR: 4.0
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** **Q1**, the first quartile: a quarter of the values sit at or below it.
- **Line 3** **Q3**, the third quartile: three quarters sit at or below it.
- **Line 4** The **IQR** (interquartile range) = Q3 − Q1, the width of the middle half of the data.

> <font color='green'>**Result**</font> By hand, with 9 sorted values, the median is the 5th (16). The lower half including it is 12, 14, 15, 15, 16, whose middle is Q1 = 15. The upper half is 16, 18, 19, 21, 58, whose middle is Q3 = 19. The 58 sits at the very end, so Q3 doesn't care how large it is.

> <font color="red">**🎯 Instructor Note**</font> Textbooks use slightly different quartile rules. With 9 values (or any 4k + 1 values), the "include the median in each half" rule matches pandas exactly, which is why this list has 9 values. With other counts, pandas may give a value between two data points; that's expected.

```python
print(delivery.describe())
```

**Output**

```
count     9.000000
mean     20.888889
std      14.181365
min      12.000000
25%      15.000000
50%      16.000000
75%      19.000000
max      58.000000
dtype: float64
```

> <font color='green'>**Result**</font> `.describe()` gives the whole summary at once: 25%, 50% and 75% are Q1, the median and Q3. Compare the spreads: the standard deviation is 14.2 minutes, but the IQR is only 4.

> **Brief mention (1 min).** A common rule flags values above Q3 + 1.5 × IQR as unusual: 19 + 6 = 25 minutes, so the 58-minute order is flagged. Boxplots draw this; they come in Session 8.1.

> <font color='#b45309'>**Common mistake**</font> Finding quartiles on the unsorted list. Quartiles, like the median, are positions in **sorted** data.

### <font color='green'>Student try</font> `5 min`

Nine order bills, in rupees: 45, 60, 60, 75, 90, 105, 120, 150, 600. Find Q1, Q3 and the IQR, by hand first and then in pandas. Is the ₹600 order above Q3 + 1.5 × IQR?

> <font color="red">**🎯 Instructor Note**</font> This checks STAT-006: marked on the quartile positions. By hand: the median is the 5th value (90); the lower half is 45, 60, 60, 75, 90, so Q1 = 60; the upper half is 90, 105, 120, 150, 600, so Q3 = 120. Solution:

```python
bill = pd.Series([45, 60, 60, 75, 90, 105, 120, 150, 600])
b1 = bill.quantile(0.25)
b3 = bill.quantile(0.75)
print("Q1:", b1, "Q3:", b3, "IQR:", b3 - b1)
print("upper fence:", b3 + 1.5 * (b3 - b1))
```

**Output**

```
Q1: 60.0 Q3: 120.0 IQR: 60.0
upper fence: 210.0
```

> <font color="red">**🎯 Instructor Note**</font> Yes, ₹600 is far above ₹210. It's the Kalyani Tech Park office order: real, not an error. Being unusual doesn't make it wrong. Keep that for Topic 6.

### <font color='purple'>Quiz 3 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** If the 58-minute delivery had instead taken 90 minutes, what would happen to the IQR?

**Options:**
- A) It would grow by 32
- B) It would stay at 4
- C) It would double
- D) It would become 0

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: that's what would happen to the range.
- **B)** Correct: Q1 and Q3 sit inside the list, so changing the largest value doesn't move them.
- **C)** Wrong: neither quartile changes.
- **D)** Wrong: Q1 and Q3 are still 15 and 19.

---

## <font color='blue'>Topic 4: How Unusual Is This Value?</font> `12 min`

> **STAT-008 · Level 3.** Every learner standardises two values from differently scaled lists and says which is more unusual.

> <font color='purple'>**258 cups at Kothrud, or a 21-minute delivery: which is more out of the ordinary? They're in different units.**</font>

### <font color='green'>Example: a z-score</font>

**Predict before running: Is 258 cups more or less than 2 standard deviations above the mean?**

```python
z = (258 - kothrud.mean()) / kothrud.std()
print(round(z, 2))
```

**Output**

```
1.45
```

#### <font color='#c2410c'>Code Explanation</font>

- A **z-score** = (value − mean) ÷ standard deviation: (258 − 243.75) ÷ 9.81 = 1.45.
- It says the value is 1.45 standard deviations **above** the mean. A negative z-score means below.

```python
z_cups = (kothrud - kothrud.mean()) / kothrud.std()
print(z_cups.round(2).tolist())
z_delivery = (21 - delivery.mean()) / delivery.std()
print(round(z_delivery, 2))
```

**Output**

```
[-1.4, 0.13, -0.59, 1.45, 0.13, -1.2, 0.84, 0.64]
0.01
```

> <font color='green'>**Result**</font> Z-scores have no units, so cups and minutes become comparable. The 258-cup day (z = 1.45) is far more unusual than a 21-minute delivery (z = 0.01, right at the mean).

> <font color='#b45309'>**Common mistake**</font> Dividing by the wrong spread, for example the range or the variance. A z-score always divides by the standard deviation.

### <font color='green'>Student try</font> `5 min`

Baner sold 205 cups one day; Aundh sold 165. Using each stall's own mean and standard deviation (`baner` and `aundh` from earlier), which day was more unusual for its stall?

> <font color="red">**🎯 Instructor Note**</font> This checks STAT-008: marked on the comparison, not just the arithmetic. Solution:

```python
z_baner = (205 - baner.mean()) / baner.std()
z_aundh = (165 - aundh.mean()) / aundh.std()
print("Baner 205:", round(z_baner, 2))
print("Aundh 165:", round(z_aundh, 2))
```

**Output**

```
Baner 205: 1.58
Aundh 165: 1.05
```

> <font color="red">**🎯 Instructor Note**</font> Baner's day was more unusual (1.58 against 1.05), even though Aundh's 165 is 10 cups above its mean and Baner's 205 is about 17 above. The z-score accounts for each stall's own spread.

### <font color='purple'>Quiz 4 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** A value has a z-score of −2. What does that mean?

**Options:**
- A) It is 2 units below the mean
- B) It is 2 standard deviations below the mean
- C) It is an error
- D) It is 2% below the mean

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: a z-score counts standard deviations, not the original units.
- **B)** Correct: negative means below, and 2 means two standard deviations away.
- **C)** Wrong: negative z-scores are normal for values below the mean.
- **D)** Wrong: a z-score isn't a percentage.

---

## <font color='blue'>Topic 5: Which Way Does It Lean?</font> `8 min`

> **STAT-009 · Level 2.** Learners must be able to name a distribution's shape from its summary statistics, and predict whether the mean sits above or below the median.

> <font color='purple'>**For deliveries, the mean (20.9) is well above the median (16). For cups, they're almost equal. What does that tell us?**</font>

**Predict before running: For each list, will the skew be near 0, positive or negative?**

> <font color="red">**🎯 Instructor Note**</font> Run these yourself; learners only watch. `.skew()` is a brief mention: learners need to read its sign, not its formula.

```python
for name, s in [("kothrud cups", kothrud), ("delivery minutes", delivery), ("bill", bill)]:
    print(name, round(s.mean(), 2), s.median(), round(s.skew(), 2))
exam = pd.Series([35, 62, 70, 74, 78, 80, 82, 85, 88])
print(round(exam.mean(), 2), exam.median(), round(exam.skew(), 2))
```

**Output**

```
kothrud cups 243.75 245.0 -0.14
delivery minutes 20.89 16.0 2.79
bill 145.0 90.0 2.8
72.67 78.0 -1.81
```

### <font color='green'>Say it in two sentences</font>

| Shape | Tail | Mean vs median | Skew | Today's example |
|:--|:--|:--|:-:|:--|
| Symmetric | Both sides about equal | About equal | Near 0 | Kothrud cups (243.75 vs 245) |
| Right-skewed | Long tail of **high** values | Mean **above** median | Positive | Delivery times, bills |
| Left-skewed | Long tail of **low** values | Mean **below** median | Negative | Exam marks with one very low score (72.67 vs 78) |

> <font color='green'>**The explanation learners should be able to give**</font> A distribution is right-skewed when a few very high values stretch it out, which pulls the mean above the median, and left-skewed when a few very low values pull the mean below it. When the mean and median are about equal, the shape is roughly symmetric.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners, "Monthly salaries at a company: mean ₹30,125, median ₹21,500. Which shape, and where's the tail?" Expected: right-skewed, with a few high salaries.

### <font color='purple'>Quiz 5 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** House prices in a city: mean ₹95 lakh, median ₹60 lakh. What shape is the distribution?

**Options:**
- A) Symmetric
- B) Right-skewed
- C) Left-skewed
- D) Can't tell without the mode

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: the mean and median are far apart.
- **B)** Correct: a few very expensive houses pull the mean above the median.
- **C)** Wrong: left skew would put the mean below the median.
- **D)** Wrong: the mean and median together are enough to read the lean.

---

## <font color='blue'>Topic 6: Mean or Median: Make the Call</font> `22 min`

> **STAT-003 · Level 5.** Every learner picks the mean or the median for each of three lists and defends the pick with the computed skew or the extreme value.

> <font color='purple'>**Meera needs one "typical" number for each of her three lists. Which centre should each one use?**</font>

### <font color='green'>Example: put the evidence side by side</font>

**Predict before running: For which list will the mean and median disagree most?**

```python
datasets = {"kothrud cups": kothrud, "delivery minutes": delivery, "bill": bill}
for name, s in datasets.items():
    gap = s.mean() - s.median()
    print(name, "| mean", round(s.mean(), 1), "| median", s.median(), "| gap", round(gap, 1), "| skew", round(s.skew(), 2))
```

**Output**

```
kothrud cups | mean 243.8 | median 245.0 | gap -1.2 | skew -0.14
delivery minutes | mean 20.9 | median 16.0 | gap 4.9 | skew 2.79
bill | mean 145.0 | median 90.0 | gap 55.0 | skew 2.8
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** The gap is mean − median. A large gap, relative to the data, signals skew or an extreme value.
- **Line 4** Prints the mean, median, gap and skew for each list.

> <font color='green'>**Result**</font> Cups: the gap is tiny and the skew is near 0, so the mean is fine. Deliveries and bills: strong right skew from one extreme value each, so the mean is pulled up.

### <font color='green'>Extending it: the decision rule, and when the mean is still right</font>

| Evidence | Choose | Why |
|:--|:--|:--|
| Roughly symmetric, no extreme values (skew near 0) | **Mean** | Uses every value, and it's what totals are built from |
| Strong skew, or an extreme value beyond Q3 + 1.5 × IQR | **Median** | One value can't drag it |
| You need a **total** (stock to buy, revenue) | **Mean** × count, even if skewed | The median × count would leave out the big orders |

> <font color="red">**🎯 Instructor Note**</font> The last row is the part learners miss. For "typical bill" the median (₹90) is honest. For "expected revenue from 9 orders" Meera needs the mean (₹145 × 9 = ₹1,305), office order included. The question decides the measure.

> <font color='#b45309'>**Common mistake**</font> Deleting the extreme value so the mean "looks right". The ₹600 office order is real. Choose a measure that handles it; don't hide it.

### <font color='green'>Student try</font> `8 min`

Meera's staff monthly salaries, in rupees: 18,000, 19,000, 20,000, 21,000, 22,000, 22,000, 24,000 and 95,000 (her own manager). She wants to post "Our typical staff salary is ₹___" on a job ad.

1. Calculate the mean, median and skew.
2. Choose the mean or the median, and justify your choice with **two pieces of evidence** from your numbers.

> <font color="red">**🎯 Instructor Note**</font> This checks STAT-003: marked on the reason citing the computed skew or the extreme value, not on the pick alone. Solution:

```python
salary = pd.Series([18000, 19000, 20000, 21000, 22000, 22000, 24000, 95000])
print(round(salary.mean(), 2), salary.median(), round(salary.skew(), 2))
print(round(salary.drop(7).mean(), 2))
```

**Output**

```
30125.0 21500.0 2.8
20857.14
```

> <font color="red">**🎯 Instructor Note**</font> A strong answer: **median, ₹21,500**. Evidence 1: the skew is 2.8, strongly right-skewed. Evidence 2: one ₹95,000 salary pulls the mean to ₹30,125, higher than 7 of the 8 salaries; without it the mean would be ₹20,857, close to the median. Reject "mean, because it uses all the data" (it misleads job seekers), and reject "drop the manager" (it hides a real salary).

### <font color='purple'>Quiz 6 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Daily rainfall in Pune in June is right-skewed, with a few very heavy days. A farmer asks how much rain falls on a typical June day. What should you report?

**Options:**
- A) The mean, because it uses every day
- B) The median, because a few heavy days pull the mean up
- C) The mode, because it's always the most typical
- D) The range, because it shows everything

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: with strong right skew, the mean overstates a typical day.
- **B)** Correct: the median isn't moved by a few extreme days.
- **C)** Wrong: for continuous measurements like rainfall, the mode is often unhelpful, or not unique.
- **D)** Wrong: the range is a spread, not a typical value.

---

## <font color='blue'>Closing: Outcome & Summary</font> `12 min`

Back to the problem: is the average always the best "typical" number, and how do we decide what to report? We answer it using each topic once.

> <font color='purple'>**1. What are the centre and spread of the delivery times? (Topics 1, 2 and 3)**</font>

Mean 20.9, median 16; standard deviation 14.2, IQR 4. Two very different stories.

> <font color='purple'>**2. Is the 58-minute order unusual, and which way does the data lean? (Topics 3, 4 and 5)**</font>

Yes: it's beyond Q3 + 1.5 × IQR = 25 minutes, and the skew is 2.79, strongly right-skewed.

> <font color='purple'>**3. So what goes on the menu card? (Topic 6)**</font>

```python
report = pd.DataFrame({
    "measure": ["mean", "median", "std", "IQR"],
    "delivery minutes": [round(delivery.mean(), 1), delivery.median(), round(delivery.std(), 1), q3 - q1],
})
print(report.to_string(index=False))
```

**Output**

```
measure  delivery minutes
   mean              20.9
 median              16.0
    std              14.2
    IQR               4.0
```

### <font color='green'>Outcome</font>

| List | Shape | Centre to report | Spread to report | Reason |
|:--|:--|:--|:--|:--|
| Kothrud cups | Symmetric (skew −0.14) | Mean, 243.75 cups | SD, 9.81 cups | Mean ≈ median, no extreme values |
| Delivery minutes | Right-skewed (skew 2.79) | **Median, 16 min** | IQR, 4 min (Q1 15 to Q3 19) | One 58-minute order pulls the mean to 20.9 |
| Order bills | Right-skewed (skew 2.8) | Median, ₹90, for a typical bill | IQR, ₹60 | The ₹600 office order; use the mean only for revenue totals |

> <font color='green'>**Therefore,**</font> the menu card should say "Most orders arrive in 15 to 19 minutes (typically 16)". The mean of 20.9 minutes is longer than 7 of the 9 actual deliveries, because one slow order dragged it up. The average isn't always the typical number: check the shape first, then choose.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll next to the Outcome table: the answer was "about 16 minutes (the median)". Ask anyone who picked 21 minutes what changed their mind.

### <font color='green'>Summary</font>

| Learning objective | Level | Takeaway |
|:--|:-:|:--|
| Mean, median, mode (STAT-002) | 3 | Sort first; with an even count, the median averages the two middle values |
| Range, variance, SD (STAT-004) | 3 | Sample variance divides by n − 1 (the pandas default); SD = √variance |
| Interpret SD (STAT-005) | 2 | Say it in the data's units: "typically within about 10 cups of 155" |
| Quartiles and IQR (STAT-006) | 3 | Q1 and Q3 are positions in sorted data; IQR = Q3 − Q1 ignores extreme values |
| Z-score (STAT-008) | 3 | (value − mean) ÷ SD; compares values across different units |
| Shape (STAT-009) | 2 | Mean above median: right-skewed; mean below median: left-skewed; equal: symmetric |
| Mean or median (STAT-003) | 5 | Symmetric → mean; skewed or extreme values → median; totals → mean. Always cite the evidence |
| **Practical value** | | One honest "typical" number, backed by the shape of the data, instead of an average that misleads |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
