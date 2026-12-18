## <span style="color:#2F7DDE">Descriptive Statistics</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Descriptive Statistics"]
  Q["<b>The Big Question</b><br/><i>Is the average always the typical number?</i>"]
  CV["<b>Course use case</b><br/>Print 16 minutes, not 20.9, as a chai shop's delivery promise"]
  RL["<b>Real-world example</b><br/>Timing your bus ride to college for one week, with one rainy-day jam"]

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

Have you ever wondered why one rainy day makes your average commute look so long?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Describe**</span> whether your ride times lean towards long trips or short ones.
- <span style="color:#D9660B">**Interpret**</span> a spread of 3 minutes in plain words about your bus ride.
- <span style="color:#D9660B">**Calculate**</span> the average, the middle and the most common ride time from 5 days.
- <span style="color:#D9660B">**Determine**</span> how widely your ride times spread, and where the middle half of them sits.
- <span style="color:#D9660B">**Estimate**</span> how unusual the 58-minute rainy ride is compared with a usual trip.
- <span style="color:#D9660B">**Justify**</span> whether the average or the middle value should be your typical ride time.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> mean, median and mode, range and standard deviation, quartiles and IQR, z-scores, and skew.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

You time your bus ride to college for one week. Four days take about 23 minutes. On Friday it pours, and the bus is stuck for 58 minutes. You add all five times and divide by five. The answer says your ride takes over 30 minutes, which feels wrong.

The <span style="color:#D9660B">**median**</span> means the middle value once you sort your times from shortest to longest.

In this course, every dataset you explore starts with these few summary numbers.

> <span style="color:#2F7DDE">**Think about it:**</span> Which single number would you tell a friend who asks how long your ride takes?

---

### <span style="color:#2F7DDE">The Bus Ride Puzzle</span>

Here are your ride times for one week.

| Day | Minutes |
|:----:|:----:|
| Monday | 22 |
| Tuesday | 24 |
| Wednesday | 23 |
| Thursday | 25 |
| Friday (rain) | 58 |

<span style="color:#D9660B">**What you want to happen:**</span>

- One number describes a typical ride honestly.
- A second number says how much the rides usually vary.
- You can say, in numbers, how unusual Friday was.

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Why does one slow day pull the average up so much?
> - Would the middle value change at all if Friday took 90 minutes?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. What is the average of the five ride times?**
Hint: Add all five, then divide by 5.

**2. What is the middle ride time?**
Hint: Sort the five times first, then pick the third one.

**3. Which number would you use to plan when to leave home?**
Hint: Think about which number Friday's rain cannot drag.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**How do you choose one honest number to describe a list that has one extreme value?**</span>
>
> What would you report alongside it, so readers know how much the times vary?
