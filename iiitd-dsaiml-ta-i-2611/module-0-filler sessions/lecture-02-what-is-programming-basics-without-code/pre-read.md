## <span style="color:#2F7DDE">What Is Programming: Basics Without Code</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>What Is Programming: Basics Without Code"]
  Q["<b>The Big Question</b><br/><i>How do you write steps so exact that anyone can follow them?</i>"]
  CV["<b>Course use case</b><br/>Turning a 4-item café bill into plain-English steps and a flowchart"]
  RL["<b>Real-world example</b><br/>Leaving a note so a neighbour can water 6 balcony pots each morning"]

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

Have you ever wondered how a neighbour could water your plants exactly as you would?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Identify**</span> what goes in, what happens and what comes out when 6 pots get watered.
- <span style="color:#D9660B">**Describe**</span> a set of steps that a helper follows exactly, in order, with no guessing.
- <span style="color:#D9660B">**Explain**</span> a labelled jar, an "if the soil is dry" check and a "for each pot" round.
- <span style="color:#D9660B">**Solve**</span> "water the balcony" by breaking it into 6 small, ordered steps.
- <span style="color:#D9660B">**Design**</span> a box-and-arrow drawing with one yes-or-no question for the morning round.
- <span style="color:#D9660B">**Write**</span> the morning round in plain English, with one check and one repeat.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> programs, input, process and output, algorithms, variables, decisions, repetition, flowcharts and pseudocode.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

You are travelling for a week. Your 6 balcony pots need water each morning.

Your neighbour has never cared for plants. "Water the plants" will not be enough.

Too much water rots the aloe. Too little dries the tulsi.

A <span style="color:#D9660B">**program**</span> means a list of exact steps that a computer follows in order.

In your course, you will write steps like these for a café bill before any code.

> <span style="color:#2F7DDE">**Think about it:**</span> What would your neighbour do if a step said "add a little water"?

---

### <span style="color:#2F7DDE">The Balcony Plants Puzzle</span>

Here is how the soil looked this morning.

| Pot | Plant | Soil this morning |
|:---:|:-----:|:-----------------:|
| 1 | Tulsi | Dry |
| 2 | Money plant | Wet |
| 3 | Rose | Dry |
| 4 | Aloe | Wet |
| 5 | Mint | Dry |
| 6 | Curry leaf | Wet |

<span style="color:#D9660B">**What you want to happen:**</span>

- Your neighbour waters only the dry pots.
- One note works every morning, whatever the soil looks like.
- The steps never say "a little" or "enough".

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - What should the neighbour do when the soil is wet?
> - Could one line cover all 6 pots instead of 6 lines?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. What does your neighbour need to know before starting?**
Hint: List what goes into the task.

**2. Which pots get water this morning?**
Hint: Count the rows that say "Dry".

**3. How would you say "do this for every pot" without writing it 6 times?**
Hint: Think of one rule that repeats.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**How do you turn an everyday task into steps a computer could follow?**</span>
>
> And how do you show a choice and a repeat in those steps?
