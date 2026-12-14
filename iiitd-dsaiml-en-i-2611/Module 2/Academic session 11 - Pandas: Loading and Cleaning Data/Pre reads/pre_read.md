## <span style="color:#2F7DDE">Pandas: Loading and Cleaning Data</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Pandas: Loading and Cleaning Data"]
  Q["<b>The Big Question</b><br/><i>When you tidy up a messy table, how do you know what you threw away?</i>"]
  CV["<b>Course use case</b><br/>Turning a messy QuizWhiz results file into a table you can trust</br>"]
  RL["<b>Real-world example</b><br/>A shop owner fixing a month of handwritten sales before adding them up</br>"]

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

Have you ever opened a shared sheet and found blank cells, odd column names and a word where a number should be?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Load**</span> a data file into a proper table in Python.
- <span style="color:#D9660B">**Identify**</span> how many rows a table has, what its columns are called and what type each one holds.
- <span style="color:#D9660B">**Filter**</span> a table down to only the rows you need.
- <span style="color:#D9660B">**Convert**</span> a column that was stored as the wrong type.
- <span style="color:#D9660B">**Remove**</span> missing values and report how many rows that cost you.
- <span style="color:#D9660B">**Rename**</span> unclear columns so that anyone can read them.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> CSV files, DataFrames, filtering rows, column types, missing values, and renaming columns.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

Think of a small shop where three people write down sales in the same notebook. One writes "250", another writes "two hundred", and the third forgets to fill in the price. Before anyone can add up the month, someone has to fix the notebook.

Data files have the same problem. <span style="color:#D9660B">**Pandas**</span> is a Python tool for working with tables. It opens the file, shows you what is inside and helps you fix it.

In your course, you will do this with a QuizWhiz results file. Once the table is clean, you can trust the answers you get from it.

> <span style="color:#2F7DDE">**Think about it:**</span> if the shop owner simply tore out every page with a mistake, would the monthly total still be right?

---

### <span style="color:#2F7DDE">The Sales Notebook Puzzle</span>

A shop has typed its notebook into a file. Here are five of the rows.

| Item | Prc | Qty |
|:------:|:----------:|:----------:|
| Rice | 60 | 2 |
| Oil | 145 | |
| Soap | free | 1 |
| Tea | 120 | 3 |
| Salt | | 4 |

<span style="color:#D9660B">**What you want to happen:**</span>

- A list of only the items that cost more than 100.
- A price column that Python can do maths with.
- A decision about the rows with blanks, and an honest note about what was removed.

Here is how it might start. You do not need to understand it yet.

```python
import pandas as pd
sales = pd.read_csv("sales.csv")
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Is "free" the same as 0, or the same as a blank?
> - If you delete every row with a problem, how many of the five are left?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Why might one word in a price column cause trouble for the whole column?**
Hint: think about what happens when you try to add a word to a number.

**2. If you only want to count how many items were sold, does a missing price matter?**
Hint: consider which column your question actually uses.

**3. What would a new person in the shop think "Prc" means?**
Hint: think about who else will read the table after you.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**When a report says "based on all our customers", what would you ask before believing it?**</span>
>
> And how could the person who wrote it prove it to you?
