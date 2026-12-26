## <span style="color:#2F7DDE">Time Series Forecasting Basics</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Time Series Forecasting Basics"]
  Q["<b>The Big Question</b><br/><i>How do you test a guess about tomorrow, using only yesterday?</i>"]
  CV["<b>Course use case</b><br/>Forecast the next day's food orders in Patna and check it on 4 unseen weeks"]
  RL["<b>Real-world example</b><br/>A cinema manager deciding how much popcorn to prepare for Saturday"]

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

Have you ever wondered how a cinema knows how much popcorn to make?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Describe**</span> the parts of a daily record: long-run growth, weekly pattern, slow waves and luck.
- <span style="color:#D9660B">**Explain**</span> why shuffling days gives a forecast that looks better than it is.
- <span style="color:#D9660B">**Split**</span> a record by date, so that you only test on days that came later.
- <span style="color:#D9660B">**Construct**</span> clues from the past, such as "last Saturday" and "the last 7 days".
- <span style="color:#D9660B">**Build**</span> a simple forecast that repeats last week.
- <span style="color:#D9660B">**Judge**</span> whether a trained model beats that simple forecast.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> trend, seasonality, cycle, noise, time-ordered split, lag features, rolling mean, and the seasonal-naive baseline.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

Farida runs the snack counter at a cinema in Gaya. On Saturday she ran out of popcorn by 7 pm. On Tuesday she threw away 40 tubs. Her nephew offers to build a clever forecast. Her own rule is simpler: make what we sold on the same day last week.

A <span style="color:#D9660B">**time series**</span> means a record of numbers in the order they happened, such as sales per day.

In this course, you will forecast daily orders and prove whether the forecast is worth using.

> <span style="color:#2F7DDE">**Think about it:**</span> How would you find out whether the nephew's forecast is better than Farida's rule?

---

### <span style="color:#2F7DDE">The Popcorn Puzzle</span>

Here are the tubs sold in three weeks at the cinema.

| Week | Tue | Thu | Sat | Sun |
|:----:|:----:|:----:|:----:|:----:|
| Week 1 | 62 | 75 | 180 | 165 |
| Week 2 | 66 | 74 | 192 | 171 |
| Week 3 | 65 | 79 | 201 | 180 |

<span style="color:#D9660B">**What you want to happen:**</span>

- Saturday gets enough popcorn, and Tuesday has little waste.
- The forecast uses only what is known the night before.
- A new method is used only if it does better than the simple rule.

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Is Saturday's jump growth, a weekly pattern, or luck?
> - What if a holiday falls on a Tuesday?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. What would you prepare for Saturday of Week 4?**
Hint: Look down the Saturday column, not along the row.

**2. Which number would Farida's rule give for Tuesday of Week 4?**
Hint: Her rule repeats the same day of the week before.

**3. The nephew tests his forecast on days he already used to build it. Is that fair?**
Hint: Think of an exam where you have seen the answers.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**How do you know a forecast is good, and not just better than nothing?**</span>
>
> What simple rule should every clever forecast have to beat?
