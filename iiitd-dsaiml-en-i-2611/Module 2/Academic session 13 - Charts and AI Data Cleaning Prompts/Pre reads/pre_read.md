## <span style="color:#2F7DDE">Charts and AI Data Cleaning Prompts</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Charts and AI Data Cleaning Prompts"]
  Q["<b>The Big Question</b><br/><i>Which picture tells the story of your numbers honestly?</i>"]
  CV["<b>Course use case</b><br/>Show 14 days of chai stall sales to an investor in four charts"]
  RL["<b>Real-world example</b><br/>An ice-cream cart owner showing a summer's sales to a bank for a loan"]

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

Have you ever wondered why one chart convinces you in a second while another confuses you?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Use**</span> bars to compare the cones sold for each flavour, from most to least.
- <span style="color:#D9660B">**Apply**</span> a line to show how daily sales rise and fall across 10 days in May.
- <span style="color:#D9660B">**Demonstrate**</span> with dots whether hotter days sell more cones.
- <span style="color:#D9660B">**Build**</span> one chart that gives each cart location its own colour.
- <span style="color:#D9660B">**Write**</span> a request that gets an AI chatbot to plan, step by step, how to fix a messy sales sheet.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> bar charts, line charts, scatter plots, Seaborn colour by column, and cleaning prompts.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

Imran runs two ice-cream carts in Nagpur. He wants a bank loan for a third cart. The bank manager asks for proof that his sales are steady. Imran brings a notebook of 300 numbers. The manager gives him ten minutes and asks for pictures instead.

A <span style="color:#D9660B">**scatter plot**</span> means a chart of dots, one dot per day, placed by two numbers.

In this course, you will show every finding as a chart that a busy reader understands at once.

> <span style="color:#2F7DDE">**Think about it:**</span> Which of Imran's questions needs bars, and which needs a line?

---

### <span style="color:#2F7DDE">The Ice-Cream Cart Puzzle</span>

Here are four days from Imran's notebook.

| Day | Highest temperature (°C) | Cones sold |
|:----:|:----:|:----:|
| 1 May | 36 | 140 |
| 2 May | 39 | 182 |
| 3 May | 33 | 110 |
| 4 May | 41 | 205 |

<span style="color:#D9660B">**What you want to happen:**</span>

- The manager sees the best-selling flavour first.
- The manager sees whether heat and sales move together.
- Imran's messy notebook gets a clear cleaning plan before the numbers go into charts.

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Would a chart with bars that start at 100 cones be fair to the bank?
> - What would you need to tell an AI chatbot about the notebook before it can plan a cleanup?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Which chart would you use to show sales over 10 days?**
Hint: Think about which chart reads from left to right through time.

**2. On the hottest day in the table, what number of cones did Imran sell?**
Hint: Find the highest temperature first.

**3. Imran's notebook writes one date as 3/5 and another as May 3. Why is that a problem?**
Hint: Ask whether the computer knows both mean the same day.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**How do you pick the one chart that answers your reader's question?**</span>
>
> What could make a correct chart still mislead the bank manager?
