## <span style="color:#2F7DDE">Data Preparation for ML</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Data Preparation for ML"]
  Q["<b>The Big Question</b><br/><i>What must happen to messy data before a model can learn from it?</i>"]
  CV["<b>Course use case</b><br/>Preparing 126 Patna food orders so a model can predict delivery time"]
  RL["<b>Real-world example</b><br/>Cleaning a city 10K run's sign-up sheet so organisers can predict finish times"]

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

Have you ever wondered why a race sign-up sheet lists one runner twice?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Explain**</span> why organisers must not peek at test runners' times while setting averages.
- <span style="color:#D9660B">**Use**</span> a separate yes-or-no column for each home city: Pune, Nashik and Satara.
- <span style="color:#D9660B">**Apply**</span> one shared scale so heights in centimetres and weights in kilograms compare fairly.
- <span style="color:#D9660B">**Determine**</span> which of Aarav's 2 sign-ups to keep when they differ in one box.
- <span style="color:#D9660B">**Justify**</span> filling in 2 blank heights but removing a column that is 70 percent empty.
- <span style="color:#D9660B">**Build**</span> one fixed sequence of cleaning steps that runs the same way every year.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> missing values, duplicates, one-hot encoding, standardisation, the leakage guard, and a scikit-learn Pipeline.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

Your city's 10K run wants to predict each runner's finish time. The sign-up sheet arrives full of gaps.

Aarav signed up twice. Two heights are blank. Most runners skipped the "best 5K time" box.

<span style="color:#D9660B">**Data preparation**</span> means cleaning and converting raw records into numbers a model can learn from.

In your course, you will prepare food-order data before any model touches it.

> <span style="color:#2F7DDE">**Think about it:**</span> Should a blank box be filled in, or should the whole column go?

---

### <span style="color:#2F7DDE">The 10K Sign-Up Puzzle</span>

Here are 5 rows from the sign-up sheet.

| Name | Home city | Height (cm) | Weight (kg) | Best 5K time |
|:----:|:-----:|:-----------:|:-----------:|:-------------------:|
| Aarav | Pune | 172 | 68 | blank |
| Aarav | Pune | 172 | 68 | 26 min |
| Diya | Nashik | blank | 55 | blank |
| Kabir | Satara | 180 | 74 | blank |
| Meera | Nashik | 160 | blank | 29 min |

<span style="color:#D9660B">**What you want to happen:**</span>

- Each runner appears once.
- Home cities become numbers without ranking one city above another.
- The prediction is tested on runners never used for practice.

Here is how it might start. You do not need to understand it yet.

```python
import pandas as pd
sheet = pd.DataFrame({"name": ["Aarav", "Aarav", "Diya"], "height_cm": [172, 172, None]})
print(sheet.duplicated().sum(), sheet["height_cm"].isna().sum())
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Should Pune, Nashik and Satara become 1, 2 and 3?
> - Is a height of 172 bigger than a weight of 68 in a way that matters?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Which of Aarav's 2 rows would you keep, and why?**
Hint: Compare the last column of both rows.

**2. Would you fill in the "best 5K time" column or drop it?**
Hint: Count the blank boxes in that column.

**3. Why should organisers set the average height before seeing the test runners?**
Hint: Think about what "unseen" means for a fair test.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**How do you clean data without letting the test answers sneak into practice?**</span>
>
> And how do you make the same cleaning happen every single time?
