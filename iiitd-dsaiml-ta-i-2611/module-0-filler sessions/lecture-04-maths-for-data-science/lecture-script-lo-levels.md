# <font color='#1d4ed8'>Lecture Script: Maths for Data Science</font>

---

## <font color='blue'>Topics and LO Levels</font>

> <font color="red">**🎯 Instructor Note**</font> **Level 3 (Apply)**: learners do the calculation themselves today. **Level 2 (Understand)**: learners explain it; no calculation task.

| Topic | LO_ID | Learning objective | Level | Type |
|:-:|:--|:--|:-:|:-:|
| 1 | — | Convert values between fractions, decimals and percentages | 3 | Apply |
| 1 | — | Compute a percent of total and a percent change between two values | 3 | Apply |
| 2 | — | Compute a ratio, a proportion and a rate from given quantities | 3 | Apply |
| 2 | — | Compute a simple average as total divided by count | 3 | Apply |
| 3 | — | Compute powers and square roots, and express large numbers in scientific notation | 3 | Apply |
| 4 | — | Interpret a straight-line graph by reading how y changes as x increases | 2 | Understand |
| 5 | — | Estimate an approximate answer to judge whether a calculated result is plausible | 3 | Apply |

> <font color="red">**🎯 Instructor Note**</font> This is a Module 0 filler session. The filler sheet gives LO statements but no LO_IDs, so each level is taken from how the LO bank levels the same verb: convert and compute are always level 3, and interpret is always level 2. "Estimate" is not a verb in the bank, so it is set to level 3 (Apply), where Bloom's verb list places it.

Not today's LOs, so mention only briefly: median and outliers (a later statistics session), negative powers, and drawing graphs in Google Sheets.

---

## <font color='blue'>Agenda</font>

The lecture runs as five topics. Each topic ends with an **optional** quiz, which is not counted in the planned minutes; use it if time allows. The content below is planned for 104 minutes (about 87%). The remaining 16 minutes are buffer time, so planned content plus buffer makes the full 120 minutes.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Fractions, decimals, percentages and percent change | Convert values between fractions, decimals and percentages<br>Compute a percent of total and a percent change between two values | 22 |
| 2 | Ratios, rates and averages | Compute a ratio, a proportion and a rate from given quantities<br>Compute a simple average as total divided by count | 22 |
| 3 | Powers, square roots and very big numbers | Compute powers and square roots, and express large numbers in scientific notation | 16 |
| 4 | Reading a straight-line graph | Interpret a straight-line graph by reading how y changes as x increases | 12 |
| 5 | Estimate before you trust | Estimate an approximate answer to judge whether a calculated result is plausible | 20 |
| — | Closing: Outcome & Summary | | 12 |
| | **Planned content** | | **104** |
| — | Buffer: edge cases and doubts, picked by the IM | | 16 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: Topic 4 is short on purpose, because learners only need to explain how to read the line. This session has no code: learners use pen and paper or a phone calculator. The 16-minute buffer has no set content. Use it for edge cases and doubts you choose, as they come up during the session. If it isn't needed, finish with open doubts.

---

## <font color='blue'>Scenario</font>

Sharma General Store, a neighbourhood kirana shop, has started keeping its sales in a notebook and wants to know which numbers to trust. QuickBite, the delivery app from last session, delivers for the shop.

| Today | Goal |
|:--|:--|
| The owner reads totals off the notebook but can't say what share each category is, whether sales grew, or whether a number is even right | Turn the notebook into percentages, rates and averages, and catch a wrong number in 5 seconds |

> <font color="red">**🎯 Instructor Note**</font> All numbers are invented for teaching. The QuickBite delivery times (18, 22, 25, 30 and 55 minutes) match the demo learners saw last session.

---

## <font color='blue'>Problem Statement</font>

Mr Sharma says: "Sales went up 15% in November and down 15% in December, so I'm back where I started in October." His son disagrees.

> <font color='purple'>**Who is right, and how could we check a claim like this in seconds?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "Up 15%, then down 15%. Is the shop back to ₹80,000?" Options: Yes / No, higher / No, lower. Give learners 30 seconds. Reveal the answer (No, lower: ₹78,200) in the Closing.

---

## <font color='blue'>What We Will Use</font>

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | Pen, paper, phone calculator | Move between 3/4, 0.75 and 75%, and measure a change from where you started |
| 2 | Pen, paper, phone calculator | Every ratio, rate and average is one division; the skill is knowing what to divide by what |
| 3 | Phone calculator (`xʸ` and `√` keys) | Write very big numbers as a × 10ⁿ |
| 4 | A drawn line, y = mx + c | Read the start value and how much y rises per step of x |
| 5 | Rounded numbers in your head | A quick estimate tells you if an exact answer is believable |

> <font color='#b45309'>**Watch out for**</font>
> - Percent change always divides by the **old** (starting) value.
> - +15% followed by −15% does **not** bring you back, because the second change is taken from a bigger number.
> - Ratio order matters: chips : biscuits is not the same as biscuits : chips.
> - One extreme value can pull an average a long way.
> - In y = mx + c, c is where the line starts and m is the change for each step in x. Learners often swap them.

---

## <font color='blue'>How: Walking Through Sharma General Store's Numbers</font>

```mermaid
flowchart LR
    A["Topic 1<br>Percentages and change"] --> B["Topic 2<br>Ratios, rates, averages"]
    B --> C["Topic 3<br>Powers and big numbers"]
    C --> D["Topic 4<br>Read a straight line"]
    D --> E["Topic 5<br>Estimate before you trust"]
    E --> F["Closing<br>Was Mr Sharma right?"]
    style A fill:#dcfce7,stroke:#16a34a
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#dcfce7,stroke:#16a34a
    style D fill:#fef3c7,stroke:#d97706
    style E fill:#dcfce7,stroke:#16a34a
    style F fill:#fee2e2,stroke:#dc2626
```

> <font color="red">**🎯 Instructor Note**</font> Green boxes are level 3 topics, where learners do the calculation themselves. The amber box is level 2, where learners only explain.

---

## <font color='blue'>Topic 1: Fractions, Decimals, Percentages and Percent Change</font> `22 min`

> **Convert and Compute · Level 3.** By the end, every learner should have converted one value into all three forms, and calculated one percent of total and one percent change themselves.

> <font color='purple'>**A pizza is cut into 4 slices and you eat 3. Is that 3/4, 0.75 or 75% of the pizza?**</font>

### <font color='green'>Example: one amount, three ways to write it</font>

**Predict before working: What is 3/4 as a decimal, and as a percentage?**

```text
Fraction to decimal:      3 ÷ 4 = 0.75
Decimal to percentage:    0.75 × 100 = 75%
Percentage to fraction:   45% = 45/100 = 9/20
Decimal to fraction:      0.875 = 875/1000 = 7/8
```

#### <font color='#c2410c'>Step Explanation</font>

- **Line 1** A fraction is top divided by bottom.
- **Line 2** A percentage is "out of 100", so multiply the decimal by 100.
- **Line 3** To go back, put the percentage over 100, then divide top and bottom by the same number (5) to simplify.
- **Line 4** 0.875 is 875 thousandths; dividing top and bottom by 125 gives 7/8.

> <font color='green'>**Result**</font> 3/4, 0.75 and 75% are the same amount. You can start from any one form and reach the other two.

### <font color='green'>Extending it: what share of sales is each category?</font>

> <font color='purple'>**Groceries sold ₹42,000. Is that a big part of the month or a small part?**</font>

**Predict before working: Which category is more than half of all sales?**

| Category | Sales (₹) |
|:--|--:|
| Groceries | 42,000 |
| Snacks | 18,000 |
| Beverages | 12,000 |
| Personal care | 8,000 |
| **Total (October)** | **80,000** |

```text
Percent of total = part ÷ total × 100
Groceries:      42,000 ÷ 80,000 × 100 = 52.5%
Snacks:         18,000 ÷ 80,000 × 100 = 22.5%
Beverages:      12,000 ÷ 80,000 × 100 = 15.0%
Personal care:   8,000 ÷ 80,000 × 100 = 10.0%
Check:          52.5 + 22.5 + 15.0 + 10.0 = 100%
```

#### <font color='#c2410c'>Step Explanation</font>

- **Line 1** The rule: the part, divided by the whole, times 100.
- **Line 2–5** The same rule for each category. The total, ₹80,000, is always the bottom.
- **Line 6** The shares must add up to 100%. If they don't, a number was copied wrong.

> <font color='green'>**Result**</font> Groceries is 52.5% of sales, more than half. Always ask "percent of what?": here, of the ₹80,000 month.

### <font color='green'>Extending it: did sales grow?</font>

> <font color='purple'>**Sales were ₹80,000 in October and ₹92,000 in November. By what percent did they grow?**</font>

**Predict before working: Up 15%, then down 15%: where does the shop end up?**

```text
Percent change = (new − old) ÷ old × 100
Oct → Nov:  (92,000 − 80,000) ÷ 80,000 × 100 = +15%
Nov → Dec:  (78,200 − 92,000) ÷ 92,000 × 100 = −15%
December is ₹78,200, not ₹80,000
```

#### <font color='#c2410c'>Step Explanation</font>

- **Line 1** The change is always measured from where you **started**, so the old value goes on the bottom.
- **Line 2** ₹12,000 more, out of the starting ₹80,000, is +15%.
- **Line 3** The fall is taken from ₹92,000, a bigger number, so −15% removes ₹13,800, more than the ₹12,000 that was added.
- **Line 4** So the shop ends below where it started.

> <font color='green'>**Result**</font> +15% then −15% leaves the shop at ₹78,200. The two changes don't cancel, because they are percentages of different starting values.

> <font color='#b45309'>**Common mistake**</font> Dividing by the new value: (92,000 − 80,000) ÷ 92,000 gives 13%, which is wrong. Ask "change from what?" The answer is always the old value.

### <font color='green'>Student try</font> `5 min`

1. A class has 24 learners and 18 submitted the assignment. Write the share who submitted as a fraction, a decimal and a percentage.
2. Sharma General Store sold ₹22,000 of snacks in Diwali week last year and ₹26,400 this year. What is the percent change?
3. This year's Diwali week total was ₹32,000, and sweets were ₹9,600 of it. What percent of the total were sweets?

> <font color="red">**🎯 Instructor Note**</font> This checks both Topic 1 LOs: converting between forms, and percent of total and percent change. Solution:

```text
1. 18/24 = 3/4 = 0.75 = 75%
2. (26,400 − 22,000) ÷ 22,000 × 100 = 4,400 ÷ 22,000 × 100 = +20%
3. 9,600 ÷ 32,000 × 100 = 30%
```

> <font color="red">**🎯 Instructor Note**</font> In part 2, check that the bottom is ₹22,000 (last year). A learner who divides by ₹26,400 gets 16.7%. Use that wrong answer to repeat the "change from what?" rule.

### <font color='purple'>Quiz 1 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** A ₹500 kurta is on sale for ₹400. What is the percent change in price?

**Options:**
- A) −25%
- B) −20%
- C) +20%
- D) −100%

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: −25% comes from dividing ₹100 by the new price, ₹400. Percent change divides by the old price.
- **B)** Correct: (400 − 500) ÷ 500 × 100 = −20%, a 20% discount.
- **C)** Wrong: the price went down, so the change is negative.
- **D)** Wrong: −100 is the change in rupees, not a percentage.

---

## <font color='blue'>Topic 2: Ratios, Rates and Averages</font> `22 min`

> **Compute · Level 3.** Every learner calculates a ratio, a proportion, a rate and an average from the shop's numbers, and says what each one means.

> <font color='purple'>**Last session the demo said "average delivery time 30 minutes" and "14 orders per hour". What division made each of those numbers?**</font>

### <font color='green'>Example: four numbers, four divisions</font>

**Predict before working: Which of these four is NOT a comparison of two things of the same kind?**

| Question | Kind of number |
|:--|:--|
| Chips 36 packets, biscuits 24 packets: chips to biscuits? | Ratio: compares A with B |
| 24 of 60 customers paid cash: what share paid cash? | Proportion: part ÷ whole |
| 84 orders in 6 hours: how many per hour? | Rate: an amount "per" a different unit |
| QuickBite times 18, 22, 25, 30, 55 minutes: typical time? | Average: total ÷ count |

```text
Ratio:       36 : 24  → divide both by 12 →  3 : 2
Proportion:  24 ÷ 60  = 0.4 = 40% paid cash
Rate:        84 ÷ 6   = 14 orders per hour
Average:     (18 + 22 + 25 + 30 + 55) ÷ 5 = 150 ÷ 5 = 30 minutes
```

#### <font color='#c2410c'>Step Explanation</font>

- **Line 1** A ratio is simplified by dividing both sides by the same number. 3 : 2 means chips sell 1.5 times as much as biscuits.
- **Line 2** A proportion is a part of a whole, so it is always between 0 and 1 (or 0% and 100%).
- **Line 3** A rate has the word "per" in it. The two units differ: orders and hours.
- **Line 4** An average adds everything up, then divides by how many there are.

> <font color='green'>**Result**</font> All four are one division each. The skill is choosing what goes on top and what goes on the bottom. The rate is the answer to the prediction: orders and hours are different kinds of things.

### <font color='green'>Extending it: one slow delivery</font>

> <font color='purple'>**Is "30 minutes" a fair picture of a typical QuickBite delivery?**</font>

```text
With all five:          150 ÷ 5 = 30 minutes
Without the 55-minute:  (18 + 22 + 25 + 30) ÷ 4 = 95 ÷ 4 = 23.75 minutes
```

> <font color='green'>**Result**</font> One slow delivery pulls the average up by more than 6 minutes. Four of the five deliveries took 30 minutes or less.

> **Brief mention (1 min).** Another "middle" number, the median, handles one extreme value better. It is taught in a later statistics session, so don't teach it today.

> <font color='#b45309'>**Common mistake**</font> Writing the ratio the wrong way round. Chips 36 and biscuits 24 gives chips : biscuits = 3 : 2. Biscuits : chips is 2 : 3. Say the names out loud in the same order as the numbers.

### <font color='green'>Student try</font> `5 min`

1. The store sold 45 litres of milk and 30 litres of curd. Write milk : curd in its simplest form.
2. A delivery rider earned ₹1,260 in 9 hours. What is the rate in rupees per hour?
3. Five customers spent ₹310, ₹290, ₹350, ₹420 and ₹380. What is the average spend?

> <font color="red">**🎯 Instructor Note**</font> This checks both Topic 2 LOs: a ratio and a rate, and an average as total ÷ count. Solution:

```text
1. 45 : 30 → divide both by 15 → 3 : 2
2. 1,260 ÷ 9 = ₹140 per hour
3. (310 + 290 + 350 + 420 + 380) ÷ 5 = 1,750 ÷ 5 = ₹350
```

> <font color="red">**🎯 Instructor Note**</font> For part 3, ask: "Is ₹350 between the smallest and largest spend?" An average must always sit between them. This is a first taste of Topic 5's sense check.

### <font color='purple'>Quiz 2 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** The average monthly salary in a 5-person team is ₹40,000. What is the total monthly salary bill?

**Options:**
- A) ₹8,000
- B) ₹40,000
- C) ₹2,00,000
- D) ₹45,000

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: this divides the average by 5 again.
- **B)** Wrong: this is one person's average, not the team's total.
- **C)** Correct: average = total ÷ count, so total = average × count = 40,000 × 5 = ₹2,00,000.
- **D)** Wrong: adding the count to the average has no meaning.

---

## <font color='blue'>Topic 3: Powers, Square Roots and Very Big Numbers</font> `16 min`

> **Compute · Level 3.** Every learner calculates a power and a square root, and writes one large number in scientific notation.

> <font color='purple'>**A WhatsApp forward goes to 2 people, and each of them sends it to 2 more. In round 10, how many people receive it?**</font>

### <font color='green'>Example: repeated multiplication</font>

**Predict before working: Is round 10 closer to 20 people, 100 people or 1,000 people?**

```text
Round:     1   2   3   4    …   10
People:    2   4   8   16   …   2¹⁰ = 1,024
5² = 5 × 5 = 25          4³ = 4 × 4 × 4 = 64
√144 = 12, because 12 × 12 = 144          √2 ≈ 1.414
```

#### <font color='#c2410c'>Step Explanation</font>

- **Line 1–2** Each round doubles. 2¹⁰ means ten 2s multiplied together, and it passes a thousand.
- **Line 3** A **power** says how many times to multiply a number by itself. The small raised number is the count.
- **Line 4** A **square root** undoes squaring: it finds the number that, times itself, gives the original. Use the √ key on a phone calculator.

> <font color='green'>**Result**</font> 1,024 people receive it in round 10. Powers grow fast, which is why data sizes and populations reach huge numbers.

### <font color='green'>Extending it: writing a crore without counting zeros</font>

> <font color='purple'>**India has about 1,40,00,00,000 people. How can we write that so no one miscounts the zeros?**</font>

```text
1 lakh   = 1,00,000        = 10⁵
1 crore  = 1,00,00,000     = 10⁷
140 crore = 1,400,000,000  = 1.4 × 10⁹
```

#### <font color='#c2410c'>Step Explanation</font>

- **Line 1–2** A lakh has 5 zeros and a crore has 7, so they are 10⁵ and 10⁷.
- **Line 3** **Scientific notation** writes a number as (a number from 1 to under 10) × 10 to a power. Move the decimal point 9 places left to get 1.4, so the power is 9.

> <font color='green'>**Result**</font> 1.4 × 10⁹ is short, and the power tells you the size at a glance.

> **Brief mention (1 min).** Very small numbers use a negative power: 0.00025 = 2.5 × 10⁻⁴. Skip it if time is short.

> <font color='#b45309'>**Common mistake**</font> Reading 2¹⁰ as 2 × 10 = 20. The raised number is how many times to multiply 2 by itself, not a number to multiply by.

### <font color='green'>Student try</font> `4 min`

Calculate 3⁴ and √81. Then write 36,000,000 (3 crore 60 lakh) in scientific notation.

> <font color="red">**🎯 Instructor Note**</font> This checks the Topic 3 LO: a power, a square root and scientific notation. Solution:

```text
3⁴ = 3 × 3 × 3 × 3 = 81
√81 = 9, because 9 × 9 = 81
36,000,000 = 3.6 × 10⁷
```

> <font color="red">**🎯 Instructor Note**</font> Watch for 36 × 10⁶. It is the same value, but in scientific notation the first number must be between 1 and 10, so it is 3.6 × 10⁷.

### <font color='purple'>Quiz 3 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Which is 5,000,000 written in scientific notation?

**Options:**
- A) 5 × 10⁵
- B) 50 × 10⁵
- C) 5 × 10⁶
- D) 5⁶

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: 5 × 10⁵ is 5,00,000, only 5 lakh.
- **B)** Wrong: the value is right, but 50 is not between 1 and 10, so it isn't scientific notation.
- **C)** Correct: 5,000,000 has six zeros after the 5.
- **D)** Wrong: 5⁶ means 5 multiplied by itself 6 times, which is 15,625.

---

## <font color='blue'>Topic 4: Reading a Straight-Line Graph</font> `12 min`

> **Interpret · Level 2.** Learners must be able to say what the start value and the slope of a line mean in words. They do not need to draw a graph today.

> <font color='purple'>**An auto-rickshaw meter starts at a fixed charge, then adds the same amount for every km. What would that look like on a graph?**</font>

**Predict before working: At 0 km, what does the QuickBite delivery fee start at?**

> <font color="red">**🎯 Instructor Note**</font> Work this on screen yourself; learners only watch. Draw the three points and join them.

```text
QuickBite delivery fee:  fee = 20 + 8 × km

km     0    3    5
fee   20   44   60

Slope from two points:  (60 − 20) ÷ (5 − 0) = 40 ÷ 5 = 8
```

```mermaid
xychart-beta
  title "QuickBite delivery fee = 20 + 8 × km"
  x-axis "Distance (km)" [0, 1, 2, 3, 4, 5]
  y-axis "Fee (₹)" 0 --> 70
  line [20, 28, 36, 44, 52, 60]
```

#### <font color='#c2410c'>Step Explanation</font>

- **Line 1** The rule has the shape y = mx + c, with c = 20 and m = 8.
- **Line 3–4** Three points from the rule. Each is a pair (x, y): distance across, fee up.
- **Line 6** The slope is the change in y divided by the change in x, using any two points on the line.

> <font color='green'>**Result**</font> The line starts at ₹20 at 0 km and climbs ₹8 for every extra km.

### <font color='green'>Say it in two sentences</font>

| Part of y = mx + c | Where you see it on the graph | In the QuickBite rule |
|:--|:--|:--|
| c (intercept) | Where the line crosses the y-axis, at x = 0 | ₹20 fixed charge |
| m (slope) | How much y rises for each 1-step move to the right | ₹8 more per km |

> <font color='green'>**The explanation learners should be able to give**</font> The line starts at ₹20, which is the fee before any distance is added. After that, every extra km adds ₹8, so y goes up by the same amount each time x goes up by 1.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners to explain a new rule in their own words: "A mobile plan costs ₹199 plus ₹2 per extra GB." Expected: it starts at ₹199 and each extra GB adds ₹2. Don't spend longer; this line comes back in later sessions.

> <font color='#b45309'>**Common mistake**</font> Saying "the fee starts at ₹8". The start is c (₹20). The slope (₹8) is what gets added for each km.

### <font color='purple'>Quiz 4 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** For the line y = 15 + 4x, what happens to y when x increases by 1?

**Options:**
- A) y increases by 15
- B) y increases by 4
- C) y increases by 19
- D) y stays the same

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: 15 is the starting value, c, when x is 0.
- **B)** Correct: 4 is the slope, m, the change in y for every 1-step increase in x.
- **C)** Wrong: 19 is the value of y when x = 1, not the change.
- **D)** Wrong: y only stays the same when the slope is 0.

---

## <font color='blue'>Topic 5: Estimate Before You Trust</font> `20 min`

> **Estimate · Level 3.** Every learner rounds, estimates and then judges whether a calculated answer is believable, before they see the exact answer.

> <font color='purple'>**A colleague's spreadsheet says 487 orders at ₹21 each brought in ₹1,02,270. You have 5 seconds. Right or wrong?**</font>

### <font color='green'>Example: round, estimate, compare</font>

**Predict before working: Is ₹1,02,270 roughly right?**

```text
Exact problem:   487 × 21
Round:           500 × 20
Estimate:        ≈ 10,000
Exact answer:    487 × 21 = 10,227
Claimed answer:  1,02,270  → about 10 times too big
```

#### <font color='#c2410c'>Step Explanation</font>

- **Line 2** **Rounding** swaps each number for a nearby easy one: 487 is close to 500 and 21 is close to 20.
- **Line 3** **Estimating** works out the rounded version in your head.
- **Line 4–5** The exact answer is close to the estimate. The claimed answer is ten times bigger, so an extra zero has crept in.

> <font color='green'>**Result**</font> A 5-second estimate catches the error without redoing the sum. Spreadsheets and programs calculate exactly what they're told, including a wrong extra zero.

### <font color='green'>Extending it: a weekend trip budget</font>

> <font color='purple'>**Four friends plan a trip. Which of these numbers can you trust?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask learners to estimate each line first, then work out the exact answer.

```text
Hotel: 4 friends × ₹3,500 each          estimate 4 × 3,500 = 14,000     exact 14,000
Train fare ₹2,400 → ₹2,800: % change    estimate 400 ÷ 2,400 ≈ 1/6 ≈ 17%  exact 16.7%
Fuel: 600 km at 12 km per litre         estimate between 600 ÷ 15 = 40 and 600 ÷ 10 = 60   exact 50 litres
```

> <font color='green'>**Result**</font> Every exact answer sits close to its estimate, so all three can be trusted. The fuel line shows a second habit: when a number is hard to round, bracket it between two easy numbers.

> <font color='#b45309'>**Common mistake**</font> Skipping the estimate and copying a calculated result straight into a report. Extra zeros and unit mix-ups (seconds and minutes, paise and rupees) are common and easy to catch.

### <font color='green'>Student try</font> `6 min`

1. Estimate first, then work out exactly: 198 × 49.
2. A report says 2,000 customers each spent about ₹250 in December, so revenue was ₹50,00,000. Estimate it. Is the claim believable?
3. Another report says QuickBite's average delivery time across 10,000 orders was 312 minutes. Believable or not? Give one reason.

> <font color="red">**🎯 Instructor Note**</font> This checks the Topic 5 LO: learners must write an estimate and a judgement, not only an exact answer. Solution:

```text
1. Estimate 200 × 50 = 10,000; exact 198 × 49 = 9,702 → close, so trust it
2. 2,000 × 250 = 5,00,000 → the ₹50,00,000 claim is 10 times too big
3. Not believable: 312 minutes is over 5 hours for a food delivery.
   Likely a unit mix-up (seconds read as minutes) or bad data.
```

> <font color="red">**🎯 Instructor Note**</font> Part 3 has no calculation at all, and that is the point: sense-checking includes asking whether a number makes sense in the real world.

### <font color='purple'>Quiz 5 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** What is the best quick estimate of 398 × 51?

**Options:**
- A) 2,000
- B) 20,000
- C) 2,00,000
- D) 449

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: this drops a zero. 400 × 50 is 20,000.
- **B)** Correct: round to 400 × 50 = 20,000. The exact answer is 20,298, close to it.
- **C)** Wrong: this adds a zero.
- **D)** Wrong: 449 is 398 + 51. That adds instead of multiplying.

---

## <font color='blue'>Closing: Outcome & Summary</font> `12 min`

Back to the problem: Mr Sharma says +15% then −15% put him back at ₹80,000. We answer it using each topic once.

> <font color='purple'>**1. What did sales actually do? (Topic 1)**</font>

October ₹80,000 grew 15% to ₹92,000. December fell 15% from ₹92,000, which removes ₹13,800, so December is ₹78,200.

> <font color='purple'>**2. What does a typical day look like? (Topic 2)**</font>

84 orders in 6 hours is 14 orders per hour. The average QuickBite delivery is 30 minutes, but one slow delivery pulls it up from 23.75.

> <font color='purple'>**3. How do we read big numbers and lines? (Topics 3 and 4)**</font>

140 crore is 1.4 × 10⁹. The delivery fee line starts at ₹20 and adds ₹8 per km.

> <font color='purple'>**4. Could Mr Sharma have checked in 5 seconds? (Topic 5)**</font>

```text
Estimate:  80,000 × 1.15 ≈ 92,000, then 15% of 92,000 ≈ 14,000
           92,000 − 14,000 ≈ 78,000  → clearly below 80,000
Exact:     80,000 × 1.15 × 0.85 = 78,200
```

#### <font color='#c2410c'>Step Explanation</font>

- **Line 1** Growing by 15% is the same as multiplying by 1.15. Then 15% of the new, bigger value is more than ₹12,000.
- **Line 2** The estimate already shows the shop ends below ₹80,000.
- **Line 3** Falling by 15% is the same as multiplying by 0.85. The exact answer confirms the estimate.

### <font color='green'>Outcome</font>

| Month | Sales (₹) | Change from the month before |
|:--|--:|:-:|
| October | 80,000 | — |
| November | 92,000 | +15% |
| December | 78,200 | −15% |
| **Overall, October → December** | **−1,800** | **−2.25%** |

> <font color='green'>**Therefore,**</font> Mr Sharma is not back where he started. He is ₹1,800 (2.25%) lower, because the 15% fall was taken from a bigger number than the 15% rise. His son is right, and a 5-second estimate was enough to show it.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll next to the Outcome table: the right answer was "No, lower". Ask anyone who chose "Yes" what they would check next time.

### <font color='green'>Summary</font>

| Learning objective | Level | Takeaway |
|:--|:-:|:--|
| Convert fractions, decimals and percentages | 3 | ÷ to get a decimal, × 100 to get a percentage, over 100 to get a fraction |
| Percent of total and percent change | 3 | part ÷ total × 100; (new − old) ÷ **old** × 100 |
| Ratio, proportion and rate | 3 | A : B in the stated order; part ÷ whole; an amount "per" a different unit |
| Average | 3 | Total ÷ count; one extreme value can pull it a long way |
| Powers, square roots, scientific notation | 3 | Repeated multiplication; undo squaring; a × 10ⁿ with a from 1 to under 10 |
| Read a straight-line graph | 2 | In y = mx + c, c is the start and m is the change in y for each step in x |
| Estimate to sanity-check | 3 | Round, estimate, compare; a far-off answer means something went wrong |
| **Practical value** | | Every dashboard number is one of these calculations, and a quick estimate stops a wrong one reaching a report |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
