## <span style="color:#2F7DDE">Features, Outliers and Relationships</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Features, Outliers and Relationships"]
  Q["<b>The Big Question</b><br/><i>Which facts really go together, and which only seem to?</i>"]
  CV["<b>Course use case</b><br/>Find what goes with slow deliveries in 240 chai orders"]
  RL["<b>Real-world example</b><br/>A running coach looking for what goes with slow race times"]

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

Have you ever wondered whether rain, sleep or shoes made you slower?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Name**</span> the thing you want to explain, and the facts that might help explain it.
- <span style="color:#D9660B">**Locate**</span> unusually large or small values on a simple chart.
- <span style="color:#D9660B">**Describe**</span> how two numbers move together: up, down, in a curve or not at all.
- <span style="color:#D9660B">**Interpret**</span> one number that sums up a straight-line link.
- <span style="color:#D9660B">**Analyze**</span> a small table of counts by comparing shares.
- <span style="color:#D9660B">**Compare**</span> two groups and say exactly what differs.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> features and target, boxplots, outliers, scatterplots, correlation, correlation matrix, and cross-tabulation.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

Coach Lalita trains 60 runners in Shillong for a 10 km race. Some finish in 48 minutes and some in 75. The runners blame the hills, poor sleep and old shoes. She has all of it in a notebook, for every runner.

A <span style="color:#D9660B">**correlation**</span> means a number from −1 to 1 that says how closely two things follow a straight line together.

In this course, you will test theories like these against real columns of numbers.

> <span style="color:#2F7DDE">**Think about it:**</span> Which fact in the notebook would you check first, and how?

---

### <span style="color:#2F7DDE">The Slow Runner Puzzle</span>

Here is what Coach Lalita counted after two practice races.

| Race day | Finished late | Finished on time | Runners |
|:----:|:----:|:----:|:----:|
| Rainy | 9 | 11 | 20 |
| Dry | 10 | 30 | 40 |

<span style="color:#D9660B">**What you want to happen:**</span>

- The coach knows whether rain goes with late finishes.
- One runner who took 110 minutes does not mislead her.
- She ends with a short list of facts worth a closer look.

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - 9 late in the rain and 10 late when dry. Is that "about the same"?
> - If tired runners also have old shoes, which one is slowing them down?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Out of every 100 runners on a rainy day, how many would you expect to be late?**
Hint: Use the last column, not only the first.

**2. One runner took 110 minutes. Should the coach delete that line?**
Hint: Ask what might have happened to that runner.

**3. Runners who train more take fewer minutes. Does the number for this link have a plus or a minus?**
Hint: One goes up while the other goes down.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**When two things go together, what would you need to see before saying one causes the other?**</span>
>
> Which of the runners' theories would you test first?
