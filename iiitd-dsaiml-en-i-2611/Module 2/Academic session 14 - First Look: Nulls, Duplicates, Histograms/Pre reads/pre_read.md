## <span style="color:#2F7DDE">First Look: Nulls, Duplicates, Histograms</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>First Look: Nulls, Duplicates, Histograms"]
  Q["<b>The Big Question</b><br/><i>What should you check before you trust a new file?</i>"]
  CV["<b>Course use case</b><br/>Check 312 chai shop bills before an investor sees any total"]
  RL["<b>Real-world example</b><br/>A blood donation camp with a sign-in sheet that has gaps and repeats"]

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

Have you ever wondered how one repeated line can spoil a whole report?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Describe**</span> what one line of a sheet stands for: a person, a visit or a day.
- <span style="color:#D9660B">**Remove**</span> lines that were entered twice, and say how many there were.
- <span style="color:#D9660B">**Calculate**</span> the share of blanks in every column, and put the worst first.
- <span style="color:#D9660B">**Fill**</span> a missing number with a sensible middle value.
- <span style="color:#D9660B">**Build**</span> a chart that shows how many values fall in each range.
- <span style="color:#D9660B">**Interpret**</span> that chart in one clear sentence.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> grain, duplicate rows, missing values, mean and median filling, histograms, bin width, and skew.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

Nurse Teresa runs a blood donation camp in Nashik. At the end of the day, the sheet has 84 lines. But the fridge holds only 79 bags. Some donors signed in at two desks. Some weights are blank. The hospital wants the numbers by 6 pm.

A <span style="color:#D9660B">**histogram**</span> means a chart that counts how many values fall into each range.

In this course, every new file gets this first look before anyone calculates a total.

> <span style="color:#2F7DDE">**Think about it:**</span> How could Teresa tell a donor who was entered twice from two donors with the same name?

---

### <span style="color:#2F7DDE">The Donor Sheet Puzzle</span>

Here are five lines from the camp sheet.

| Donor no. | Name | Age | Weight (kg) | Time |
|:----:|:----:|:----:|:----:|:----:|
| 31 | R. Pawar | 24 | 61 | 10:05 |
| 32 | S. Khan | 45 | | 10:10 |
| 31 | R. Pawar | 24 | 61 | 10:05 |
| 33 | R. Pawar | 52 | 78 | 10:20 |
| 34 | M. Dsouza | 23 | 55 | 10:25 |

<span style="color:#D9660B">**What you want to happen:**</span>

- Each donor is counted once.
- Nobody is removed only because a name looks the same.
- The hospital sees which ages came, and how many blanks the sheet has.

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Is a blank weight the same as a weight of zero?
> - Would the average age describe a camp of college students and retired people?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. How many different donors are in the table?**
Hint: Compare whole lines, not only names.

**2. What would you write for S. Khan's missing weight, if you had to?**
Hint: Think about a typical donor, and whether to mark your guess.

**3. The camp had many donors aged 20 to 25 and many aged 50 to 55. How would a chart of ages look?**
Hint: Picture the bars. Where would there be a gap?

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**What is the first question you should ask about any new table?**</span>
>
> Which mistake would worry you more: a blank that everyone can see, or a repeat that nobody notices?
