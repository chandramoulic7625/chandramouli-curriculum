## <span style="color:#2F7DDE">Probability & Counting — The Mathematics of Uncertainty</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Probability &amp; Counting — The Mathematics of Uncertainty"]
  Q["<b>The Big Question</b><br/><i>How should one new clue change what you believe?</i>"]
  CV["<b>Course use case</b><br/>Find how likely a late order is, once you know it travelled far"]
  RL["<b>Real-world example</b><br/>A school fire alarm that rings, and nobody knows if the fire is real"]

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

Have you ever wondered how worried to be when an alarm rings?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Calculate**</span> how likely an event is, and how likely it is **not** to happen, by counting.
- <span style="color:#D9660B">**Apply**</span> a rule for "this or that" without counting anything twice.
- <span style="color:#D9660B">**Find**</span> two kinds of chances from one small table of counts.
- <span style="color:#D9660B">**Show**</span> how a chance changes once you know one more fact.
- <span style="color:#D9660B">**Explain**</span> why "alarm given fire" and "fire given alarm" are two different questions.
- <span style="color:#D9660B">**Update**</span> a belief after a test result, using what you knew before.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> sample space, complement, addition rule, joint and marginal probability, conditional probability, and Bayes' theorem.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

The alarm at Sunrise School in Ranchi rings during a maths test. It almost always rings when there is a real fire. It also rings when someone burns toast in the staff kitchen. Real fires are very rare. Burnt toast is not. Should 600 children run outside?

A <span style="color:#D9660B">**conditional probability**</span> means the chance of one thing, given that you already know another.

In this course, you will use this idea to decide how far to trust any warning a model gives.

> <span style="color:#2F7DDE">**Think about it:**</span> What would you want to know about past alarms before you decide?

---

### <span style="color:#2F7DDE">The School Alarm Puzzle</span>

Here is the school's record of 1,000 days.

| | Alarm rang | Alarm stayed quiet |
|:----|:----:|:----:|
| Real fire | 2 | 0 |
| No fire | 38 | 960 |

<span style="color:#D9660B">**What you want to happen:**</span>

- You can say how often the alarm rings on any day.
- You can say how likely a real fire is when it rings.
- You know which numbers to divide, and why.

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - The alarm never missed a fire. Does that make every ring a real fire?
> - What would change if fires were common?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. On how many of the 1,000 days did the alarm ring?**
Hint: Add the two numbers in one column.

**2. Of the days it rang, how many had a real fire?**
Hint: Look only at the days in your first answer.

**3. The alarm rings twice in one hour. Would you feel more worried or less?**
Hint: Think about how often toast burns twice.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**When a warning is usually right about real danger, why can most warnings still be false?**</span>
>
> Which number is the friend who says "just run" forgetting?
