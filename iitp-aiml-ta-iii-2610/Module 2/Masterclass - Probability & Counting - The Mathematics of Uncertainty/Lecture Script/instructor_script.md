# <font color='#1d4ed8'>Lecture Script: Probability & Counting — The Mathematics of Uncertainty</font>

---

## <font color='blue'>Topics and LO Levels</font>

> <font color="red">**🎯 Instructor Note**</font> The level of each LO comes from the LO bank. **Level 3 (Apply)**: learners work the numbers out themselves today, by hand first and then in Python. **Level 2 (Understand)**: learners explain it; no calculation task.

| Topic | LO_ID | Learning objective | Level | Type |
|:-:|:--|:--|:-:|:-:|
| 1 | STAT-019 | Compute the probability of an event and of its complement | 3 | Apply |
| 2 | STAT-020 | Apply the addition rule to mutually exclusive and to overlapping events | 3 | Apply |
| 3 | STAT-024 | Compute joint and marginal probabilities from a two-way table | 3 | Apply |
| 4 | STAT-025 | Compute a conditional probability from a two-way table | 3 | Apply |
| 5 | STAT-040 | Explain how Bayes theorem follows from the definition of conditional probability | 2 | Understand |
| 6 | STAT-026 | Apply Bayes' theorem to update a probability given a test result | 3 | Apply |

> <font color="red">**🎯 Instructor Note**</font> STAT-040 is a new code that isn't in the LO bank yet. Its level (2) is set from its verb, "explain", which the bank puts at level 2 for every other LO.

Not today's LOs, so mention only briefly: the multiplication rule for independent events (one worked line in Topic 2), permutations and combinations, probability distributions, and the Naive Bayes classifier.

---

## <font color='blue'>Agenda</font>

The lecture runs as six topics. Each topic ends with an **optional** quiz, which is not counted in the planned minutes; use it if time allows. The content below is planned for 104 minutes (about 87%). The remaining 16 minutes are buffer time, so planned content plus buffer makes the full 120 minutes.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Count the outcomes: events and complements | Compute the probability of an event and of its complement | 18 |
| 2 | This or that: the addition rule | Apply the addition rule to mutually exclusive and to overlapping events | 16 |
| 3 | Turn a table of counts into probabilities | Compute joint and marginal probabilities from a two-way table | 14 |
| 4 | Given that: how one fact changes a probability | Compute a conditional probability from a two-way table | 16 |
| 5 | Where Bayes' theorem comes from | Explain how Bayes theorem follows from the definition of conditional probability | 10 |
| 6 | Update a belief with new evidence | Apply Bayes' theorem to update a probability given a test result | 18 |
| — | Closing: Outcome & Summary | | 12 |
| | **Planned content** | | **104** |
| — | Buffer: edge cases and doubts, picked by the IM | | 16 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: Topics 1 to 4 and Topic 6 are level 3, so each has a student try. Topic 5 is level 2 and short on purpose: four lines of algebra, then learners explain it. Do every calculation by hand on screen first; the code only confirms it. The 16-minute buffer has no set content. Use it for edge cases and doubts you choose, as they come up during the session. If it isn't needed, finish with open doubts.

---

## <font color='blue'>Scenario</font>

In the last sessions, models gave us probabilities: "this order has a 0.7 chance of being cancelled". Today we go one step back and ask what a probability is, and how a new fact should change it. We use dice, the same 120 invented Patna orders from Sessions 20 to 23 (`data/patna_orders_full.csv`), and one medical test.

| Today | Goal |
|:--|:--|
| A clinic tells a patient, "The test is positive, and it catches 90% of dengue cases" | A number the patient can trust: the chance they really have dengue, worked out from first principles |

> <font color="red">**🎯 Instructor Note**</font> The test figures (2% prevalence, 90% sensitivity, 95% specificity) are invented for teaching and don't describe any real dengue test. An order counts as **far** when `distance_km` is above 10, and **late** when `delivery_time_min` is above 36.

---

## <font color='blue'>Problem Statement</font>

Ravi's dengue test comes back positive. A friend says, "The test catches 90% of cases, so there's a 90% chance you have it." The doctor says, "Let's not jump to that."

> <font color='purple'>**If a test catches 90% of real cases, does a positive result mean a 90% chance of being ill?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "2 in 100 people in the city have dengue. The test catches 90% of cases and wrongly flags 5% of healthy people. Ravi tests positive. What is the chance he has dengue?" Options: About 90% / About 70% / About 50% / About 27%. Give learners 30 seconds. Reveal in the Closing (about 27%).

---

## <font color='blue'>What We Will Use</font>

| Topic | Idea | In one line |
|:-:|:--|:--|
| 1 | Sample space, event, complement | $P(A) = \frac{\text{outcomes in } A}{\text{all outcomes}}$ and $P(\text{not } A) = 1 - P(A)$ |
| 2 | Addition rule | $P(A \cup B) = P(A) + P(B) - P(A \cap B)$ |
| 3 | Joint and marginal probability | A cell ÷ the grand total; a row or column total ÷ the grand total |
| 4 | Conditional probability | $P(A \mid B) = \frac{P(A \cap B)}{P(B)}$ |
| 5 | Bayes' theorem | $P(A \mid B) = \frac{P(B \mid A)\,P(A)}{P(B)}$ |
| 6 | Prior, evidence, posterior | Old belief + new evidence = updated belief |

> <font color='#b45309'>**Watch out for**</font>
> - Counting only works this way when all outcomes are **equally likely**.
> - "A or B" in probability includes "both".
> - $P(A \mid B)$ and $P(B \mid A)$ are different questions with different denominators.
> - A test result never speaks alone. How common the disease is matters just as much.

---

## <font color='blue'>How: From Counting Outcomes to Updating a Belief</font>

```mermaid
flowchart LR
    A["Topic 1<br>Count outcomes"] --> B["Topic 2<br>A or B"]
    B --> C["Topic 3<br>Two-way table"]
    C --> D["Topic 4<br>P(A given B)"]
    D --> E["Topic 5<br>Derive Bayes"]
    E --> G["Topic 6<br>Update a belief"]
    G --> F["Closing<br>What does the positive test mean?"]
    style A fill:#dcfce7,stroke:#16a34a
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#dcfce7,stroke:#16a34a
    style D fill:#dcfce7,stroke:#16a34a
    style E fill:#fef3c7,stroke:#d97706
    style G fill:#dcfce7,stroke:#16a34a
    style F fill:#fee2e2,stroke:#dc2626
```

> <font color="red">**🎯 Instructor Note**</font> Green boxes are level 3 topics, where learners calculate for themselves. The amber box is level 2, where learners only explain.

---

## <font color='blue'>Topic 1: Count the outcomes: events and complements</font> `18 min`

> **STAT-019 · Level 3.** Every learner lists the full sample space first, counts the event, and shows that the event and its complement add up to 1.

> <font color='purple'>**"What's the chance of a total of 7 with two dice?" Before any formula: what are all the things that can happen?**</font>

### <font color='green'>Example: two dice, listed in full</font>

**Predict before running: How many different outcomes do two dice have: 11, 12 or 36?**

```python
from itertools import product

dice = list(product(range(1, 7), repeat=2))
seven = [pair for pair in dice if sum(pair) == 7]
print("outcomes:", len(dice))
print("total of 7:", seven)
p_seven = len(seven) / len(dice)
print("P(7) =", round(p_seven, 3), "  P(not 7) =", round(1 - p_seven, 3))
```

**Output**

```
outcomes: 36
total of 7: [(1, 6), (2, 5), (3, 4), (4, 3), (5, 2), (6, 1)]
P(7) = 0.167   P(not 7) = 0.833
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** Builds the **sample space**: every possible (first die, second die) pair. (1, 6) and (6, 1) are different outcomes.
- **Line 4** Keeps the outcomes in our **event**, "the total is 7".
- **Line 7** Classical probability: outcomes in the event ÷ all outcomes = 6 ÷ 36.
- **Line 8** The **complement** is "the total isn't 7". One of the two must happen, so the probabilities add up to 1.

> <font color='green'>**Result**</font> $P(7) = \frac{6}{36} = 0.167$ and $P(\text{not } 7) = 0.833$. Together they make 1.

> <font color='#b45309'>**Common mistake**</font> Counting the totals 2 to 12 as 11 equally likely outcomes, giving $\frac{1}{11}$. A total of 2 can happen one way and a total of 7 can happen six ways, so totals aren't equally likely. Pairs are.

### <font color='green'>Extending it: "at least one" is easier backwards</font>

Toss three coins. What's the chance of at least one head? Listing works, but the complement is faster: the only way to fail is three tails.

$$P(\text{at least one head}) = 1 - P(\text{no heads}) = 1 - \frac{1}{8} = 0.875$$

```python
coins = list(product("HT", repeat=3))
at_least_one = [c for c in coins if "H" in c]
print(len(at_least_one), "of", len(coins), "=", len(at_least_one) / len(coins))
```

**Output**

```
7 of 8 = 0.875
```

### <font color='green'>Student try</font> `6 min`

Roll two dice. By hand first, then in Python: (a) the probability of a double (both dice the same), (b) the probability that it isn't a double, and (c) the probability of **at least one 6**, using the complement.

> <font color="red">**🎯 Instructor Note**</font> This checks STAT-019: marked on the sample space being listed, on the event and its complement adding up to 1, and on the counting, not the fraction. Solution:

```python
doubles = [p for p in dice if p[0] == p[1]]
no_six = [p for p in dice if 6 not in p]
print("double:", len(doubles), "/ 36 =", round(len(doubles) / 36, 3))
print("not a double:", round(1 - len(doubles) / 36, 3))
print("at least one 6: 1 -", len(no_six), "/ 36 =", round(1 - len(no_six) / 36, 3))
```

**Output**

```
double: 6 / 36 = 0.167
not a double: 0.833
at least one 6: 1 - 25 / 36 = 0.306
```

> <font color="red">**🎯 Instructor Note**</font> The common slip in (c) is $\frac{12}{36}$ (6 + 6). It counts (6, 6) twice. That overlap is exactly what Topic 2 fixes.

### <font color='purple'>Quiz 1 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** A bag has 3 red, 5 blue and 2 green balls. You pick one without looking. What is the probability that it is **not** blue?

**Options:**
- A) 0.2
- B) 0.3
- C) 0.5
- D) 0.67

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: that's only green (2 of 10).
- **B)** Wrong: that's only red (3 of 10).
- **C)** Correct: P(blue) = 5/10, so P(not blue) = 1 − 0.5 = 0.5.
- **D)** Wrong: that treats the three colours as equally likely; the balls are, the colours aren't.

---

## <font color='blue'>Topic 2: This or that: the addition rule</font> `16 min`

> **STAT-020 · Level 3.** Every learner decides whether two events overlap **before** adding, and subtracts the overlap when they do.

> <font color='purple'>**How many of our 120 orders were far away **or** late? 94 were far and 50 were late. Is the answer 144?**</font>

### <font color='green'>Example: orders that are far or late</font>

**Predict before running: Can 94 + 50 be right when there are only 120 orders?**

```python
import pandas as pd

df = pd.read_csv("data/patna_orders_full.csv")
df["far"] = df["distance_km"] > 10
df["late"] = df["delivery_time_min"] > 36
n = len(df)
far, late = df["far"].sum(), df["late"].sum()
both = (df["far"] & df["late"]).sum()
print("orders:", n, " far:", far, " late:", late, " both:", both)
print("far or late:", far + late - both, "of", n, "=", round((far + late - both) / n, 3))
print("check by counting:", (df["far"] | df["late"]).sum())
```

**Output**

```
orders: 120  far: 94  late: 50  both: 49
far or late: 95 of 120 = 0.792
check by counting: 95
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 4–5** Two yes/no columns, one for each event.
- **Line 8** `&` keeps the orders in **both** events: the overlap, $A \cap B$.
- **Line 10** The addition rule: add the two counts, then take away the overlap once, because it was counted twice.
- **Line 11** `|` counts "far or late" directly, and it agrees.

> <font color='green'>**Result**</font> 94 + 50 − 49 = 95 orders, so $P(\text{far or late}) = \frac{95}{120} = 0.792$.

### <font color='green'>Extending it: when nothing overlaps</font>

An order has exactly one cuisine, so "Biryani" and "Tibetan" can't both be true. They are **mutually exclusive**, and the overlap is 0.

```python
biryani = (df["cuisine"] == "Biryani").sum()
tibetan = (df["cuisine"] == "Tibetan").sum()
print(biryani, "+", tibetan, "=", biryani + tibetan, "->", round((biryani + tibetan) / n, 3))
```

**Output**

```
14 + 12 = 26 -> 0.217
```

> <font color='#b45309'>**Common mistake**</font> Adding without asking "can both happen at once?" If the two events overlap and you only add, some outcomes are counted twice, and the answer can even go above 1.

> **Brief mention (2 min).** For "A **and** B" when one event doesn't affect the other (**independent** events), multiply: two sixes in a row is $\frac{1}{6} \times \frac{1}{6} = \frac{1}{36}$. Topic 4 shows what to do when one event does affect the other.

### <font color='green'>Student try</font> `6 min`

Four problems. For each, first write "overlap" or "no overlap", then calculate. One die: (a) a 2 or a 5; (b) an even number or a number above 3. Our orders: (c) South Indian or North Indian; (d) had a discount (`discount_amount > 0`) or was late.

> <font color="red">**🎯 Instructor Note**</font> This checks STAT-020: two problems overlap and two don't; marked on the overlap being subtracted when it should be. Solution:

```python
die = range(1, 7)
print("a) no overlap:", round(2 / 6, 3))
even, high = {x for x in die if x % 2 == 0}, {x for x in die if x > 3}
print("b) overlap", even & high, ":", round((len(even) + len(high) - len(even & high)) / 6, 3))
south, north = (df["cuisine"] == "South Indian").sum(), (df["cuisine"] == "North Indian").sum()
print("c) no overlap:", south, "+", north, "->", round((south + north) / n, 3))
disc = df["discount_amount"] > 0
overlap = (disc & df["late"]).sum()
print("d) overlap", overlap, ":", disc.sum(), "+", late, "-", overlap, "->", round((disc.sum() + late - overlap) / n, 3))
```

**Output**

```
a) no overlap: 0.333
b) overlap {4, 6} : 0.667
c) no overlap: 37 + 23 -> 0.5
d) overlap 21 : 63 + 50 - 21 -> 0.767
```

### <font color='purple'>Quiz 2 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** In a class of 40, 18 play cricket, 15 play football, and 6 play both. What is the probability that a random student plays cricket or football?

**Options:**
- A) 33/40
- B) 27/40
- C) 6/40
- D) 21/40

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: this counts the 6 students who play both twice.
- **B)** Correct: 18 + 15 − 6 = 27 students.
- **C)** Wrong: that's "cricket **and** football".
- **D)** Wrong: this takes the overlap away twice (18 + 15 − 12), so it leaves out the students who play both.

---

## <font color='blue'>Topic 3: Turn a table of counts into probabilities</font> `14 min`

> **STAT-024 · Level 3.** Every learner fills a probability table from counts, with margins that add up to 1.

> <font color='purple'>**We keep counting far and late separately. Can one small table hold every answer at once?**</font>

### <font color='green'>Example: from counts to a probability table</font>

**Predict before running: Which cell will hold the biggest number: far and late, far and on time, near and late, or near and on time?**

```python
df["distance"] = df["far"].map({True: "Far", False: "Near"})
df["arrival"] = df["late"].map({True: "Late", False: "On time"})
counts = pd.crosstab(df["distance"], df["arrival"], margins=True, margins_name="Total")
print(counts)
print((counts / n).round(3))
```

**Output**

```
arrival   Late  On time  Total
distance                      
Far         49       45     94
Near         1       25     26
Total       50       70    120
arrival    Late  On time  Total
distance                       
Far       0.408    0.375  0.783
Near      0.008    0.208  0.217
Total     0.417    0.583  1.000
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1–2** Turn the True/False columns into readable labels.
- **Line 3** `pd.crosstab` counts every combination; `margins=True` adds the row and column totals.
- **Line 5** Dividing **every** cell by the grand total (120) turns counts into probabilities.

> <font color='green'>**Result**</font> The four inside cells are **joint** probabilities, such as $P(\text{far and late}) = \frac{49}{120} = 0.408$. The totals at the edges are **marginal** probabilities, such as $P(\text{late}) = \frac{50}{120} = 0.417$. Each set of margins adds up to 1: 0.783 + 0.217, and 0.417 + 0.583.

> <font color='#b45309'>**Common mistake**</font> Dividing a joint count by its row total instead of the grand total. $\frac{49}{94}$ is a real and useful number, but it answers a different question. That question is Topic 4.

### <font color='green'>Student try</font> `5 min`

Make the same table for **discount** (Discount / No discount) against arrival. Fill the probability table by hand from the counts, then check it in Python. Write down one joint and two marginal probabilities in words.

> <font color="red">**🎯 Instructor Note**</font> This checks STAT-024: marked on the margins adding up to 1. Solution:

```python
df["offer"] = (df["discount_amount"] > 0).map({True: "Discount", False: "No discount"})
try_counts = pd.crosstab(df["offer"], df["arrival"], margins=True, margins_name="Total")
print(try_counts)
print((try_counts / n).round(3))
```

**Output**

```
arrival      Late  On time  Total
offer                            
Discount       21       42     63
No discount    29       28     57
Total          50       70    120
arrival       Late  On time  Total
offer                             
Discount     0.175    0.350  0.525
No discount  0.242    0.233  0.475
Total        0.417    0.583  1.000
```

> <font color="red">**🎯 Instructor Note**</font> Sample answer: "17.5% of all orders had a discount and arrived late (joint). 52.5% of orders had a discount, and 41.7% arrived late (marginal)." Check aloud: 0.525 + 0.475 = 1 and 0.417 + 0.583 = 1.

### <font color='purple'>Quiz 3 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** In a two-way table of 200 shoppers, 30 are students who paid by UPI, 50 are students, and 120 paid by UPI. What is the **joint** probability of "student and UPI"?

**Options:**
- A) 30/50
- B) 30/120
- C) 50/200
- D) 30/200

**Correct Answer:** D

**Explanation:**
- **A)** Wrong: this divides by students only, which is a conditional probability.
- **B)** Wrong: this divides by UPI payers only, also conditional.
- **C)** Wrong: that's the marginal probability of being a student.
- **D)** Correct: a joint probability is the cell divided by the grand total.

---

## <font color='blue'>Topic 4: Given that: how one fact changes a probability</font> `16 min`

> **STAT-025 · Level 3.** Every learner computes P(A given B) and P(B given A) from one table, with the correct denominator for each.

> <font color='purple'>**41.7% of all orders are late. If I tell you an order is **far**, does your guess change?**</font>

### <font color='green'>Example: two questions from one table</font>

**Predict before running: Which is bigger: the chance that a far order is late, or the chance that a late order was far?**

```python
far_late = counts.loc["Far", "Late"]
print("P(late)            =", round(counts.loc["Total", "Late"] / n, 3))
print("P(late given far)  =", far_late, "/", counts.loc["Far", "Total"], "=", round(far_late / counts.loc["Far", "Total"], 3))
print("P(far given late)  =", far_late, "/", counts.loc["Total", "Late"], "=", round(far_late / counts.loc["Total", "Late"], 3))
print("P(late given near) =", counts.loc["Near", "Late"], "/", counts.loc["Near", "Total"], "=", round(counts.loc["Near", "Late"] / counts.loc["Near", "Total"], 3))
```

**Output**

```
P(late)            = 0.417
P(late given far)  = 49 / 94 = 0.521
P(far given late)  = 49 / 50 = 0.98
P(late given near) = 1 / 26 = 0.038
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** The shared top number: 49 orders are both far and late.
- **Line 3** "Given far" means we look **only** at the 94 far orders, so 94 is the denominator.
- **Line 4** "Given late" means we look only at the 50 late orders, so 50 is the denominator.
- **Line 5** Among the 26 near orders, only 1 was late.

> <font color='green'>**Result**</font> Knowing the distance changes the guess a lot: from 0.417 overall to 0.521 for a far order and 0.038 for a near one. And the two directions differ: about half of far orders are late, but 98% of late orders were far.

In symbols, the "given" event becomes the new total:

$$P(\text{late} \mid \text{far}) = \frac{P(\text{far and late})}{P(\text{far})} = \frac{0.408}{0.783} = 0.521$$

> <font color='#b45309'>**Common mistake**</font> Swapping the two directions: "98% of late orders were far, so a far order is almost sure to be late". Only about half of them are. Always ask, "Out of which group?"; that group is the denominator.

### <font color='green'>Student try</font> `6 min`

From your discount table in Topic 3, calculate (a) P(late given discount) and (b) P(discount given late). Then say in one sentence whether discounted orders were late more or less often than the others.

> <font color="red">**🎯 Instructor Note**</font> This checks STAT-025: marked on the two answers being different and on the right denominator for each. Solution:

```python
d_late = try_counts.loc["Discount", "Late"]
print("a)", d_late, "/", try_counts.loc["Discount", "Total"], "=", round(d_late / try_counts.loc["Discount", "Total"], 3))
print("b)", d_late, "/", try_counts.loc["Total", "Late"], "=", round(d_late / try_counts.loc["Total", "Late"], 3))
nd = try_counts.loc["No discount"]
print("late given no discount:", nd["Late"], "/", nd["Total"], "=", round(nd["Late"] / nd["Total"], 3))
```

**Output**

```
a) 21 / 63 = 0.333
b) 21 / 50 = 0.42
late given no discount: 29 / 57 = 0.509
```

> <font color="red">**🎯 Instructor Note**</font> A strong sentence: "33% of discounted orders were late against 51% of the others, so discounted orders were late less often in this data." Reject "discounts make deliveries faster". The table shows that they go together in 120 orders, not that one causes the other.

### <font color='purple'>Quiz 4 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Of 100 emails, 20 are spam. The word "prize" appears in 15 of the spam emails and in 10 of the others. What is P(spam given "prize")?

**Options:**
- A) 15/20
- B) 15/25
- C) 15/100
- D) 20/100

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: this divides by the spam emails, so it answers P("prize" given spam).
- **B)** Correct: 15 + 10 = 25 emails contain "prize", and 15 of them are spam.
- **C)** Wrong: that's the joint probability of spam and "prize".
- **D)** Wrong: that's P(spam) before seeing the word.

---

## <font color='blue'>Topic 5: Where Bayes' theorem comes from</font> `10 min`

> **STAT-040 · Level 2.** Learners must be able to explain that one shared joint probability, written in two ways, gives Bayes' theorem.

> <font color='purple'>**We know P(far given late). Can we turn it around to get P(late given far), without going back to the table?**</font>

### <font color='green'>Say it in two sentences</font>

Write the definition of conditional probability twice, once in each direction:

$$P(A \mid B)\,P(B) = P(A \cap B) \qquad\text{and}\qquad P(B \mid A)\,P(A) = P(A \cap B)$$

Both right-hand sides are the same number, "A and B both happen". So the left-hand sides are equal too:

$$P(A \mid B)\,P(B) = P(B \mid A)\,P(A)$$

Divide by $P(B)$:

$$\boxed{P(A \mid B) = \frac{P(B \mid A)\,P(A)}{P(B)}}$$

> <font color="red">**🎯 Instructor Note**</font> Run this check yourself; learners only watch. It uses the numbers from Topic 4.

```python
p_far_given_late, p_late, p_far = 49 / 50, 50 / 120, 94 / 120
print(round(p_far_given_late * p_late / p_far, 3))
```

**Output**

```
0.521
```

> <font color='green'>**Result**</font> The formula gives 0.521, the same as counting 49 out of 94 in the table.

> <font color='green'>**The explanation learners should be able to give**</font> "A and B" can be split in two ways: start with B and then ask for A, or start with A and then ask for B. Both give the same joint probability, so setting them equal and dividing by P(B) turns P(B given A) into P(A given B). That is Bayes' theorem.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners to explain it with "far" and "late" in place of A and B. Listen for the key idea: **the same joint probability, written two ways**. Reciting the formula alone isn't enough.

> <font color='#b45309'>**Common mistake**</font> Believing Bayes' theorem is a new assumption or a machine-learning model. It's only the definition of conditional probability, rearranged.

### <font color='purple'>Quiz 5 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Which fact makes Bayes' theorem work?

**Options:**
- A) A and B must be independent
- B) P(A given B) always equals P(B given A)
- C) P(A and B) can be written as P(A given B) × P(B) or as P(B given A) × P(A)
- D) All outcomes are equally likely

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: if they were independent, B would tell us nothing about A and there'd be nothing to update.
- **B)** Wrong: in our table they were 0.521 and 0.98.
- **C)** Correct: the same joint probability written two ways; set them equal and rearrange.
- **D)** Wrong: that's needed for simple counting, not for Bayes' theorem.

---

## <font color='blue'>Topic 6: Update a belief with new evidence</font> `18 min`

> **STAT-026 · Level 3.** Every learner turns a stated prior, sensitivity and specificity into a posterior, and uses the prior instead of ignoring it.

> <font color='purple'>**Back to Ravi's positive test. What did we believe before the test, and what should we believe now?**</font>

### <font color='green'>Example: 1,000 people, by hand</font>

Three facts are given:

| Name | Meaning | Value |
|:--|:--|:-:|
| **Prior** | Share of people who have dengue before any test | 2% |
| **Sensitivity** | P(positive given dengue) | 90% |
| **Specificity** | P(negative given no dengue), so 5% of healthy people get a false alarm | 95% |

Picture 1,000 people:

| | Test positive | Test negative | Total |
|:--|:-:|:-:|:-:|
| Has dengue | 18 | 2 | 20 |
| No dengue | 49 | 931 | 980 |
| **Total** | **67** | **933** | **1,000** |

Of the 67 people with a positive test, 18 have dengue: $\frac{18}{67} = 0.269$.

**Predict before running: Will the formula give the same number as the table?**

```python
def posterior(prior, sensitivity, specificity):
    true_positive = sensitivity * prior
    false_positive = (1 - specificity) * (1 - prior)
    return true_positive / (true_positive + false_positive)

after_test = posterior(prior=0.02, sensitivity=0.90, specificity=0.95)
print("P(dengue given positive) =", round(after_test, 3))
```

**Output**

```
P(dengue given positive) = 0.269
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** $P(B \mid A)\,P(A)$: people who are ill **and** test positive (0.018).
- **Line 3** People who are healthy **and** test positive (0.049).
- **Line 4** $P(B)$, the bottom of Bayes' theorem, is every positive test: true and false alarms together.

> <font color='green'>**Result**</font> The chance goes from 2% (prior) to about 27% (**posterior**). The test made dengue about 13 times more likely, but it's still not 90%, because 49 false alarms come from the much larger healthy group.

### <font color='green'>Extending it: the same test, different priors</font>

```python
for prior in [0.02, 0.10, 0.30]:
    print(f"prior {prior:.0%} -> after a positive test {posterior(prior, 0.90, 0.95):.0%}")
print(f"second positive test: {after_test:.0%} -> {posterior(after_test, 0.90, 0.95):.0%}")
```

**Output**

```
prior 2% -> after a positive test 27%
prior 10% -> after a positive test 67%
prior 30% -> after a positive test 89%
second positive test: 27% -> 87%
```

> <font color='green'>**Result**</font> The test never changed; only the starting belief did. In an outbreak area (30%), a positive result is strong news. The last line shows how evidence adds up: today's posterior becomes the prior for the next test.

> <font color="red">**🎯 Instructor Note**</font> The last line assumes that the second test's errors are independent of the first's. In real life, whatever caused the first false alarm could cause the second, so treat 87% as the best case.

> <font color='#b45309'>**Common mistake**</font> Ignoring the prior: reading "catches 90% of cases" as "90% chance I'm ill". That mixes up P(positive given ill) with P(ill given positive), the same swap as in Topic 4.

### <font color='green'>Student try</font> `7 min`

The food app builds a **cancellation alert**. 10% of orders get cancelled (the prior; 12 of our 120 orders). The alert catches 75% of cancelled orders (sensitivity) and stays quiet for 90% of normal orders (specificity). An alert rings. What's the chance that the order will really be cancelled? Fill in a table of 1,000 orders by hand, then check it with `posterior`.

> <font color="red">**🎯 Instructor Note**</font> This checks STAT-026: marked on the posterior, and on the prior being used rather than ignored. Solution: 100 orders are cancelled, and 75 of them ring. 900 are normal, and 90 of them ring. So 75 ÷ 165.

```python
print(round(75 / (75 + 90), 3), round(posterior(0.10, 0.75, 0.90), 3))
```

**Output**

```
0.455 0.455
```

> <font color="red">**🎯 Instructor Note**</font> A strong answer adds the meaning: "Fewer than half of the alerts are real, so a call to the customer is sensible, but cancelling automatically isn't." An answer of 75% ignored the prior. Link it to Session 20: this posterior is the alert's **precision**.

### <font color='purple'>Quiz 6 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** A disease becomes much rarer in a city. The test itself doesn't change. What happens to P(disease given positive)?

**Options:**
- A) It stays the same, because the test hasn't changed
- B) It goes up, because each case is more unusual
- C) It goes down, because false alarms make up more of the positives
- D) It becomes equal to the sensitivity

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: the posterior depends on the prior too.
- **B)** Wrong: a rarer disease means fewer true positives.
- **C)** Correct: a smaller prior means fewer real cases among the positive tests.
- **D)** Wrong: sensitivity is P(positive given disease), the other direction.

---

## <font color='blue'>Closing: Outcome & Summary</font> `12 min`

Back to the problem: does a positive result from a test that catches 90% of cases mean a 90% chance of being ill? We answer it using each topic once.

> <font color='purple'>**1. How do we count chances, one event or several? (Topics 1 and 2)**</font>

List the outcomes, count the event, and use the complement when it's easier. For "or", add and take away the overlap: 94 + 50 − 49 = 95 orders were far or late.

> <font color='purple'>**2. What does one new fact do? (Topics 3 and 4)**</font>

It shrinks the group we look at. P(late) is 0.417, but it's 0.521 for far orders and 0.038 for near ones.

> <font color='purple'>**3. How do we turn the question around? (Topics 5 and 6)**</font>

Bayes' theorem: the same joint probability, written two ways. Prior 2%, plus a positive test, gives a posterior of 27%.

```python
people = 100_000
ill = people * 0.02
true_pos, false_pos = ill * 0.90, (people - ill) * 0.05
print(f"positive tests: {true_pos + false_pos:,.0f}, of which really ill: {true_pos:,.0f} ({true_pos / (true_pos + false_pos):.0%})")
```

**Output**

```
positive tests: 6,700, of which really ill: 1,800 (27%)
```

### <font color='green'>Outcome</font>

| Question | Rule used | Answer |
|:--|:--|:--|
| Total of 7 with two dice? | Count the sample space | 6/36 = 0.167; not 7: 0.833 |
| Far or late? | Addition rule, with overlap | 95/120 = 0.792 |
| Far and late? | Joint probability | 49/120 = 0.408 |
| Late, given far? | Conditional probability | 49/94 = 0.521 |
| Dengue, given a positive test? | Bayes' theorem | 0.269, not 0.90 |

> <font color='green'>**Therefore,**</font> Ravi's friend answered the wrong question. 90% is the chance of a positive test **if** he's ill. The chance that he's ill given the positive test is about 27%, because only 2 in 100 people have dengue to begin with. That's a good reason for a second test, not for panic, and the same thinking tells us how far to trust any alert a model raises.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll next to the Outcome table: about 27%. Ask who chose 90%, and which topic would have changed their mind (Topic 4, the swapped direction).

### <font color='green'>Summary</font>

| Learning objective | Level | Takeaway |
|:--|:-:|:--|
| Event and complement (STAT-019) | 3 | List all outcomes; event ÷ total; the complement is 1 minus that |
| Addition rule (STAT-020) | 3 | Add, then subtract the overlap; no overlap means nothing to subtract |
| Joint and marginal (STAT-024) | 3 | Cell ÷ grand total; edge ÷ grand total; margins add up to 1 |
| Conditional probability (STAT-025) | 3 | The "given" group is the denominator; the two directions differ |
| Where Bayes comes from (STAT-040) | 2 | One joint probability, written two ways |
| Apply Bayes (STAT-026) | 3 | Prior × evidence, divided by all positives: 2% → 27% |
| **Practical value** | | Read any test result or model alert with its base rate, not only its accuracy |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
