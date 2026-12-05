## <span style="color:#2F7DDE">How a Data Scientist Approaches a Problem Statement</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>How a Data Scientist Approaches a Problem Statement"]
  Q["<b>The Big Question</b><br/><i>What should you ask before you touch any data?</i>"]
  CV["<b>Course use case</b><br/>Breaking down ShopKart's complaints rising from 1,200 to 1,800 a month"]
  RL["<b>Real-world example</b><br/>A neighbourhood bakery throwing away 30 unsold cakes a week"]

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

Have you ever wondered what "stop the waste" means to a bakery owner?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Identify**</span> what the bakery owner wants when she says "stop the waste".
- <span style="color:#D9660B">**List**</span> the limits of time, money and records the bakery works within, and your guesses.
- <span style="color:#D9660B">**Describe**</span> the one number that would show the waste has dropped by March.
- <span style="color:#D9660B">**Determine**</span> which records the bakery needs and where each one is kept.
- <span style="color:#D9660B">**Write**</span> 3 questions that make the owner's request exact.
- <span style="color:#D9660B">**Plan**</span> 5 ordered steps, from reading the request to reporting back to the owner.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> problem statements, clarifying questions, success measures, data needs, assumptions and constraints, and planning.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

A bakery near your home throws away about 30 cakes every week. The owner is tired of it.

She tells you, "Use data and stop the waste." Then she goes back to the oven.

You could open her billing records right away. But you do not yet know what "stop" means.

A <span style="color:#D9660B">**problem statement**</span> means the way a business first describes a problem, often in vague words.

In your course, you will break down a rise in customer complaints at an online shop.

> <span style="color:#2F7DDE">**Think about it:**</span> Does "stop the waste" mean zero cakes thrown away?

---

### <span style="color:#2F7DDE">The Bakery Waste Puzzle</span>

Here is one week at the bakery.

| Cake | Baked | Sold | Thrown away |
|:----:|:-----:|:----:|:-----------:|
| Chocolate | 40 | 34 | 6 |
| Black forest | 30 | 18 | 12 |
| Pineapple | 25 | 20 | 5 |
| Red velvet | 20 | 13 | 7 |

<span style="color:#D9660B">**What you want to happen:**</span>

- Fewer cakes are thrown away without regular buyers going home empty-handed.
- The owner gets an answer before Christmas orders begin.
- No money is spent on new software.

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Which cake would you ask about first, and what would you ask?
> - What could you be wrong about if you never asked the owner?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. What number would tell the owner that the waste has dropped?**
Hint: Start from about 30 cakes a week.

**2. What would you ask before baking fewer black forest cakes?**
Hint: Think about which days those cakes sell.

**3. Which records might the bakery already keep?**
Hint: Think about the billing counter and the order book.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**How do you turn a vague request into a clear goal and a plan?**</span>
>
> And which questions should come before any data at all?
