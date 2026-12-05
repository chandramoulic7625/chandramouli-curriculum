## <span style="color:#2F7DDE">How Data and Programming Power Data Science</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>How Data and Programming Power Data Science"]
  Q["<b>The Big Question</b><br/><i>How can past sales tell a kitchen what to cook tomorrow?</i>"]
  CV["<b>Course use case</b><br/>Watching a Colab notebook turn 8 food orders into a chart and a 32-minute delivery estimate"]
  RL["<b>Real-world example</b><br/>A school canteen deciding the number of samosas to fry each morning"]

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

Have you ever wondered how a canteen decides the number of samosas to fry before the first bell?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Name**</span> the 4 ingredients the canteen needs to guess tomorrow's samosa count.
- <span style="color:#D9660B">**Describe**</span> how a program reads 200 days of sales and hands back one number.
- <span style="color:#D9660B">**Explain**</span> why a program beats a notebook once the sales slips cover 2 years.
- <span style="color:#D9660B">**Summarise**</span> the 5 stages from collecting sales slips to telling the cook a number.
- <span style="color:#D9660B">**Examine**</span> a food delivery app's time estimate to spot the data and programs at each stage.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> data science, programs that read data, scale, speed and repeatability, and the data science pipeline.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

Your school canteen fries 200 samosas every morning. On Tuesday they sold out by 11:40.

On Friday, 80 went cold in the tray. The owner keeps every sales slip in a drawer.

Tomorrow's number is hiding in those slips.

<span style="color:#D9660B">**Data science**</span> means using data, programs, maths and business sense together to make decisions.

In your course, you will watch a program turn past food orders into a delivery-time estimate.

> <span style="color:#2F7DDE">**Think about it:**</span> What would you need besides the slips to make a fair guess?

---

### <span style="color:#2F7DDE">The School Canteen Puzzle</span>

Here is last week's samosa record.

| Day | Fried | Sold | Left over |
|:---:|:-----:|:----:|:---------:|
| Monday | 200 | 180 | 20 |
| Tuesday | 200 | 200 | 0 |
| Wednesday | 200 | 150 | 50 |
| Thursday | 200 | 195 | 5 |
| Friday | 200 | 120 | 80 |

<span style="color:#D9660B">**What you want to happen:**</span>

- Fewer samosas go cold in the tray.
- No student leaves hungry before noon.
- The guess is ready by 7 am every day.

Here is how it might start. You do not need to understand it yet.

```python
sold = [180, 200, 150, 195, 120]
print(sum(sold) / len(sold))
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Why might Friday sell so few samosas?
> - Would 5 days of slips be enough to trust a guess?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. What else, besides past sales, could help guess tomorrow's count?**
Hint: Think about the school calendar.

**2. How long would 2 years of slips take to add up by hand?**
Hint: Picture 400 school days of paper slips.

**3. What must happen to the slips before anyone trusts the numbers?**
Hint: Think about a slip with a missing day or a smudged number.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**How do data and programs work together to turn records into a decision?**</span>
>
> And what stages must the records pass through first?
