## <span style="color:#2F7DDE">Cross-Validation & Final Model Selection</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Cross-Validation &amp; Final Model Selection"]
  Q["<b>The Big Question</b><br/><i>If one test can mislead you, how many tests does it take before you can trust the result?</i>"]
  CV["<b>Course use case</b><br/>Deciding whether a 100-tree forest truly beats a simpler model at flagging cancelled Patna orders</br>"]
  RL["<b>Real-world example</b><br/>A single taste test deciding which of two recipes a restaurant should keep"]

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

Have you ever wondered whether one single taste test proves a recipe is the winner?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Apply**</span> repeated testing instead of trusting a single trial.
- <span style="color:#D9660B">**Compare**</span> two recipes using the exact same tasters and the exact same conditions.
- <span style="color:#D9660B">**Interpret**</span> how much a recipe's scores swing from one tasting to the next.
- <span style="color:#D9660B">**Justify**</span> a final choice using both the score and how complicated a recipe is to make.
- <span style="color:#D9660B">**Write**</span> the winning recipe down so it can be reused without redoing the whole test.
- <span style="color:#D9660B">**Explain**</span> that choice to someone who was not at any of the tastings.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> k-fold cross-validation, fold scores, score spread, metric tables, model selection, and saving a model.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

A restaurant owner runs one taste test and a new recipe wins. She rolls it out immediately. A week later, a different panel of tasters prefers the old recipe instead. Nothing about either recipe changed — only who tasted it, and when.

<span style="color:#D9660B">**Cross-validation**</span> is the fix. It tests every candidate repeatedly, on different groups, and judges by the average and the spread, not one result.

In your course, this same repeated-testing idea decides something important. Does a complex cancellation-flagging model genuinely beat a simpler one, or did it only get lucky once?

> <span style="color:#2F7DDE">**Think about it:**</span> if a recipe wins 3 of 5 tastings and loses the rest, has it actually won?

---

### <span style="color:#2F7DDE">The Recipe Showdown Puzzle</span>

A restaurant runs 5 separate tasting panels, each scoring two candidate recipes out of 10.

| Panel | Recipe A score | Recipe B score |
|:------:|:----------:|:----------:|
| Panel 1 | 9 | 6 |
| Panel 2 | 4 | 7 |
| Panel 3 | 5 | 6 |
| Panel 4 | 8 | 8 |
| Panel 5 | 6 | 6 |

<span style="color:#D9660B">**What you want to happen:**</span>

- A fair test: both recipes judged by the same 5 panels, not different ones.
- A single number that fairly sums up 5 separate scores, not only the best one.
- A way to tell whether one recipe's lead is real, or within normal panel-to-panel noise.

Here is how it might start. You do not need to understand it yet.

```python
recipe_a = [9, 4, 5, 8, 6]
print(sum(recipe_a) / len(recipe_a))
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Recipe A's scores swing from 4 to 9. Does that swing matter as much as its average?
> - If the two averages are close, what should decide the winner: taste, or ease of cooking?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Why judge both recipes on the same 5 panels instead of 5 panels for each recipe separately?**
Hint: think about whether a kinder panel could unfairly favor one recipe.

**2. If Recipe A scores slightly higher on average but swings more between panels, which recipe would you trust more?**
Hint: a high average built on wild swings is a riskier bet than a steady, lower one.

**3. Once a recipe wins fairly, what should happen to it so the kitchen never has to redo this whole test?**
Hint: think about writing the winning recipe down in one place, for anyone to reuse.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**If two models score almost the same on average, what should break the tie?**</span>
>
> And how would you say that choice out loud to someone who has never seen a fold score?
