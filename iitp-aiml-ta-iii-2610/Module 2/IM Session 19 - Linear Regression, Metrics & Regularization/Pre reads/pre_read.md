## <span style="color:#2F7DDE">Linear Regression, Metrics & Regularization</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Linear Regression, Metrics &amp; Regularization"]
  Q["<b>The Big Question</b><br/><i>How do you turn a handful of past guesses into one rule you can trust on new ones?</i>"]
  CV["<b>Course use case</b><br/>Predicting delivery time for a 15 km food order from 120 past Patna orders"]
  RL["<b>Real-world example</b><br/>Timing how long your kettle takes to boil for different amounts of water"]

  CUR ==> Q
  Q ==>|&nbsp;Used in the course&nbsp;| CV
  Q ==>|&nbsp;Seen in real life&nbsp;| RL

  classDef currSes fill:#ffe0b2,stroke:#ef6c00,color:#4e342e,stroke-width:3px
  classDef ask fill:#e3f2fd,stroke:#1565c0,color:#0d47a1,stroke-width:3px
  classDef val fill:#e8f5e9,stroke:#2e7d32,color:#1b5e20

  class CUR currSes
  class Q ask
  class CV,RL val

  linkStyle default stroke-width:3px
```

---

### <span style="color:#2F7DDE">What You'll Learn</span>

Have you ever wondered why your kettle takes longer to boil on certain mornings?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Identify**</span> which tracked detail actually changes how long the kettle takes.
- <span style="color:#D9660B">**Calculate**</span> how far off, in seconds, a simple boil-time guess usually is.
- <span style="color:#D9660B">**Differentiate**</span> a rule that works on a new fill from one that only memorised old fills.
- <span style="color:#D9660B">**Examine**</span> a chart of misses to see if the guess gets worse for bigger fills.
- <span style="color:#D9660B">**Compare**</span> your guess against always stating the average boil time.
- <span style="color:#D9660B">**Judge**</span> how much to trust each tracked detail once two of them say nearly the same thing.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> multiple linear regression, MAE and RMSE, R-squared against a baseline, overfitting vs underfitting, residual plots, and Ridge and Lasso regularization.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

A food delivery app in Patna promises every customer the same thirty to forty minutes. It never checks how far the kitchen actually is. A customer ten minutes away waits less than promised and is happy. A customer across town waits far longer and starts ordering elsewhere. The app has 120 past orders sitting in a table, each with a distance and the minutes it actually took.

<span style="color:#D9660B">**Multiple linear regression**</span> means combining a handful of measured details into one predicted number.

In your course, you will turn distance, order size and a few other tracked columns into one honest minutes-to-deliver estimate.

> <span style="color:#2F7DDE">**Think about it:**</span> would you trust a rule more for looking convincing on a chart, or for a known, typical miss size?

---

### <span style="color:#2F7DDE">The Kettle Boil-Time Puzzle</span>

Here are 6 boils from a flatmate's kitchen notebook.

| Fill | Water poured (ml) | Kettle setting | Boil time (sec) |
|:------:|:----------:|:----------------:|:-----------:|
| Boil 1 | 250 | High | 68 |
| Boil 2 | 600 | High | 132 |
| Boil 3 | 400 | Medium | 145 |
| Boil 4 | 900 | High | 189 |
| Boil 5 | 150 | High | 41 |
| Boil 6 | 550 | Medium | 170 |

<span style="color:#D9660B">**What you want to happen:**</span>

- A rule that predicts boil time for any amount of water poured in.
- A way to say, in seconds, how far off that rule usually is.
- A way to check the rule still works on a fill the notebook never recorded.

Here is how it might start. You do not need to understand it yet.

```python
import pandas as pd
notebook = pd.Series([68, 132, 145, 189, 41, 170])
print(notebook.mean().round(1))
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Would adding the kettle's wattage to the notebook sharpen the rule, or barely move it?
> - Could a rule that fits all 6 boils perfectly still fail on boil seven?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. If water poured in and boil time move together almost in a straight line, what does that suggest?**
Hint: think about what a strong, nearly-straight pattern on a chart is telling you.

**2. Two rules both score perfectly on the six logged boils. Why might one of them still fail on boil seven?**
Hint: scoring perfectly on known fills is not the same as predicting new ones well.

**3. If the rule's biggest miss keeps happening on the largest fills, what might that chart of misses be revealing?**
Hint: consider whether the size of the miss should stay constant or change as the fill grows.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**If you could only check one number before trusting a predicted time, which number would tell you the most?**</span>
>
> And how would you know if that number still held up on a fill you had never logged?
