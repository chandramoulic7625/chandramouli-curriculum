## <span style="color:#2F7DDE">Bike-Share Rush Hour: Predicting Demand with a Neural Network</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Bike-Share Rush Hour: Predicting Demand with a Neural Network"]
  Q["<b>The Big Question</b><br/><i>Can a computer learn when people will need bikes, hour by hour?</i>"]
  CV["<b>Course use case</b><br/>Forecasting how many cars reach a city junction in each 15-minute slot"]
  RL["<b>Real-world example</b><br/>A bike station beside an office runs empty by 8:15 am on a Monday"]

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

Have you ever wondered how a bike-share company fills a station before the 8 am rush?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Identify**</span> the two rider counts that secretly add up to the answer.
- <span style="color:#D9660B">**Explain**</span> why 8 am is the busiest hour on a Monday but a quiet hour on a Sunday.
- <span style="color:#D9660B">**Apply**</span> a layered model to 17,379 hours of rides and state its miss in bikes.
- <span style="color:#D9660B">**Differentiate**</span> a model that draws one daily shape from one that learns weekday and weekend shapes.
- <span style="color:#D9660B">**Justify**</span> your choice of model to a manager with two numbers and one honest cost.
- <span style="color:#D9660B">**Plan**</span> the bikes one station needs on a clear Monday morning and on a rainy one.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> Hourly rentals, data leakage, one-hot encoding, standardisation, Keras regression, MAE and RMSE, linear regression, station plan.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

Picture a bike station outside a large office block. On Monday at 8 am, office workers rush for the bikes. By 8:15 am every bike is gone, and twenty riders walk away. On Sunday at 8 am, the same station sits full.

A <span style="color:#D9660B">**neural network**</span> means a model made of layers of small calculators that learn patterns from past data.

You have trained these models on yes-or-no answers; now one predicts a number of bikes.

> <span style="color:#2F7DDE">**Think about it:**</span> If 8 am is busy on Monday but quiet on Sunday, does the hour alone decide demand?

---

### <span style="color:#2F7DDE">The Bike Station Puzzle</span>

Here are real average rentals per hour from a city bike-share system.

| Hour | Working day | Weekend or holiday |
|:----:|:-----------:|:------------------:|
| 3 am | 5 bikes | 26 bikes |
| 8 am | 477 bikes | 106 bikes |
| 12 noon | 201 bikes | 366 bikes |
| 5 pm | 525 bikes | 324 bikes |

<span style="color:#D9660B">**What you want to happen:**</span>

- The station has enough bikes before the 8 am rush on a working day.
- No truck brings 400 bikes to a quiet Sunday morning.
- The plan changes when rain is forecast.

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Why does 12 noon beat 8 am on weekends, but lose on working days?
> - Would one fixed "8 am" amount for every day get Sunday right?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Which clues would you want before guessing tomorrow's 8 am bikes?**
Hint: Think about the clock, the calendar and the sky.

**2. Is missing by 50 bikes at 3 am as bad as at 8 am?**
Hint: Compare 50 with the usual number of riders at each hour.

**3. Could any rule ever predict minus 20 bikes for an hour?**
Hint: Picture a rule that subtracts fixed amounts for night and rain.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**How would you teach a computer that 8 am means "rush" on Monday but "calm" on Sunday?**</span>
>
> What would it need to see in the past data to learn that difference by itself?
