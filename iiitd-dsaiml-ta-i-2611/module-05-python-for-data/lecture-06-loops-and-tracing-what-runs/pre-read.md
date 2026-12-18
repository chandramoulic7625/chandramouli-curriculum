## <span style="color:#2F7DDE">Loops and Tracing What Runs</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Loops and Tracing What Runs"]
  Q["<b>The Big Question</b><br/><i>How does code repeat a step, and know when to stop?</i>"]
  CV["<b>Course use case</b><br/>Add up a chai stall's 8 orders and stop at the first order of 8 cups"]
  RL["<b>Real-world example</b><br/>Saving pocket money each week until you can buy ₹1,800 headphones"]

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

Have you ever wondered how a savings app counts the weeks left until your goal?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Identify**</span> the one line that would make a counting step run forever.
- <span style="color:#D9660B">**Predict**</span> which message appears when your total is ₹1,750 or ₹1,800.
- <span style="color:#D9660B">**Use**</span> a repeating step to add up six weeks of savings, one week at a time.
- <span style="color:#D9660B">**Apply**</span> a "keep going until" rule that stops once you reach ₹1,800.
- <span style="color:#D9660B">**Determine**</span> how to skip a week with ₹0 saved and how to stop early.
- <span style="color:#D9660B">**Trace**</span> your total week by week in a small table, before the computer runs.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> for loops, while loops, break and continue, if/else branches, tracing, and infinite loops.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

You want headphones that cost ₹1,800. Each week you put your pocket money in a jar. One week you spend it all on a movie, so you add ₹0. Every Sunday you count the jar and ask the same question. Have I reached ₹1,800 yet?

A <span style="color:#D9660B">**loop**</span> means a set of steps that the computer repeats for you.

In this course, loops let you process every row of a dataset without writing the same line 1,000 times.

> <span style="color:#2F7DDE">**Think about it:**</span> If you forgot to add each week's money, when would the counting ever stop?

---

### <span style="color:#2F7DDE">The Headphone Jar Puzzle</span>

Here is what went into the jar over six weeks.

| Week | Saved (₹) |
|:----:|:----:|
| 1 | 300 |
| 2 | 0 |
| 3 | 450 |
| 4 | 250 |
| 5 | 500 |
| 6 | 400 |

<span style="color:#D9660B">**What you want to happen:**</span>

- The computer adds each week's money to a running total.
- A week with ₹0 is skipped without a message.
- The counting stops in the week the total reaches ₹1,800.

Here is how it might start. You do not need to understand it yet.

```python
total = 0
for amount in [300, 0, 450, 250, 500, 400]:
    total = total + amount
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - In which week does the jar first hold ₹1,800 or more?
> - What would happen if the total never grew at all?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. What is the running total at the end of week 4?**
Hint: Add the first four amounts, one at a time.

**2. Which week should the computer skip, and why?**
Hint: Look for a week where nothing changes.

**3. If the goal were ₹2,500, would six weeks be enough?**
Hint: Add all six weeks and compare with the goal.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**How does a computer know when to stop repeating a step?**</span>
>
> What could go wrong if you never tell it?
