## <span style="color:#2F7DDE">ML Workflow, Framing & Baselines</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>ML Workflow, Framing &amp; Baselines"]
  Q["<b>The Big Question</b><br/><i>Before you trust a smarter guess, what plain guess does it actually have to beat?</i>"]
  CV["<b>Course use case</b><br/>Framing the Patna delivery data as a target, features and a baseline a real model must beat"]
  RL["<b>Real-world example</b><br/>Guessing how long your daily bus commute will take before you leave the house"]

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

Have you ever wondered why your own guess about commute time is usually close? It comes from months of riding the same bus.

By the end of this session, you will be able to:

- <span style="color:#D9660B">**List**</span> the fixed order of stages a prediction project moves through, from naming the question to a usable guess.
- <span style="color:#D9660B">**Classify**</span> a "minutes behind schedule" guess against a "will I make it" guess, by the type of answer each gives.
- <span style="color:#D9660B">**Determine**</span> exactly what you are predicting, what information you are allowed to use, and what one "guess" stands for.
- <span style="color:#D9660B">**Apply**</span> what you learned from past trips to produce one new guess for today's commute.
- <span style="color:#D9660B">**Build**</span> three piles of trips: one to learn from, one to check guesses against, one you never peek at early.
- <span style="color:#D9660B">**Design**</span> a plain "same as always" guess that any smarter method has to actually beat before you trust it.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> the ML workflow, problem framing, regression vs classification, scikit-learn's fit/predict interface, train-validation-test splits, baseline models.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

For months you have ridden the same morning bus. Somewhere in your head sits a rough average: this route usually takes about 34 minutes. You do not write it down. You know it, and most days it holds up well enough to plan around.

One rainy Tuesday, the bus runs 12 minutes late. Your plain average fails you exactly when you need a sharper guess.

A **baseline** means the simplest possible guess, one that any smarter method has to beat before it earns your trust.

This session takes that same instinct and turns it into a real, testable step in building a model.

> <span style="color:#2F7DDE">**Think about it:**</span> What would make you trust a sharper guess over your own gut-feel average?

---

### <span style="color:#2F7DDE">Commute Puzzle</span>

Here are five of your past mornings, roughly logged.

| Day | Weather | Minutes Late |
|:--:|:--:|:--:|
| Mon | Clear | 2 |
| Tue | Rain | 12 |
| Wed | Clear | 1 |
| Thu | Clear | 3 |
| Fri | Rain | 9 |

<span style="color:#D9660B">**What you want to happen:**</span>

- A plain guess exists first, using nothing but past minutes-late values.
- A sharper guess uses weather too, and only counts if it beats the plain one.
- The guess gets checked on mornings it has never seen before trusting it.

Here is how it might start. You do not need to understand it yet.

```python
average_guess = sum([2, 12, 1, 3, 9]) / 5
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Does "minutes late" ask a different type of question than "will I miss my connection, yes or no"?
> - What should the plain average guess be checked against, so you know if the sharper one is worth it?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Before building anything smarter, what is the simplest guess you could make about tomorrow's commute?**
Hint: think about what one number from your past trips you could reuse every day.

**2. Is "minutes behind schedule" the same type of question as "will I miss my connection"?**
Hint: think about whether the answer is a number on a scale or one of two fixed options.

**3. How would you prove a smarter guess actually beats your plain one?**
Hint: think about checking both guesses against mornings neither one has seen yet.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**What exactly must a sharper guess beat before it earns your trust?**</span>
>
> Keep an eye out for how today's session answers this with the Patna delivery data.
