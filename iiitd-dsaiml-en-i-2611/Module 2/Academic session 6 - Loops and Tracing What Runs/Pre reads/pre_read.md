## <span style="color:#2F7DDE">Loops and Tracing What Runs</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Loops and Tracing What Runs"]
  Q["<b>The Big Question</b><br/><i>What exactly makes a repeating check stop, and what happens if it never does?</i>"]
  CV["<b>Course use case</b><br/>A loop that grades one QuizWhiz answer per pass, 6 times, without skipping a question"]
  RL["<b>Real-world example</b><br/>Walking down a row of lockers, checking each one against your assigned number"]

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

Have you ever wondered how you check a whole row of lockers without checking the same one twice?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Identify**</span> the one missing step in a locker-check routine that would make you walk the same hallway forever.
- <span style="color:#D9660B">**Predict**</span> whether a given locker gets marked "checked" or "not mine" before you even open it.
- <span style="color:#D9660B">**Apply**</span> a rule that stops you the moment you find your locker, or skips one someone else is using.
- <span style="color:#D9660B">**Trace**</span> the count of lockers you have checked so far, updating it as you move down the hall.
- <span style="color:#D9660B">**Write**</span> the fixed set of steps that checks every locker in a row, one at a time, without missing any.
- <span style="color:#D9660B">**Build**</span> a routine that keeps checking lockers only for as long as yours has not turned up yet.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> for loops, while loops, break and continue, if/else branching, tracing a loop, infinite loops.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

On your first day at a new building, you are handed a locker number and shown a long hallway. You start at the first locker, check its number, and decide: is this mine, or do I keep walking?

A **loop** means a block of steps that repeats, once per item, until a condition says stop.

This session turns that exact hallway habit into code, using Session 3.1's if/else branches to decide each step.

> <span style="color:#2F7DDE">**Think about it:**</span> What would happen if you forgot to move to the next locker after checking one?

---

### <span style="color:#2F7DDE">Locker Hallway Puzzle</span>

Here is tomorrow's hallway, in order.

| Locker | Number Shown | Status |
|:--:|:--:|:--:|
| 1 | 104 | In use |
| 2 | 112 | Empty |
| 3 | 118 | Your locker |
| 4 | 120 | Empty |

<span style="color:#D9660B">**What you want to happen:**</span>

- Each locker gets checked once, in order, without skipping ahead.
- A locker marked "in use" by someone else gets passed over without stopping there.
- Checking stops the instant your own locker turns up.

Here is how it might start. You do not need to understand it yet.

```python
lockers = [104, 112, 118, 120]
checked = 0
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - What should happen to the count of checked lockers once you walk past the one marked "in use"?
> - If the step "move to the next locker" got left out, how often would locker 1 get checked?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. How often does a locker get checked before you reach your own, number 118?**
Hint: think about counting each locker in order, one at a time, from the start.

**2. If locker 1 is marked "in use," should checking it count toward your total, the same as an empty one?**
Hint: think about whether passing over a locker is the same action as checking an empty one.

**3. If you never moved past locker 1, what would checking locker 2 ever look like?**
Hint: think about what has to change before the next locker can be checked at all.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**What is the one step that has to run every single time, or the hallway check never ends?**</span>
>
> Keep an eye out for how today's session answers this with QuizWhiz's grading loop.
