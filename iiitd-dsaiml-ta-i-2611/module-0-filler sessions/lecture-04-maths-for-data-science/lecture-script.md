# Instructor Reference: Session 2.2 — Maths for Data Science

Duration: 85 min teaching + 2 × 5-min breaks + 25 min final block (Common Mistakes 10 + Recap 15) = 120 min
Domain: Mathematical (no code) | Tools: Pen and paper, phone calculator, Google Sheets (optional for checking) | Prior: How Data and Programming Power Data Science | Next: Tutorial Session 2, then How a Data Scientist Approaches a Problem Statement | Visual load: Medium

**Goal:** Rebuild the everyday maths that data science relies on — number types, percentages, ratios and rates, averages, powers and roots, straight-line graphs and estimation — using one running business example, so beginners can compute and sanity-check numbers with confidence.

**Student profile:** A learner who last did school maths years ago, may feel anxious about numbers, and has just seen a program compute an average and a "minutes per km" rate.

**Key outcome:** Learners compute percentages, percent change, ratios, rates and averages by hand, read a straight-line graph, and use estimation to catch a wrong answer.

| Learning Outcome | Segment |
|---|---|
| Convert values between fractions, decimals and percentages | 1 |
| Compute a percent of total and a percent change between two values | 1 |
| Compute a ratio, a proportion and a rate from given quantities | 2 |
| Compute a simple average as total divided by count | 2 |
| Compute powers and square roots, and express large numbers in scientific notation | 3 |
| Interpret a straight-line graph by reading how y changes as x increases | 4 |
| Estimate an approximate answer to judge whether a calculated result is plausible | 5 |

| Block | Minutes | Running total |
|---|---|---|
| Segment 1 — Number types, conversions and percentages | 17 | 17 |
| Segment 2 — Ratios, proportions, rates and averages | 17 | 34 |
| Break 1 | 5 | 39 |
| Segment 3 — Powers, square roots and scientific notation | 17 | 56 |
| Segment 4 — Plotting points and reading a straight line | 17 | 73 |
| Break 2 | 5 | 78 |
| Segment 5 — Rounding and estimating to sanity-check | 17 | 95 |
| Segment 6 — Common Mistakes | 10 | 105 |
| Segment 7 — Session Recap and Quiz | 15 | 120 |

Running example: **Sharma General Store**, an invented kirana shop, and **QuickBite** deliveries from last session.

---

## SEGMENT 1 — Number Types, Conversions and Percentages `(17 min)`

**Hook-in** `(30 sec)`
"A shop's sales go up 15% one month and down 15% the next. Is the shop back where it started? Hold your answer — we'll check it in ten minutes."

**Concept** `(5 min)`
A pizza cut into 4 slices: eat 3 and you've eaten 3/4 of it, 0.75 of it, or 75% of it — three ways to say the same amount.

**Integers are whole numbers (3, −5, 120); decimals have a fractional part after the point (0.75, 2.5); fractions write a part over a whole (3/4). A percentage is a fraction out of 100 (75% = 75/100 = 0.75).**

- Fraction → decimal: divide top by bottom (3 ÷ 4 = 0.75).
- Decimal → percentage: multiply by 100 (0.75 → 75%).
- Percentage → fraction: put over 100 and simplify (45% = 45/100 = 9/20).
- **Percent of total** = part ÷ total × 100.
- **Percent change** = (new − old) ÷ old × 100.

Why it matters: almost every business report speaks in percentages — share of sales, growth, drop, conversion rate.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  F["Fraction<br/>3/4"] -- "divide 3 ÷ 4" --> D["Decimal<br/>0.75"]
  D -- "× 100" --> P["Percentage<br/>75%"]
  P -- "÷ 100, simplify" --> F
```

> **Say while pointing:** "Start anywhere on this triangle — divide, multiply by 100 or put over 100, and you can reach the other two forms."

**Implementation / Demonstration** `(6 min)`
Worked example 1 — conversions: 3/4 → 0.75 → 75%; 0.125 → 1/8; 45% → 9/20.

Worked example 2 — Sharma General Store's monthly sales by category:

| Category | Sales (₹) | Percent of total |
|---|---|---|
| Groceries | 42,000 | 42,000 ÷ 80,000 × 100 = 52.5% |
| Snacks | 18,000 | 22.5% |
| Beverages | 12,000 | 15.0% |
| Personal care | 8,000 | 10.0% |
| **Total** | **80,000** | **100%** |

Worked example 3 — percent change: sales were ₹80,000 in October and ₹92,000 in November, then ₹78,200 in December.

Expected:
```
Conversions: 3/4 = 0.75 = 75%; 0.125 = 1/8; 45% = 9/20.
Percent of total: 52.5%, 22.5%, 15.0%, 10.0% (adds to 100%).
Oct → Nov: (92,000 − 80,000) ÷ 80,000 × 100 = +15%.
Nov → Dec: (78,200 − 92,000) ÷ 92,000 × 100 = −15%.
Hook answer: 80,000 × 1.15 × 0.85 = 78,200 — NOT back to 80,000, because the −15% is taken from a bigger number.
```

**Key point**
**Percent of total = part ÷ total × 100; percent change = (new − old) ÷ old × 100 — and always ask "percent of what?".**

**Room check** `(30 sec)`
> **Ask:** "A ₹500 kurta is on sale for ₹400. What's the percent change in price?"
> **Answer:** (400 − 500) ÷ 500 × 100 = −20% (a 20% discount).

**Student try** `(3 min)`
A class has 24 students; 18 submitted the assignment. What fraction, decimal and percentage submitted? Post all three.
Success: 18/24 = 3/4 = 0.75 = 75%.

---

## SEGMENT 2 — Ratios, Proportions, Rates and Averages `(17 min)`

**Hook-in** `(30 sec)`
"Last session the demo said 'about 4.7 extra minutes per km' and 'average delivery time 27.5 minutes'. Both are simple divisions. Let's own them."

**Concept** `(5 min)`
A chai recipe: 2 cups milk to 1 cup water. Double the batch, keep the same ratio — 4 to 2. That's a ratio and a proportion in one kitchen.

- **A ratio compares two quantities** (milk : water = 2 : 1). Simplify by dividing both by the same number: 36 : 24 = 3 : 2.
- **A proportion is a part divided by the whole** (as a decimal or fraction): 24 out of 60 = 0.4.
- **A rate compares two different units** — "per": 150 km in 2.5 hours = 60 km per hour.
- **An average (mean) is the total divided by the count.**

Why it matters: rates and averages are the most common numbers in any dashboard — orders per hour, revenue per customer, average rating.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart TB
  R["Ratio<br/>A : B<br/>36 : 24 = 3 : 2"]
  P["Proportion<br/>part ÷ whole<br/>24 ÷ 60 = 0.4"]
  RT["Rate<br/>amount ÷ time (or unit)<br/>84 orders ÷ 6 h = 14/h"]
  AV["Average<br/>total ÷ count<br/>150 ÷ 5 = 30"]
```

> **Say while pointing:** "Four boxes, one move each — every one of them is a division; what changes is what you divide by what."

**Implementation / Demonstration** `(6 min)`
Worked examples, solved live:

1. Ratio: the store sold 36 packets of chips and 24 packets of biscuits. Ratio chips : biscuits?
2. Proportion: 24 of 60 customers paid by cash. Proportion paying cash?
3. Rate: a rider covered 150 km in 2.5 hours; the store took 84 orders in 6 hours.
4. Average: five QuickBite delivery times were 18, 22, 25, 30 and 55 minutes.

Expected:
```
1. 36 : 24 → divide both by 12 → 3 : 2 (chips sell 1.5 times as much as biscuits).
2. 24 ÷ 60 = 0.4 = 40% paid by cash.
3. 150 ÷ 2.5 = 60 km per hour; 84 ÷ 6 = 14 orders per hour.
4. Total = 18 + 22 + 25 + 30 + 55 = 150; count = 5; average = 150 ÷ 5 = 30 minutes.
   Without the unusual 55: 95 ÷ 4 = 23.75 minutes — one extreme value pulls the average up.
```

**Key point**
**Ratio compares, proportion is part of a whole, rate is "per", average is total ÷ count — and one extreme value can pull an average a long way.**

**Room check** `(30 sec)`
> **Ask:** "Average monthly salary in a 5-person team is ₹40,000. What's the total monthly salary bill?"
> **Answer:** Average × count = 40,000 × 5 = ₹2,00,000.

**Student try** `(3 min)`
Your phone shows 8,400 steps walked in 70 minutes. Compute steps per minute. Then: if 3 friends walked 6,000, 9,000 and 12,000 steps, what's their average?
Success: 8,400 ÷ 70 = 120 steps per minute; (6,000 + 9,000 + 12,000) ÷ 3 = 9,000 steps.

---

## Break 1 `(5 min)`

Re-entry hook: "Everything so far was adding, subtracting and dividing. After the break: what happens when numbers grow very fast — and how data scientists write a crore without counting zeros."

---

## SEGMENT 3 — Powers, Square Roots and Scientific Notation `(17 min)`

**Hook-in** `(30 sec)`
"A WhatsApp forward goes to 2 people, each sends it to 2 more, and so on. After 10 rounds, how many people get it in that round? Guess before we compute."

**Concept** `(5 min)`
Folding a sheet of paper: each fold doubles the layers — 2, 4, 8, 16. Repeated multiplication grows fast, and powers are the short way to write it.

- **A power means multiplying a number by itself a given number of times:** 2¹⁰ = 2 × 2 × … (10 times) = 1,024. 5² = 25, 4³ = 64.
- **A square root is the number that, multiplied by itself, gives the original:** √144 = 12 because 12 × 12 = 144. √2 ≈ 1.414.
- **Scientific notation writes a number as (a number between 1 and 10) × 10 to a power:** 1,400,000,000 = 1.4 × 10⁹; 0.00025 = 2.5 × 10⁻⁴.

Indian units: 1 lakh = 10⁵; 1 crore = 10⁷; 10 lakh (1 million) = 10⁶.

Why it matters: data sizes, populations and probabilities are huge or tiny; powers and scientific notation keep them readable. Square roots appear later in measures of spread and distance.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  A["2"] -- "×2" --> B["4"] -- "×2" --> C["8"] -- "×2" --> D["16"] -- "… 10 times" --> E["2¹⁰ = 1,024"]
```

> **Say while pointing:** "Each arrow doubles — four doublings already give 16, and ten give over a thousand. That's why powers grow so fast."

**Implementation / Demonstration** `(6 min)`
Worked examples:

1. Hook answer: 2¹⁰.
2. 10⁶ written out; 1 crore as a power of 10.
3. √144 and √2 (calculator).
4. India's population ≈ 1,40,00,00,000 → scientific notation.
5. A tiny probability, 0.00025 → scientific notation.

Expected:
```
1. 2¹⁰ = 1,024 people in round 10.
2. 10⁶ = 1,000,000 (10 lakh); 1 crore = 10,000,000 = 10⁷.
3. √144 = 12 (12 × 12 = 144); √2 ≈ 1.414.
4. 1,400,000,000 = 1.4 × 10⁹.
5. 0.00025 = 2.5 × 10⁻⁴.
```

**Key point**
**A power is repeated multiplication, a square root undoes squaring, and scientific notation writes huge or tiny numbers as a × 10ⁿ.**

**Room check** `(30 sec)`
> **Ask:** "Your phone storage shows 1.2 × 10¹¹ bytes. Is that more or less than 1 lakh crore bytes? (1 lakh crore = 10⁵ × 10⁷ = 10¹².)"
> **Answer:** Less — 10¹¹ is one-tenth of 10¹², so 1.2 × 10¹¹ is 0.12 × 10¹².

**Student try** `(3 min)`
Compute 5², 4³ and √81. Then write 36,000,000 in scientific notation. Post your answers.
Success: 25, 64, 9 and 3.6 × 10⁷.

---

## SEGMENT 4 — Plotting Points and Reading a Straight-Line Graph `(17 min)`

**Hook-in** `(30 sec)`
"Last session's chart showed delivery time rising with distance. Today we'll read a chart like that properly — and find its rule from just two points."

**Concept** `(4 min)`
An auto-rickshaw meter: it starts at a fixed charge the moment you sit down, then adds the same amount for every km. Draw it and you get a straight line.

**A point (x, y) marks one pair of values on a graph: x across, y up. A straight-line graph follows y = mx + c, where c is the starting value (where the line crosses the y-axis, at x = 0) and m is the slope — how much y changes for every 1-unit increase in x.**

Why it matters: "how much does y change when x goes up by 1?" is one of the most common questions in data science — minutes per km, sales per ad rupee, price per square foot.

**Visual** `(visual only, no extra time)`

```mermaid
xychart-beta
  title "QuickBite delivery fee = 20 + 8 × km"
  x-axis "Distance (km)" [0, 1, 2, 3, 4, 5]
  y-axis "Fee (₹)" 0 --> 70
  line [20, 28, 36, 44, 52, 60]
```

> **Say while pointing:** "The line starts at ₹20 at zero km — that's c — and climbs ₹8 for every km to the right — that's m."

**Implementation / Demonstration** `(7 min)`
Worked example — QuickBite charges a delivery fee of **fee = 20 + 8 × km**.

1. Make a table of points for 0, 3 and 5 km and plot them.
2. Read c and m from the rule.
3. Reverse it: given only two points, (0, 20) and (5, 60), find the slope.
4. Interpret in words.

Expected:
```
Points: (0, 20), (3, 44), (5, 60).
c = 20 → the fee at 0 km (fixed charge); m = 8 → ₹8 more per extra km.
Slope from two points: (60 − 20) ÷ (5 − 0) = 40 ÷ 5 = 8.
In words: "Every extra km adds ₹8 to the fee, starting from ₹20."
```

**Key point**
**In y = mx + c, c is where the line starts and m is how much y rises for each 1-unit step in x; slope = change in y ÷ change in x.**

**Room check** `(30 sec)`
> **Ask:** "A mobile plan costs ₹199 plus ₹2 per extra GB. In y = mx + c, what are m and c?"
> **Answer:** m = 2 (₹ per GB), c = 199 (fixed charge).

**Student try** `(4 min)`
A cab fare is ₹50 + ₹12 per km. Compute the fare for 0, 4 and 10 km, and state the slope in words.
Success: ₹50, ₹98, ₹170; "Each extra km adds ₹12."

---

## Break 2 `(5 min)`

Re-entry hook: "You now have the tools to calculate. After the break: the habit that stops data scientists from presenting a wrong number in a meeting — estimating before you trust."

---

## SEGMENT 5 — Rounding and Estimating to Sanity-Check Results `(17 min)`

**Hook-in** `(30 sec)`
"A colleague's spreadsheet says 487 orders at ₹21 each brought in ₹1,02,270. You have 5 seconds. Right or wrong?"

**Concept** `(4 min)`
Before paying at a supermarket, you roughly add the trolley in your head: "About ₹1,500." If the bill says ₹15,000, you know something's wrong without checking each item.

**Rounding replaces a number with a nearby simpler one (487 → 500; 21 → 20). Estimating uses rounded numbers to get a quick approximate answer that tells you if a calculated result is plausible.**

Why it matters: programs compute exactly what they're told — including mistakes like an extra zero or a wrong column. A 5-second estimate catches errors that would otherwise reach a report.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  A["Exact problem<br/>487 × 21"] --> B["Round<br/>500 × 20"]
  B --> C["Estimate<br/>≈ 10,000"]
  C --> D{"Is the computed<br/>answer close?"}
  D -- Yes --> E["Trust it"]
  D -- No --> F["Find the error"]
```

> **Say while pointing:** "Round, estimate, compare — if the answer on the right is far from your estimate, stop and find the error."

**Implementation / Demonstration** `(7 min)`
Worked example — the hook, then a full trip budget.

Part A: 487 × 21. Estimate 500 × 20 = 10,000. Exact = 10,227. The colleague's ₹1,02,270 is ten times too big — an extra zero.

Part B: 4 friends plan a weekend trip.

| Check | Calculation |
|---|---|
| Hotel: 4 friends × ₹3,500 each | 4 × 3,500 |
| Per person if one total of ₹14,000 is split equally | 14,000 ÷ 4 |
| Train fare rose from ₹2,400 to ₹2,800 — percent change | (2,800 − 2,400) ÷ 2,400 × 100 |
| Fuel: 600 km at 12 km per litre — litres needed | 600 ÷ 12 |

Have learners estimate first, then compute.

Expected:
```
A: estimate ≈ 10,000; exact 487 × 21 = 10,227; ₹1,02,270 is wrong (×10 error).
B: 4 × 3,500 = 14,000; 14,000 ÷ 4 = 3,500; (2,800 − 2,400) ÷ 2,400 × 100 ≈ 16.7%; 600 ÷ 12 = 50 litres.
Estimates: 400 ÷ 2,400 is about 1/6 ≈ 17% ✓; 600 ÷ 12 is between 600 ÷ 10 = 60 and 600 ÷ 15 = 40 ✓.
```

**Key point**
**Before trusting any number, round and estimate; if the result is far from your estimate, something went wrong.**

**Room check** `(30 sec)`
> **Ask:** "A report says the average delivery time across 10,000 orders is 312 minutes. Plausible?"
> **Answer:** No — over 5 hours for food delivery is not believable; probably a unit mix-up (seconds vs minutes) or bad data.

**Student try** `(3 min)`
Estimate first, then compute: 198 × 49. Then judge: a shop says 2,000 customers each spent about ₹250, so revenue was ₹50,00,000. Right?
Success: Estimate 200 × 50 = 10,000; exact 9,702. Revenue: 2,000 × 250 = 5,00,000 — the ₹50,00,000 claim is 10 times too big.

---

## SEGMENT 6 — Common Mistakes `(10 min)`

### Mistake 1: Assuming +X% and −X% cancel out

**Wrong:** "Up 15%, down 15% — back to ₹80,000."
**Right:** 80,000 × 1.15 × 0.85 = 78,200.
**Why it matters:** The second change is taken from a different base.

### Mistake 2: Dividing by the new value in percent change

**Wrong:** (92,000 − 80,000) ÷ 92,000 = 13%.
**Right:** Divide by the **old** value: ÷ 80,000 = 15%.
**Why it matters:** The base must be the starting value.

### Mistake 3: Trusting an average blindly (live room check)

> **Ask:** "Four deliveries took 20 minutes and one took 120. The average is 40. Is '40 minutes' a fair picture of a typical delivery?"
> **Answer:** No — one extreme value pulled the average up; most deliveries took 20.

### Mistake 4: Mixing up ratio order

**Wrong:** Writing biscuits : chips = 3 : 2 when chips were 36 and biscuits 24.
**Right:** chips : biscuits = 3 : 2, or biscuits : chips = 2 : 3.
**Why it matters:** The order changes the meaning.

### Mistake 5: Reading slope as the starting value

**Wrong:** "In fee = 20 + 8 × km, the fee starts at ₹8."
**Right:** It starts at ₹20 (c); ₹8 is added per km (m).
**Why it matters:** Mixing them up gives wrong predictions.

### Mistake 6: Skipping the estimate

**Wrong:** Copying a computed result straight into a report.
**Right:** Round, estimate, compare first.
**Why it matters:** Extra zeros and unit errors are common and easy to catch.

---

## SEGMENT 7 — Session Recap `(15 min)`

| Learning Outcome | What to Remember |
|---|---|
| Convert fractions, decimals, percentages | ÷ to decimal, × 100 to percent, over 100 to fraction. |
| Percent of total and percent change | part ÷ total × 100; (new − old) ÷ old × 100. |
| Ratio, proportion, rate | Compare A : B; part ÷ whole; amount "per" unit. |
| Average | Total ÷ count — watch extreme values. |
| Powers, roots, scientific notation | Repeated multiplication; undo squaring; a × 10ⁿ. |
| Read a straight line | y = mx + c: c = start, m = change per 1 unit of x. |
| Estimate to sanity-check | Round, estimate, compare. |

**10-Question Recap Quiz** (Zoom poll or cold-call; answers in Appendix)

1. Write 3/5 as a decimal and a percentage.
2. Groceries sold ₹42,000 out of ₹80,000. Percent of total?
3. Sales went from ₹50,000 to ₹60,000. Percent change?
4. Simplify the ratio 20 : 30.
5. 120 km in 3 hours. What is the rate?
6. Average of 10, 20, 30 and 40?
7. What is 3⁴?
8. Write 5,000,000 in scientific notation.
9. In y = 15 + 4x, how much does y change when x increases by 1?
10. Quick estimate of 398 × 51?

**Path forward:**
**Tutorial Session 2**, then **How a Data Scientist Approaches a Problem Statement** — You now have the data, the programming ideas and the maths. Next, we learn how to start a real project: read a messy business problem, ask the right clarifying questions, define success and plan the steps before touching any data.

---

## SECTION 11: Instructor Companion Appendix

### Instructor Notes
- Many learners carry maths anxiety. Normalise calculators: "Data scientists use calculators and code all day — what matters is knowing *which* calculation to do."
- Write every step on screen; never jump from question to answer.
- The xychart in Segment 4 renders in most Mermaid viewers; if it doesn't, draw the three points on a quick Google Sheets line chart.
- Common Q: "Is average the same as mean?" Yes, in this course "average" means the mean (total ÷ count).
- Common Q: "Why does percent change divide by the old value?" Because the change is measured from where you started.

### Materials Checklist
- [ ] Slides with the store sales table, delivery times and trip budget
- [ ] A Google Sheet with the delivery-fee table ready to chart (backup for the visual)
- [ ] Zoom poll for the 10-question quiz

### Timing Contingencies
- If running short: in Segment 3, skip the negative-power example (0.00025).
- If ahead: in Segment 2, enter the five delivery times in Google Sheets and show `=AVERAGE()` matching the hand result of 30.

### Answer Key
- Room checks: S1 −20%; S2 ₹2,00,000; S3 less; S4 m = 2, c = 199; S5 not plausible.
- Quiz: 1. 0.6 and 60%. 2. 52.5%. 3. +20%. 4. 2 : 3. 5. 40 km per hour. 6. 25. 7. 81. 8. 5 × 10⁶. 9. It increases by 4. 10. 400 × 50 = 20,000 (exact 20,298).

### Glossary
| Term | Meaning |
|---|---|
| Integer / Decimal / Fraction | Whole number / number with a point / part over whole |
| Percentage | A fraction out of 100 |
| Percent change | (new − old) ÷ old × 100 |
| Ratio | A comparison of two quantities, A : B |
| Proportion | Part ÷ whole |
| Rate | An amount per unit (per hour, per km) |
| Average (mean) | Total ÷ count |
| Power | Repeated multiplication, e.g. 2¹⁰ |
| Square root | The number that squared gives the original |
| Scientific notation | a × 10ⁿ with a between 1 and 10 |
| Slope (m) | Change in y for each 1-unit increase in x |
| Intercept (c) | Value of y when x = 0 |
| Estimate | A quick approximate answer from rounded numbers |
