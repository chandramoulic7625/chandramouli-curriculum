## <span style="color:#2F7DDE">The Mathematics Behind Learning: Lines, Curves & Errors</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>The Mathematics Behind Learning: Lines, Curves &amp; Errors"]
  Q["<b>The Big Question</b><br/><i>How do you prove one line is the best line, without trying every line there is?</i>"]
  CV["<b>Course use case</b><br/>Explaining why the fitted delivery-time line (slope 1.51) beats a line drawn through just two past orders"]
  RL["<b>Real-world example</b><br/>A gardener predicting a sapling's height next month from two past height checks"]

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

Have you ever wondered how a computer picks one "best" line out of endless possible lines?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Build**</span> the equation of a line from any two points you choose.
- <span style="color:#D9660B">**Calculate**</span> how wrong a candidate line is, using squared error.
- <span style="color:#D9660B">**Explain**</span> why least squares always lands on the lowest-error line.
- <span style="color:#D9660B">**Interpret**</span> a derivative as the slope of the error curve at one point.
- <span style="color:#D9660B">**Compare**</span> two slope guesses to tell which way is downhill.
- <span style="color:#D9660B">**Judge**</span> when a repeated stepping process should stop.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> the equation of a line, squared-error loss, least squares, derivatives as slope, and gradient descent.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

A gardener checks a young sapling's height twice, two weeks apart. She draws a straight line through those two readings and uses it to guess next month's height. A neighbour checks the same sapling on two different days and draws a different line. Both lines are correct for their own two points, yet they disagree about next month.

<span style="color:#D9660B">**Least squares**</span> is the rule that picks one specific line. It is the line whose total squared miss, across every past reading, is as small as possible.

In your course, this exact rule chose the delivery-time line scikit-learn fitted earlier. No mentor's hand-drawn line was ever in the running.

> <span style="color:#2F7DDE">**Think about it:**</span> if two honest lines can disagree, what makes either one more trustworthy than a guess?

---

### <span style="color:#2F7DDE">The Sapling Growth Puzzle</span>

A gardener logs a sapling's height on five separate visits.

| Visit | Days since planting | Height (cm) |
|:------:|:----------:|:----------:|
| Visit 1 | 10 | 14 |
| Visit 2 | 24 | 22 |
| Visit 3 | 40 | 29 |
| Visit 4 | 55 | 38 |
| Visit 5 | 70 | 44 |

<span style="color:#D9660B">**What you want to happen:**</span>

- A line that stays close to all five readings, not only two of them.
- A clear number that tells you exactly how close "close" actually is.
- One repeatable rule, not a different line every time someone redraws it.

Here is how it might start. You do not need to understand it yet.

```python
days = [10, 24, 40, 55, 70]
heights = [14, 22, 29, 38, 44]
print(len(days))
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Could a line through Visit 1 and Visit 5 alone miss Visit 3 badly?
> - Is there a way to score a line's fit without staring at the chart?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Two people draw two different lines through the same five readings. Can both be "correct"?**
Hint: think about what each line was actually built from.

**2. How could you turn "this line looks about right" into an actual number?**
Hint: consider measuring the gap between the line and every single reading.

**3. If you nudge a line's slope slightly and its total error gets smaller, what should you do next?**
Hint: think about repeating that same nudge again and again.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**What would convince you that a fitted line is truly the best one, not only a reasonable-looking one?**</span>
>
> And how might a computer check that, without ever drawing a single chart?
