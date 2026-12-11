## <span style="color:#2F7DDE">NumPy Arrays and Vectorisation</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>NumPy Arrays and Vectorisation"]
  Q["<b>The Big Question</b><br/><i>If a rule applies to every item the same way, why write a loop to say so one item at a time?</i>"]
  CV["<b>Course use case</b><br/>Adding a bonus to every QuizWhiz score, and to a whole results table, in one line each</br>"]
  RL["<b>Real-world example</b><br/>A photo app brightening every pixel in a picture at once, not one pixel at a time</br>"]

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

Have you ever wondered how a photo editor brightens an entire picture instantly, instead of pixel by pixel?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Use**</span> three different ways to bring a module's tools into your code.
- <span style="color:#D9660B">**Build**</span> a NumPy array out of an ordinary Python list.
- <span style="color:#D9660B">**Determine**</span> which values a slice with a step actually pulls out of an array.
- <span style="color:#D9660B">**Write**</span> a single array expression in place of a loop that touches every item.
- <span style="color:#D9660B">**Compare**</span> two equal-sized arrays combined position by position.
- <span style="color:#D9660B">**Predict**</span> whether two differently shaped arrays can even be combined at all.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> importing NumPy, arrays, indexing and slicing, vectorisation, elementwise arithmetic, and broadcasting.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

A photo editor's brighten slider does not loop through a million pixels one at a time. It applies one rule — add this much light — to every pixel together, all at once.

<span style="color:#D9660B">**Vectorisation**</span> is that same idea in code. One operation applies to an entire array of values in a single step, with no loop written at all.

In your course, this same idea applies directly. A bonus gets added to every QuizWhiz score at once, instead of looping through them one by one.

> <span style="color:#2F7DDE">**Think about it:**</span> a photo has a million pixels. How long would brightening it feel if each pixel needed its own step?

---

### <span style="color:#2F7DDE">The Score Sheet Puzzle</span>

A quiz app records 5 learners' raw scores before any bonus is applied.

| Learner | Raw score |
|:------:|:----------:|
| Ira | 72 |
| Omar | 85 |
| Lena | 91 |
| Theo | 64 |
| Sana | 78 |

<span style="color:#D9660B">**What you want to happen:**</span>

- A 5-point bonus added to every single score, without a separate line for each learner.
- A single row of raw scores combined with a second quiz's row, score matched to score.
- A clear answer for whether two differently sized rows of scores can even be combined.

Here is how it might start. You do not need to understand it yet.

```python
raw = [72, 85, 91, 64, 78]
print(raw[0] + 5)
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Could "add 5 to every score" be written once, instead of once per learner?
> - If a second quiz has scores for only 4 learners instead of 5, could the two rows still combine?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Why would adding a bonus one learner at a time become painful with 500 learners instead of 5?**
Hint: think about how long that list of separate lines would get.

**2. What has to be true about two rows of scores before they can be added together, position by position?**
Hint: consider whether the two rows even have the same number of values.

**3. If one small list of bonuses needs to apply across every row of a bigger table, how might that work?**
Hint: think about one row of values being reused across every other row.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**What other everyday tool secretly applies one rule to a thousand values at once, instead of looping through them?**</span>
>
> And how would you notice if it were actually looping under the hood instead?
