# <font color='#1d4ed8'>Lecture Script: The Mathematics Behind Learning — Lines, Curves & Errors</font>

---

## <font color='blue'>Topics and LO Levels</font>

> <font color="red">**🎯 Instructor Note**</font> The level of each LO comes from the LO bank. **Level 3 (Apply)**: learners do it themselves today. **Level 2 (Understand)**: learners explain it; no coding task.

| Topic | LO_ID | Learning objective | Level | Type |
|:-:|:--|:--|:-:|:-:|
| 1 | MATHML-002 | Construct the equation of a straight line from two given points | 3 | Apply |
| 2 | MATHML-038 | Construct the squared-error loss as a function of the model parameters | 3 | Apply |
| 3 | MATHML-003 | Explain least squares as choosing the line that minimises summed squared residuals | 2 | Understand |
| 4 | MATHML-026 | Interpret a derivative as the slope of the tangent at a point | 2 | Understand |
| 5 | MATHML-053 | Describe gradient descent as repeated steps against the slope until the loss stops falling | 2 | Understand |

> <font color="red">**🎯 Instructor Note**</font> MATHML-053 is a new code that isn't in the LO bank yet. Its level (2) is set from its verb, "describe", which the bank puts at level 2 for every other LO.

Not today's LOs, so mention only briefly: the formal limit definition of a derivative, the learning rate, and the fact that `LinearRegression` solves for the line directly instead of walking downhill.

---

## <font color='blue'>Agenda</font>

The lecture runs as five topics. Each topic ends with an **optional** quiz, which is not counted in the planned minutes; use it if time allows. The content below is planned for 104 minutes (about 87%). The remaining 16 minutes are buffer time, so planned content plus buffer makes the full 120 minutes.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | A line from two points | Construct the equation of a straight line from two given points | 22 |
| 2 | Score any line with one function | Construct the squared-error loss as a function of the model parameters | 24 |
| 3 | What "best line" means | Explain least squares as choosing the line that minimises summed squared residuals | 12 |
| 4 | Reading the slope of the loss curve | Interpret a derivative as the slope of the tangent at a point | 14 |
| 5 | Walking downhill to the best line | Describe gradient descent as repeated steps against the slope until the loss stops falling | 20 |
| — | Closing: Outcome & Summary | | 12 |
| | **Planned content** | | **104** |
| — | Buffer: edge cases and doubts, picked by the IM | | 16 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: Topics 1 and 2 are the hands-on part; learners build a line and a loss function themselves. Topics 3, 4 and 5 are level 2, so you run the code and learners explain what it shows. Keep them conversational and short. The 16-minute buffer has no set content. Use it for edge cases and doubts you choose, as they come up during the session. If it isn't needed, finish with open doubts.

---

## <font color='blue'>Scenario</font>

In IM Session 19, `LinearRegression().fit(X, y)` instantly returned a slope of 1.51 and an intercept of 13.69 for the Patna delivery-time data. Today we open that black box.

| What the IM session showed | What this masterclass explains |
|:--|:--|
| scikit-learn finds the "best" line in a fraction of a second | What "best" means, and how a computer can find it |

> <font color="red">**🎯 Instructor Note**</font> We use the same 120 invented orders as IM Session 19 (`data/patna_delivery_times.csv`). There's no new data today, only the mathematics behind a fit learners have already seen.

---

## <font color='blue'>Problem Statement</font>

Two mentors each pick two orders from the list and draw a line through them by hand. Their lines disagree: one says a 12 km order takes 32 minutes, the other says 38. Both "look reasonable" on the chart. Meanwhile, scikit-learn returned one specific line, with no picking involved at all.

> <font color='purple'>**What makes one line "the best" line, and how can a computer find it without trying every possible line?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "If two people each draw a line through two different points, can both lines be equally valid?" Give learners 30 seconds to respond in chat. Reveal the answer in the Closing.

---

## <font color='blue'>What We Will Use</font>

| Topic | Idea | In one line |
|:-:|:--|:--|
| 1 | Slope $m$ and intercept $c$ | $m = \frac{y_2-y_1}{x_2-x_1}$, then $c = y_1 - m x_1$ |
| 2 | Loss function $L(b_0, b_1)$ | One number that scores any candidate line on all 120 orders |
| 3 | Least squares | The line whose $L$ is smallest |
| 4 | Derivative $\frac{dL}{db_1}$ | The slope of the tangent to the loss curve at one point |
| 5 | Gradient descent | Step against the slope, again and again, until the loss stops falling |

$$\boxed{L(b_0, b_1) = \sum_{i=1}^{n} \left(y_i - (b_0 + b_1 x_i)\right)^2}$$

> <font color='#b45309'>**Watch out for**</font>
> - A line through any two points fits those two orders exactly, but says nothing about the other 118.
> - In the loss, the **parameters** $b_0$ and $b_1$ are the variables. The data $x_i, y_i$ are fixed numbers.
> - Squaring a residual makes every miss positive and makes large misses count far more than small ones.
> - A derivative of 0 means the tangent is flat. For this bowl-shaped loss, that only happens at the one minimum.

---

## <font color='blue'>How: Walking Through the Mathematics of the Fitted Line</font>

```mermaid
flowchart LR
    A["Topic 1<br>Line from two points"] --> B["Topic 2<br>Loss function"]
    B --> C["Topic 3<br>Least squares"]
    C --> D["Topic 4<br>Derivative as slope"]
    D --> E["Topic 5<br>Gradient descent"]
    E --> F["Closing<br>Why 1.51 and 13.69?"]
    style A fill:#dcfce7,stroke:#16a34a
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#fef3c7,stroke:#d97706
    style D fill:#fef3c7,stroke:#d97706
    style E fill:#fef3c7,stroke:#d97706
    style F fill:#fee2e2,stroke:#dc2626
```

> <font color="red">**🎯 Instructor Note**</font> Green boxes are level 3 topics, where learners do the task themselves. Amber boxes are level 2, where learners only explain.

---

## <font color='blue'>Topic 1: A Line From Two Points</font> `22 min`

> **MATHML-002 · Level 3.** By the end, every learner should have produced $y = mx + c$ from two points, with the right slope sign and intercept, and plotted it.

> <font color='purple'>**Any two points give exactly one straight line. So why don't both mentors' lines agree?**</font>

### <font color='green'>Example: build a line from two real orders</font>

**Predict before running: Will the slope be close to last session's 1.51?**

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

- **Line 3** Reads the delivery-time file.
- **Line 4–5** Takes the distance and delivery time of the first two orders: (0.8 km, 16 min) and (16 km, 44 min).
- **Line 6** Slope is rise over run: (44 − 16) / (16 − 0.8) = 28 / 15.2.
- **Line 7** Intercept: start from one point and remove the slope's contribution.
- **Line 8** Prints both points and the line.

> <font color='green'>**Result**</font> The line through these two orders is $\hat{y} = 14.53 + 1.84x$: about 14.5 minutes of fixed time, plus 1.84 minutes per km. It's close to IM 19's fitted line, $\hat{y} = 13.69 + 1.51x$, but not the same.

> <font color='#b45309'>**Common mistake**</font> Mixing the order: $(y_2 - y_1) / (x_1 - x_2)$ flips the sign of the slope. Subtract in the same order on top and bottom.

### <font color='green'>Student try</font> `7 min`

Two points from different charts. For each pair, compute $m$ and $c$ by hand, write $y = mx + c$, then plot the line for $x$ from 0 to 12 with both points marked.

- Pair A: (2, 18) and (10, 30)
- Pair B: (2, 40) and (6, 28)

> <font color="red">**🎯 Instructor Note**</font> This checks MATHML-002, marked on the slope **sign** and the intercept. Answers: Pair A gives $m = 12/8 = 1.5$, $c = 18 - 3 = 15$, so $y = 1.5x + 15$. Pair B gives $m = -12/4 = -3$, $c = 40 + 6 = 46$, so $y = -3x + 46$: a falling line. Solution for the plot:

```python
import matplotlib.pyplot as plt
import numpy as np

xs = np.linspace(0, 12, 50)
for (xa, ya), (xb, yb), name in [((2, 18), (10, 30), "A"), ((2, 40), (6, 28), "B")]:
    slope = (yb - ya) / (xb - xa)
    icpt = ya - slope * xa
    print(name, slope, icpt)
    plt.plot(xs, slope * xs + icpt, label=f"{name}: y = {slope}x + {icpt}")
    plt.scatter([xa, xb], [ya, yb])
plt.legend()
plt.show()
```

**Output**

```
A 1.5 15.0
B -3.0 46.0
```

> <font color="red">**🎯 Instructor Note**</font> The plot shows line A rising through its two points and line B falling through its two. Check that both lines pass exactly through their points and cross the y-axis at 15 and 46.

### <font color='purple'>Quiz 1 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** What is the line through (1, 7) and (4, 1)?

**Options:**
- A) $y = 2x + 5$
- B) $y = -2x + 9$
- C) $y = -2x + 7$
- D) $y = 0.5x + 6.5$

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: the slope sign is flipped. $y$ falls from 7 to 1 as $x$ rises.
- **B)** Correct: $m = (1 - 7)/(4 - 1) = -2$, and $c = 7 - (-2)(1) = 9$.
- **C)** Wrong: 7 is $y$ at $x = 1$, not at $x = 0$.
- **D)** Wrong: this divides run by rise, and flips the sign.

---

## <font color='blue'>Topic 2: Score Any Line With One Function</font> `24 min`

> **MATHML-038 · Level 3.** Learners write the squared-error loss as a function whose inputs are the slope and intercept, not $x$.

> <font color='purple'>**Instead of picking two points, can we give every possible line a score?**</font>

### <font color='green'>Example: the loss as a function of the parameters</font>

**Predict before running: Which line will score lower, the 2-point line or IM 19's fitted line?**

```python
x, y = df["distance_km"], df["delivery_time_min"]

def loss(b0, b1):
    predicted = b0 + b1 * x
    return ((y - predicted) ** 2).sum()

print(round(loss(c, m), 1), round(loss(13.6912, 1.5149), 1))
```

**Output**

```
5748.8 1842.8
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** The data are fixed: 120 distances and 120 delivery times.
- **Line 3** The function takes the **line's parameters**, intercept `b0` and slope `b1`, as its inputs.
- **Line 4** Predicts every order with that line.
- **Line 5** Squares each miss (residual) and adds them all up.
- **Line 7** Scores the 2-point line from Topic 1, then IM 19's line.

<p align="center"><img src="images/01_two_lines.png" alt="Scatter plot of 120 Patna orders with two lines drawn: a red line through only two chosen orders, and a blue least-squares line, the red line visibly tilted away from most points" width="900"></p>

> <font color='green'>**Result**</font> The 2-point line fits its own two orders with zero error, but its total squared error on all 120 orders is 5,748.8, more than 3 times the fitted line's 1,842.8. One function now compares any two lines fairly.

$$\boxed{L(b_0, b_1) = \sum_{i=1}^{120} \left(y_i - (b_0 + b_1 x_i)\right)^2}$$

> <font color='#b45309'>**Common mistake**</font> Writing the loss as a function of $x$, like `def loss(x)`. The data never change; we are searching over **lines**, so the inputs must be $b_0$ and $b_1$.

### <font color='green'>Extending it: hold the intercept, vary the slope</font>

```python
for b1 in [0.5, 1.0, 1.2, 1.5149, 1.8, 2.0]:
    print(b1, round(loss(13.6912, b1), 1))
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

> <font color='green'>**Result**</font> The loss falls toward $b_1 = 1.5149$ and rises again on both sides: a bowl shape with one lowest point. Topics 3 to 5 are all about that lowest point.

### <font color='green'>Student try</font> `7 min`

Four orders: $x = [1, 2, 3, 4]$ and $y = [3, 5, 6, 9]$. Write `loss4(b0, b1)` for the line $\hat{y} = b_0 + b_1 x$, then evaluate it for the lines $(b_0, b_1) = (0, 2)$, $(1, 2)$ and $(1, 1.9)$. Which line is best?

> <font color="red">**🎯 Instructor Note**</font> This checks MATHML-038, marked on the parameters being the function's variables, not $x$. Solution:

```python
import numpy as np

xs = np.array([1, 2, 3, 4])
ys = np.array([3, 5, 6, 9])

def loss4(b0, b1):
    return ((ys - (b0 + b1 * xs)) ** 2).sum()

print(loss4(0, 2), loss4(1, 2), round(loss4(1, 1.9), 2))
```

**Output**

```
3 1 0.7
```

> <font color="red">**🎯 Instructor Note**</font> $(1, 1.9)$ has the lowest loss, 0.7. Ask a learner to check $(1, 2)$ by hand: predictions 3, 5, 7, 9; misses 0, 0, −1, 0; squared sum 1.

### <font color='purple'>Quiz 2 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** In $L(b_0, b_1) = \sum (y_i - (b_0 + b_1 x_i))^2$, which quantities change when we search for the best line?

**Options:**
- A) $x_i$ and $y_i$
- B) $b_0$ and $b_1$
- C) Only $y_i$
- D) Only $n$, the number of orders

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: the data are fixed; they are the orders we already have.
- **B)** Correct: each choice of intercept and slope is a different line with a different loss.
- **C)** Wrong: actual delivery times don't change.
- **D)** Wrong: the dataset size is fixed at 120.

---

## <font color='blue'>Topic 3: What "Best Line" Means</font> `12 min`

> **MATHML-003 · Level 2.** Learners must be able to say what least squares chooses, and why the residuals are squared rather than added raw. They do not need to write this code.

> <font color='purple'>**Why square the misses? Wouldn't just adding them up work?**</font>

> <font color="red">**🎯 Instructor Note**</font> Run this yourself; learners only watch. Ask them to predict the first number before you run it.

```python
flat = y.mean()
print(round(flat, 3), round((y - flat).sum(), 3), round(((y - flat) ** 2).sum(), 1))
print(round((y - (13.6912 + 1.5149 * x)).sum(), 3), round(loss(13.6912, 1.5149), 1))
```

**Output**

```
34.875 0.0 10285.1
0.054 1842.8
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** A flat line that predicts the average, 34.875 minutes, for every order, whatever its distance.
- **Line 2** Its raw residuals add up to 0, yet its squared total is 10,285.1.
- **Line 3** The fitted line's raw residuals also add up to about 0, and its squared total is 1,842.8.

> <font color='green'>**Result**</font> By raw sums, the flat line and the fitted line both look perfect (about 0). Misses above the line cancel misses below it. Squaring makes every miss positive, and the squared totals show the fitted line is far better.

### <font color='green'>Say it in two sentences</font>

$$\boxed{(b_0^{*}, b_1^{*}) = \underset{b_0, b_1}{\arg\min}\; L(b_0, b_1)}$$

> <font color='green'>**The explanation learners should be able to give**</font> Least squares chooses the intercept and slope that make the sum of squared residuals as small as possible, across all the points at once. We square because raw residuals above and below the line cancel out, and squaring also makes big misses count much more than small ones.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners to give this explanation in their own words. Listen for both parts: "smallest total squared miss" and "squaring stops cancelling".

### <font color='purple'>Quiz 3 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Why square each residual before summing, instead of adding the raw residuals?

**Options:**
- A) To make the numbers bigger
- B) Raw residuals above and below the line cancel out, hiding how wrong the line is
- C) Squaring guarantees the loss is 0
- D) Squared residuals are easier to type in code

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: size isn't the goal; cancellation is the problem.
- **B)** Correct: +5 and −5 would sum to 0 though both are real misses. The flat line above shows exactly this.
- **C)** Wrong: the loss is 0 only for a perfect fit.
- **D)** Wrong: this is a mathematical reason, not a coding convenience.

---

## <font color='blue'>Topic 4: Reading the Slope of the Loss Curve</font> `14 min`

> **MATHML-026 · Level 2.** Learners read a plotted curve and say where the derivative is positive, negative and zero. They do not need to compute it.

> <font color='purple'>**The bowl has one bottom. Standing at any point on it, how do we know which way is downhill?**</font>

<p align="center"><img src="images/02_loss_curve_descent.png" alt="The SSE loss curve plotted against slope b1, bowl-shaped, with its minimum marked at b1 = 1.51" width="900"></p>

> <font color="red">**🎯 Instructor Note**</font> Put the curve on screen first. Point at $b_1 = 1.0$, $b_1 = 1.51$ and $b_1 = 2.0$, and ask learners to say, from the picture only, whether a tangent drawn there tilts down, is flat or tilts up. Then run the cell to confirm.

```python
def slope_of_loss(b1, h=1e-4):
    return (loss(13.6912, b1 + h) - loss(13.6912, b1 - h)) / (2 * h)

for b1 in [1.0, 1.5149, 2.0]:
    print(b1, round(slope_of_loss(b1), 1))
```

**Output**

```
1.0 -27953.2
1.5149 -1.7
2.0 26332.0
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1–2** Measures the curve's slope at `b1` by nudging `b1` a tiny bit each way and dividing the change in loss by the change in `b1`.
- **Line 4–5** Prints that slope at the three marked points.

### <font color='green'>Say it in two sentences</font>

| Point | Tangent | Derivative | Meaning |
|:-:|:--|:-:|:--|
| $b_1 = 1.0$ | Tilts down | Negative | Loss still falling to the right: the minimum is at a larger $b_1$ |
| $b_1 = 1.51$ | Flat | About 0 | The bottom of the bowl |
| $b_1 = 2.0$ | Tilts up | Positive | Loss rising to the right: the minimum is at a smaller $b_1$ |

> <font color='green'>**The explanation learners should be able to give**</font> The derivative at a point is the slope of the tangent line touching the curve there. Negative means the curve is going down as $b_1$ grows, positive means it is going up, and zero means it is flat, which for this bowl is the minimum.

> <font color="red">**🎯 Instructor Note**</font> Room check: point at a new spot, say $b_1 = 0.5$, and ask: "Positive, negative or zero?" (Negative.) Don't spend longer.

### <font color='purple'>Quiz 4 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** At $b_1 = 1.0$ the derivative of the loss is −27,953.2. What does the negative sign tell us?

**Options:**
- A) The loss itself is negative there
- B) The loss is still falling as $b_1$ increases, so the minimum is at a larger $b_1$
- C) $b_1 = 1.0$ is the minimum
- D) The calculation is wrong, because a loss can't have a negative derivative

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: the loss there is 9,039.8, which is positive; the derivative is its slope.
- **B)** Correct: a downward tangent means increasing $b_1$ lowers the loss.
- **C)** Wrong: the minimum is where the derivative is 0.
- **D)** Wrong: a negative derivative is normal on the falling side of a bowl.

---

## <font color='blue'>Topic 5: Walking Downhill to the Best Line</font> `20 min`

> **MATHML-053 · Level 2.** Learners must be able to describe gradient descent in words: repeated steps against the slope, until the loss stops falling. They do not need to write this code.

> <font color='purple'>**We can tell downhill from uphill at any point. Can we use that, again and again, to walk to the bottom?**</font>

### <font color='green'>Example: twenty steps downhill</font>

**Predict before running: Starting at $b_1 = 0$, will the steps get bigger or smaller as we approach 1.51?**

> <font color="red">**🎯 Instructor Note**</font> Run this yourself; learners only watch. Pause after the output and ask what they notice about the size of each step.

```python
b1, step = 0.0, 0.0005 / len(x)
path = [(0, 0.0)]
for i in range(1, 21):
    b1 = b1 - step * slope_of_loss(b1)
    if i in (1, 2, 3, 5, 10, 20):
        path.append((i, round(float(b1), 4)))
print(path)
```

**Output**

```
[(0, 0.0), (1, 0.3427), (2, 0.6078), (3, 0.813), (5, 1.0946), (10, 1.3983), (20, 1.506)]
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Starts the slope guess at 0, with a small fixed step size.
- **Line 3–4** Repeats 20 times: measure the loss curve's slope here (Topic 4), then move `b1` a little **against** it.
- **Line 5–7** Records `b1` at a few checkpoints and prints the path.

<p align="center"><img src="images/02_loss_curve_descent.png" alt="Gradient descent path plotted on the loss curve: red dots starting at b1=0 with high loss and converging toward the minimum at b1=1.51 after 20 steps" width="900"></p>

> <font color='green'>**Result**</font> In 20 steps, $b_1$ walks from 0.0 to 1.506, within 0.01 of the least-squares slope 1.5149. The early steps are big because the curve is steep there; the steps shrink as the curve flattens near the bottom.

### <font color='green'>Say it in two sentences</font>

$$\boxed{b_1 \leftarrow b_1 - \text{step} \times \frac{dL}{db_1}}$$

| Derivative here | Step direction |
|:--|:--|
| Negative (downhill to the right) | $b_1$ increases |
| Positive (downhill to the left) | $b_1$ decreases |
| About 0 (flat) | $b_1$ barely moves, so stop |

> <font color='green'>**The explanation learners should be able to give**</font> Gradient descent starts from a guess, measures the slope of the loss there, and takes a small step in the opposite direction, which is always downhill. It repeats this until the slope is nearly 0 and the loss stops falling, which is the bottom of the bowl.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners to describe the loop in their own words, without code. Listen for "repeat", "against the slope" and "stop when the loss stops falling".

> **Brief mention (2 min).** Step size matters. With a step 6 times larger (`0.003 / len(x)`), the first step jumps past the bottom to 2.056, then bounces back (1.32, 1.58, …) before settling. Too large a step can overshoot or never settle. Also: scikit-learn's `LinearRegression` actually solves for the best line directly with algebra; gradient descent reaches the same answer by walking, and it is how many other models (including neural networks) are trained.

> <font color='#b45309'>**Common mistake**</font> Saying gradient descent "moves in the direction of the gradient". It moves **against** it: uphill is the direction of the gradient, and we want downhill.

### <font color='purple'>Quiz 5 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** The update is $b_1 \leftarrow b_1 - \text{step} \times \text{gradient}$. If the gradient at the current $b_1$ is a large negative number, what happens next?

**Options:**
- A) $b_1$ decreases by a large amount
- B) $b_1$ increases, because we subtract a negative number
- C) $b_1$ stays the same
- D) The loss immediately becomes 0

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: subtracting a negative number increases $b_1$.
- **B)** Correct: $b_1$ moves up towards the minimum, as in the walk from 0.0 towards 1.51.
- **C)** Wrong: a nonzero gradient always produces a step.
- **D)** Wrong: one step lowers the loss; it doesn't reach a perfect fit.

---

## <font color='blue'>Closing: Outcome & Summary</font> `12 min`

Back to the problem: why did scikit-learn return 1.51 and 13.69, and not either mentor's hand-drawn line? We answer it using each topic once.

> <font color='purple'>**1. What was wrong with picking two points?**</font>

Nothing in the arithmetic: a 2-point line is exact for its two orders (Topic 1). But it ignores the other 118.

> <font color='purple'>**2. How do we compare lines, and what is "best"?**</font>

One loss function scores any line on all 120 orders (Topic 2). Least squares is the line with the smallest score (Topic 3).

> <font color='purple'>**3. How is that line found?**</font>

```python
print("2-point line:", round(m, 2), round(c, 2), "loss", round(loss(c, m), 1))
print("least squares:", 1.51, 13.69, "loss", round(loss(13.6912, 1.5149), 1))
print("gradient descent after 20 steps:", path[-1][1])
```

**Output**

```
2-point line: 1.84 14.53 loss 5748.8
least squares: 1.51 13.69 loss 1842.8
gradient descent after 20 steps: 1.506
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** The Topic 1 line and its loss.
- **Line 2** IM 19's least-squares line and its loss.
- **Line 3** Where Topic 5's downhill walk ended.

### <font color='green'>Outcome</font>

| | 2-point line | Least-squares line | Gradient descent (20 steps) |
|:--|:-:|:-:|:-:|
| Slope | 1.84 | 1.51 | 1.506 |
| Intercept | 14.53 | 13.69 | 13.69 (held fixed) |
| Total squared error (120 orders) | 5,748.8 | 1,842.8 | about the same as least squares |

> <font color='green'>**Therefore,**</font> neither mentor's line was "wrong" to draw, but only one line minimises the squared error across every order. The derivative points downhill, and stepping against it walks to that same line.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll: both hand-drawn lines are valid lines through their own two points, but only one line is the least-squares answer across all 120 orders.

### <font color='green'>Summary</font>

| Learning objective | Level | Takeaway |
|:--|:-:|:--|
| Line from two points (MATHML-002) | 3 | $m = \frac{y_2-y_1}{x_2-x_1}$, $c = y_1 - mx_1$; check the sign of the slope |
| Squared-error loss (MATHML-038) | 3 | `def loss(b0, b1)`: the parameters are the inputs, the data are fixed |
| Least squares (MATHML-003) | 2 | Pick the line with the smallest sum of squared residuals; squaring stops misses cancelling |
| Derivative as slope (MATHML-026) | 2 | The tangent's slope: negative, zero or positive tells you which way is downhill |
| Gradient descent (MATHML-053) | 2 | Step against the slope, repeatedly, until the loss stops falling |
| **Practical value** | | `model.fit()` stops being a black box: it is "find the bottom of the loss bowl" |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
