## <span style="color:#2F7DDE">Feature Engineering & Class Imbalance</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Feature Engineering &amp; Class Imbalance"]
  Q["<b>The Big Question</b><br/><i>How do you spot the rare subscriber who is about to leave?</i>"]
  CV["<b>Course use case</b><br/>Predicting which of 120 Patna food orders get cancelled when only 12 do"]
  RL["<b>Real-world example</b><br/>A video-streaming app guessing which subscribers will cancel next month"]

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

Have you ever wondered how a streaming app knows a subscriber is about to quit?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Use**</span> a watch date to find the weekday, the month and the hour of each show.
- <span style="color:#D9660B">**Calculate**</span> each subscriber's days since the last show, shows watched and total fees paid.
- <span style="color:#D9660B">**Apply**</span> a single number for each of 40 cities based on how often it appears.
- <span style="color:#D9660B">**Demonstrate**</span> how to give the 1 in 10 subscribers who cancel a fair say.
- <span style="color:#D9660B">**Trace**</span> why a "refund sent" column gives away the answer before you predict.
- <span style="color:#D9660B">**Design**</span> a "shows per paid month" column from two columns you already have.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> date features, recency, frequency and spend, ratio features, target leakage, frequency encoding, and class imbalance.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

You run a streaming app with 300 subscribers across 40 cities. About 30 cancel each month.

Your sheet has join dates, watch dates and fees. Nothing in it says "about to quit" on its own.

<span style="color:#D9660B">**Feature engineering**</span> means building new columns that reveal patterns hidden in the raw ones.

In your course, you will build features that help predict rare cancelled food orders.

> <span style="color:#2F7DDE">**Think about it:**</span> Which tells you more: a watch date, or the days since the last show?

---

### <span style="color:#2F7DDE">The Streaming App Puzzle</span>

Here are 4 subscribers from your sheet.

| Subscriber | Last show watched | Shows this year | Months paid | Refund sent |
|:------:|:----------:|:----------------:|:-----------:|:-----------:|
| Ananya | 2 days ago | 96 | 12 | No |
| Rahul | 41 days ago | 8 | 6 | No |
| Sana | 5 days ago | 60 | 10 | No |
| Vikram | 63 days ago | 3 | 4 | Yes |

<span style="color:#D9660B">**What you want to happen:**</span>

- Warn the team before a subscriber cancels.
- Use only facts you know before a subscriber quits.
- Catch the rare quitters, not only the 9 in 10 who stay.

Here is how it might start. You do not need to understand it yet.

```python
import pandas as pd
watched = pd.Series(pd.to_datetime(["2026-11-02", "2026-11-07", "2026-11-14"]))
print(watched.dt.day_name().tolist())
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Why does the "Refund sent" column feel too easy?
> - Could a guess of "nobody quits" be right 9 times in 10?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Which subscriber looks most likely to quit next, and why?**
Hint: Ignore the refund column and compare the watching columns.

**2. When does a refund get sent: before or after a subscriber cancels?**
Hint: Think about the order in which the events happen.

**3. How would you compare Sana and Ananya fairly?**
Hint: Divide one column by another.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**How do you find warning signs that exist before the answer does?**</span>
>
> And how do you stop a model from ignoring the rare cases you care about?
