# <font color='#1d4ed8'>Lecture Script: The Mathematics Behind Learning — Lines, Curves & Errors</font>

---

## <font color='blue'>Agenda</font>

The lecture runs as four topics. Each topic ends with a quiz.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | A line from two points | Construct the equation of a straight line from two given points | 25 |
| 2 | Measuring how wrong a line is | Construct the squared-error loss as a function of the model parameters<br>Explain least squares as choosing the line that minimises summed squared residuals | 30 |
| 3 | Reading the slope of the loss curve | Interpret a derivative as the slope of the tangent at a point | 30 |
| 4 | Walking downhill to the best line | Describe gradient descent as repeated steps against the slope until the loss stops falling | 25 |
| — | Closing: Outcome & Summary | | 10 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: this masterclass explains the mathematics behind the regression fitted in the previous session — reuse its own numbers throughout rather than a fresh example. Spend real time on Topic 3; the tangent-as-slope idea is the hinge the rest of the lecture turns on.

---

## <font color='blue'>Scenario</font>

In the last session, `LinearRegression().fit(X, y)` instantly returned a slope of 1.51 and an intercept of 13.69 for the Patna delivery-time data. Today we open that black box.

| What the last session showed | What this masterclass explains |
|:--|:--|
| scikit-learn finds the "best" line in a fraction of a second | What "best" means, and how a computer actually finds it |

> <font color="red">**🎯 Instructor Note**</font> Same invented 120-order dataset as the Industry Mentor session (`data/patna_delivery_times.csv`); no new data today, only the mathematics behind the fit already shown.

---

## <font color='blue'>Problem Statement</font>

Two mentors each pick two orders from the list and draw a line through them by hand. Their two lines disagree — one says a 12 km order takes 32 minutes, the other says 38. Both "look reasonable" on the chart. Meanwhile, scikit-learn returned one specific line, with no picking involved at all.

> <font color='purple'>**What makes one line "the best" line, and how does a computer find it without ever trying every possible line?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "If two people each draw a line through two different points, can both lines be equally valid?" Give learners 30 seconds to respond in chat. Reveal the answer in the Closing.

---

## <font color='blue'>What We Will Use</font>

| Term | Meaning | In our line |
|:--|:--|:--|
| **Slope** $m$ (or $b_1$) | Rise over run between two points | minutes per km |
| **Intercept** $c$ (or $b_0$) | Where the line crosses zero distance | minutes |
| **Residual** | Actual minus predicted, for one order | minutes |
| **Squared-error loss** $L$ | Sum of every residual, squared | minutes squared |
| **Least squares** | The rule: pick the $(b_0, b_1)$ that makes $L$ smallest | the fitted line |
| **Derivative** $\frac{dL}{db_1}$ | The slope of the loss curve itself at one point | tells us uphill or downhill |
| **Gradient descent** | Repeatedly step against that slope until it reaches 0 | how `fit()` finds the minimum |

The line through two points, and the loss it is judged by:

$$\boxed{m = \frac{y_2 - y_1}{x_2 - x_1}, \qquad c = y_1 - m x_1}$$

$$\boxed{L(b_0, b_1) = \sum_{i=1}^{n} \left(y_i - (b_0 + b_1 x_i)\right)^2}$$

> <font color='#b45309'>**Watch out for**</font>
> - A line through any two points fits those two orders exactly, but says nothing about the other 118.
> - Squaring a residual before summing makes every miss positive and makes large misses count far more than small ones.
> - A derivative of 0 means flat, not necessarily a minimum — but for this bowl-shaped loss, flat only happens at the one minimum.
> - Gradient descent needs a step size: too large and it overshoots; too small and it takes many more steps than needed.

---

## <font color='blue'>How: Walking Through the Mathematics of the Fitted Line</font>

```mermaid
flowchart LR
    A["Topic 1<br>A line from two points"] --> B["Topic 2<br>Measuring how wrong a line is"]
    B --> C["Topic 3<br>Reading the slope of the loss curve"]
    C --> D["Topic 4<br>Walking downhill to the best line"]
    D --> E["Closing<br>Why 1.51 and 13.69?"]
    style A fill:#dbeafe,stroke:#2563eb
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#fef3c7,stroke:#d97706
    style D fill:#ede9fe,stroke:#7c3aed
    style E fill:#fee2e2,stroke:#dc2626
```

---

## <font color='blue'>Topic 1: A Line from Two Points</font> `25 min`

> <font color='purple'>**Any two points determine exactly one straight line. So why don't both mentors' lines agree?**</font>

### <font color='green'>Example: build a line from two real orders</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: a valid line, but one that does not match the least-squares slope of 1.51 from last session.

```python
import pandas as pd

df = pd.read_csv("data/patna_delivery_times.csv")
x1, y1 = df["distance_km"].iloc[0], df["delivery_time_min"].iloc[0]
x2, y2 = df["distance_km"].iloc[1], df["delivery_time_min"].iloc[1]
m = (y2 - y1) / (x2 - x1)
c = y1 - m * x1
print(x1, y1, x2, y2, "->", round(m, 4), round(c, 4))
```

**Output**

```
0.8 16.0 16.0 44.0 -> 1.8421 14.5263
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Loads pandas.
- **Line 3** Reads the delivery-time file.
- **Line 4–5** Takes the distance and delivery time of the first two orders.
- **Line 6** Applies $m = \frac{y_2-y_1}{x_2-x_1}$.
- **Line 7** Applies $c = y_1 - m x_1$.
- **Line 8** Prints both points and the resulting line.

> <font color='green'>**Result**</font> The line through these two specific orders is $\hat{y} = 14.53 + 1.84x$, close to but not the same as last session's fitted line, $\hat{y} = 13.69 + 1.51x$.

### <font color='green'>Extending it: this line fits its two points perfectly, and nothing else</font>

> <font color='purple'>**How well does the 2-point line explain all 120 orders, compared with the least-squares line?**</font>

```python
x, y = df["distance_km"], df["delivery_time_min"]
sse_2pt = ((y - (c + m * x)) ** 2).sum()
sse_ls = ((y - (13.6912 + 1.5149 * x)) ** 2).sum()
print(round(sse_2pt, 1), round(sse_ls, 1))
```

**Output**

```
5748.8 1842.8
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Names the full distance and delivery-time columns.
- **Line 2** Sums the squared miss of the 2-point line across all 120 orders.
- **Line 3** Does the same for last session's least-squares line.
- **Line 4** Prints both totals.

<p align="center"><img src="images/01_two_lines.png" alt="Scatter plot of 120 Patna orders with two lines drawn: a red line through only two chosen orders, and a blue least-squares line, the red line visibly tilted away from most points" width="900"></p>

> <font color='green'>**Result**</font> The 2-point line fits its own two orders with 0 error, but misses the other 118 so badly that its total squared error (5,748.8) is more than 3 times the least-squares line's (1,842.8). Picking 2 points is not a plan; it is luck.

### <font color='purple'>Quiz 1</font>

**Question:** Why can two different mentors, each picking two orders, get two different "valid" lines?

**Options:**
- A) One of the two mentors made an arithmetic mistake
- B) A line through 2 points fits only those 2 points exactly, and different point pairs give different lines
- C) Only one line can ever pass through any 2 points
- D) The dataset has no consistent pattern at all

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: both computations can be arithmetically correct and still disagree, because they start from different points.
- **B)** Correct: exactly one line passes through a given pair of points, but a different pair gives a different line — neither considers the other 118 orders.
- **C)** Wrong: that is true for one fixed pair, but each mentor chose a different pair.
- **D)** Wrong: Topic 1's chart shows a real pattern; the issue is which 2 points were used to summarise it, not whether a pattern exists.

---

## <font color='blue'>Topic 2: Measuring How Wrong a Line Is</font> `30 min`

> <font color='purple'>**Instead of picking 2 points, can we score every possible line and let the score decide?**</font>

### <font color='green'>Example: the squared-error loss for several candidate slopes</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the loss falls as the slope approaches 1.51, then rises again past it.

```python
b0 = 13.6912
for b1 in [0.5, 1.0, 1.2, 1.5149, 1.8, 2.0]:
    L = ((y - (b0 + b1 * x)) ** 2).sum()
    print(b1, round(L, 1))
```

**Output**

```
0.5 29802.0
1.0 9039.8
1.2 4534.8
1.5149 1842.8
1.8 4048.5
2.0 8229.2
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Fixes the intercept at last session's fitted value.
- **Line 2** Tries 6 candidate slopes.
- **Line 3** Computes $L(b_1) = \sum (y_i - (b_0 + b_1 x_i))^2$ for each.
- **Line 4** Prints the slope and its loss.

> <font color='green'>**Result**</font> The loss falls sharply toward $b_1 = 1.5149$ and rises again on both sides of it — a bowl shape with one lowest point, not a flat line that keeps falling forever.

### <font color='green'>Extending it: least squares is the rule that reads this bowl's bottom</font>

> <font color='purple'>**If every line gets a loss score, what does "the best line" formally mean?**</font>

> <font color="red">**🎯 Instructor Note**</font> This is the definition to say aloud: least squares picks the parameters that make the squared-error loss as small as possible, across all orders at once, not just 2.

$$\boxed{(b_0^{*}, b_1^{*}) = \underset{b_0, b_1}{\arg\min}\; L(b_0, b_1)}$$

> <font color='green'>**Result**</font> "Least squares" is not a separate trick from the loss function — it is simply the name for finding the bottom of this exact bowl. Topics 3 and 4 show how that bottom is found without checking every slope by hand.

### <font color='purple'>Quiz 2</font>

**Question:** Why square each residual before summing, instead of just adding the raw residuals?

**Options:**
- A) Squaring is only done to make the numbers look bigger
- B) Raw residuals above and below the line would cancel out, hiding how wrong the line really is
- C) Squaring guarantees the loss is always exactly 0
- D) Squared residuals are easier to type in code

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: the size of the number is not the goal; cancellation is the real problem being solved.
- **B)** Correct: a residual of +5 and one of -5 would sum to 0 if left unsquared, even though both are real misses; squaring makes every miss count as positive.
- **C)** Wrong: the loss is 0 only for a perfect fit; squaring does not force that.
- **D)** Wrong: this is a mathematical requirement for the loss to behave sensibly, not a coding convenience.

---

## <font color='blue'>Topic 3: Reading the Slope of the Loss Curve</font> `30 min`

> <font color='purple'>**The bowl has one bottom. How do we find it without checking every slope one at a time, as Topic 2 just did by hand?**</font>

### <font color='green'>Example: the derivative tells us which way is downhill</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Ask learners whether the derivative should be positive or negative to the left of the minimum. Expected: negative (the curve is still falling).

```python
def dL_db1(b1, h=1e-4):
    f = lambda v: ((y - (b0 + v * x)) ** 2).sum()
    return (f(b1 + h) - f(b1 - h)) / (2 * h)

for b1 in [0.5, 1.0, 1.5149, 2.0]:
    print(b1, round(dL_db1(b1), 1))
```

**Output**

```
0.5 -55095.8
1.0 -27953.2
1.5149 -1.7
2.0 26332.0
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1–2** Computes the derivative numerically: the loss's slope at `b1`, by nudging it slightly in both directions.
- **Line 4–5** Checks the derivative at 4 slopes and prints each.

$$\boxed{\frac{dL}{db_1}\bigg|_{b_1} = \lim_{h \to 0} \frac{L(b_1+h) - L(b_1-h)}{2h}}$$

> <font color='green'>**Result**</font> At 0.5 and 1.0 the derivative is a large negative number: the loss curve is still falling steeply, so there is further to go. At 1.5149 the derivative is essentially 0. At 2.0 it has flipped positive: the curve is now rising. The derivative is the slope of the tangent line touching the curve at that one point.

<p align="center"><img src="images/02_loss_curve_descent.png" alt="The SSE loss curve plotted against slope b1, bowl-shaped, with its minimum marked at b1 = 1.51" width="900"></p>

### <font color='green'>Extending it: a derivative of 0 is the signal to stop</font>

> <font color='purple'>**What does a derivative of exactly 0 mean for this particular bowl-shaped curve?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask: "Could the curve still be going somewhere interesting if the tangent is flat?" Give learners 30 seconds to respond in chat. Expected: not for this shape — flat here means the minimum.

#### <font color='#c2410c'>Logic Explanation</font>

- A tangent line's slope is 0 exactly where the curve stops falling and has not yet started rising: the flat bottom of the bowl.
- For this particular loss (a sum of squares in one slope), there is exactly one such flat point, and it is the minimum, not a false flat spot.
- That flat point is at $b_1 \approx 1.5149$, matching the slope scikit-learn returned last session.

> <font color='green'>**Result**</font> The derivative is the tool that tells gradient descent, step by step, which way is downhill and when to stop — which Topic 4 now builds.

### <font color='purple'>Quiz 3</font>

**Question:** At $b_1 = 1.0$ the derivative of the loss is -27,953.2. What does the negative sign tell us?

**Options:**
- A) The loss itself is negative at this point
- B) The loss curve is still falling as $b_1$ increases, so the minimum lies at a larger $b_1$
- C) $b_1 = 1.0$ is already the minimum
- D) The calculation must be wrong, since a loss can never have a negative derivative

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: the loss itself (9,039.8) is positive; the derivative is a separate quantity describing its slope.
- **B)** Correct: a negative derivative means the curve is sloping downward as $b_1$ grows, so increasing $b_1$ further reduces the loss — exactly what happens on the way to 1.5149.
- **C)** Wrong: the minimum is where the derivative is 0, not strongly negative.
- **D)** Wrong: a negative derivative is completely normal on the falling side of any bowl-shaped curve.

---

## <font color='blue'>Topic 4: Walking Downhill to the Best Line</font> `25 min`

> <font color='purple'>**We can now tell downhill from uphill at any point. Can we use that, repeatedly, to walk to the bottom?**</font>

### <font color='green'>Example: gradient descent, one step at a time</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: starting from b1 = 0, each step moves closer to 1.5149, with the fastest progress in the first few steps.

```python
def grad(b1):
    resid = y - (b0 + b1 * x)
    return -2 * (resid * x).sum()

for b1 in [0.5, 1.0, 1.5149, 2.0]:
    print(b1, round(grad(b1), 1))
```

**Output**

```
0.5 -55095.8
1.0 -27953.2
1.5149 -1.7
2.0 26332.0
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1–3** Defines the exact gradient — the same derivative Topic 3 found numerically, now as a direct formula.
- **Line 5–6** Checks it at the same 4 slopes as Topic 3 and prints each: the values match, confirming both methods agree.

#### <font color='#c2410c'>Logic Explanation</font>

- Gradient descent's rule: $b_1 \leftarrow b_1 - \text{lr} \times \text{gradient}$ — step a little in the *opposite* direction of the slope, so a positive slope means stepping left and a negative slope means stepping right, always moving downhill.
- `lr` (the learning rate) controls how big each step is.

### <font color='green'>Extending it: running the steps and watching it converge</font>

```python
b1, lr = 0.0, 0.0005 / len(x)
path = [(0, round(b1, 4))]
for i in range(1, 21):
    g = grad(b1)
    b1 = b1 - lr * g
    if i in (1, 2, 3, 5, 10, 20):
        path.append((i, round(b1, 4)))
print(path)
```

**Output**

```
[(0, 0.0), (1, 0.3427), (2, 0.6078), (3, 0.813), (5, 1.0946), (10, 1.3983), (20, 1.506)]
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Starts the slope guess at 0; the step size is scaled down by the number of orders, so one big SSE gradient still takes sensible-sized steps.
- **Line 2** Records the starting point.
- **Line 3–6** Repeats: compute the gradient, step against it, and record progress at a few checkpoints.
- **Line 7** Prints the recorded path.

<p align="center"><img src="images/02_loss_curve_descent.png" alt="Gradient descent path plotted on the loss curve: red dots starting at b1=0 with high loss and converging toward the minimum at b1=1.51 after 20 steps" width="900"></p>

> <font color='green'>**Result**</font> After just 20 steps, $b_1$ moved from 0.0 to 1.506 — within 0.01 of the true least-squares slope, 1.5149. This is exactly how `LinearRegression().fit()` finds its answer: not by checking every possible slope, but by repeatedly stepping downhill using the derivative, until the slope of the loss curve is essentially 0.

> <font color='#b45309'>**Common mistake**</font> Assuming a bigger learning rate always reaches the answer faster. Too large a step can jump straight past the minimum and bounce between both sides of the bowl instead of settling into it.

### <font color='purple'>Quiz 4</font>

**Question:** Gradient descent updates the slope with $b_1 \leftarrow b_1 - \text{lr} \times \text{gradient}$. If the gradient at the current $b_1$ is a large negative number, what happens next?

**Options:**
- A) $b_1$ decreases by a large amount
- B) $b_1$ increases, because we subtract a large negative number
- C) $b_1$ stays exactly the same
- D) The loss immediately becomes 0

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: subtracting a negative number increases $b_1$, it does not decrease it.
- **B)** Correct: $b_1 - \text{lr} \times (\text{large negative}) = b_1 + \text{a positive amount}$, moving $b_1$ up toward the minimum, matching the walk from 0.0 toward 1.5149.
- **C)** Wrong: a nonzero gradient always produces a nonzero step, by design.
- **D)** Wrong: one step reduces the loss; reaching exactly 0 would require the fit to be perfect, which it is not here.

---

## <font color='blue'>Closing: Outcome & Summary</font> `10 min`

Back to the problem: why did scikit-learn return exactly 1.51 and 13.69, and not either mentor's hand-drawn line?

> <font color='purple'>**1. What was wrong with picking 2 points?**</font>

A 2-point line (Topic 1) fits only those 2 orders and scores worse (SSE 5,748.8) than the least-squares line (SSE 1,842.8) on all 120.

> <font color='purple'>**2. What does "best" actually mean here?**</font>

Topic 2 defined it precisely: the parameters that minimise the squared-error loss, the bottom of a bowl-shaped curve.

> <font color='purple'>**3. How is that bottom actually found?**</font>

Topics 3 and 4 showed it: the derivative tells us which way is downhill at any point, and gradient descent takes repeated small steps that way until the slope flattens to 0 — reaching 1.506 after just 20 steps, a hand-sized version of what `fit()` does internally.

### <font color='green'>Outcome</font>

| | 2-point line | Least-squares line |
|:--|:-:|:-:|
| Slope, intercept | 1.84, 14.53 | 1.51, 13.69 |
| Total squared error (120 orders) | 5,748.8 | 1,842.8 |

> <font color='green'>**Therefore,**</font> neither mentor's line was "wrong" to draw, but only one line minimises the loss across every order, and that is the line both the hand-run gradient descent and scikit-learn converge to.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll: both hand-drawn lines can be valid lines through their own 2 points, but only one line is the least-squares answer across all 120 orders.

### <font color='green'>Summary</font>

| Learning objective | Takeaway |
|:--|:--|
| Line from two points | $m = \frac{y_2-y_1}{x_2-x_1}$, $c = y_1 - mx_1$ — exact for those 2 points, uninformed about the rest |
| Squared-error loss | $L(b_0,b_1) = \sum (y_i - (b_0+b_1x_i))^2$, one bowl-shaped score for every candidate line |
| Least squares | The parameters that make $L$ smallest, not a separate method from the loss itself |
| Derivative as slope | $\frac{dL}{db_1}$ is the tangent's slope at one point: negative means downhill still ahead, 0 means the minimum |
| Gradient descent | Step against the slope, repeatedly, until it flattens to 0 — how `fit()` finds its answer without checking every line |
| **Practical value** | Knowing this turns `model.fit()` from a black box into a traceable, hand-checkable process |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
