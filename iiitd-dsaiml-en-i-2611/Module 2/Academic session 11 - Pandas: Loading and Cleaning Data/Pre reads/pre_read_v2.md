## <span style="color:#2F7DDE">Pandas: Loading and Cleaning Data</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Pandas: Loading and Cleaning Data"]
  Q["<b>The Big Question</b><br/><i>How do you clean a messy table without losing rows you need?</i>"]
  CV["<b>Course use case</b><br/>Clean an 8-learner quiz file and report that 8 rows became 6"]
  RL["<b>Real-world example</b><br/>A school library's borrowing sheet with blanks and the word lost in the fine column"]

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

Have you ever wondered why a downloaded sheet sometimes opens as one long jumbled column?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Identify**</span> the number of rows in a table, its column names and the type of value in each.
- <span style="color:#D9660B">**Use**</span> the file's real separator so a jumbled export opens as a proper table.
- <span style="color:#D9660B">**Apply**</span> a rule that keeps only the books kept for more than 14 days.
- <span style="color:#D9660B">**Demonstrate**</span> how a fine column stored as text becomes numbers you can add.
- <span style="color:#D9660B">**Determine**</span> the number of rows you lose when you remove blanks, and report that number.
- <span style="color:#D9660B">**Write**</span> clear column names, such as return date in place of dt_ret.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> read_csv, DataFrame checks, filtering, column types, missing values, and renaming.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

Mrs Kulkarni runs the school library. Her borrowing sheet has 200 rows, and she wants the total of unpaid fines. One fine cell says "lost" instead of a number. Other cells are empty. Her sum comes out wrong, and she cannot see why.

A <span style="color:#D9660B">**DataFrame**</span> means a table in Python, with named columns and numbered rows.

In this course, almost every dataset you meet will need this cleaning before any analysis.

> <span style="color:#2F7DDE">**Think about it:**</span> If she deletes every row with a blank, how will she know who she left out?

---

### <span style="color:#2F7DDE">The Library Sheet Puzzle</span>

Here are four rows from the borrowing sheet.

| Book | Student | Days kept | Fine (₹) |
|:----:|:----:|:----:|:----:|
| The Jungle Book | Aarav | 21 | 35 |
| Wings of Fire | Diya | 9 | 0 |
| Malgudi Days | (blank) | 30 | lost |
| Panchatantra | Kabir | 16 | (blank) |

<span style="color:#D9660B">**What you want to happen:**</span>

- The fine column holds only numbers, so the total adds up.
- The list shows only books kept for more than 14 days.
- The report states the number of rows removed, and why.

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Should "lost" become a blank, or a fine of the book's full price?
> - Is a row with no student name still worth keeping?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Which of the four books were kept for more than 14 days?**
Hint: Compare each number in the days column with 14.

**2. If you remove every row with a blank, which rows are left?**
Hint: Look for empty cells in each row, not each column.

**3. Why can't the fine column be added up as it is?**
Hint: Look for a cell that is not a number.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**When you clean a table, how do you show what the cleaning cost you?**</span>
>
> Which rows would you keep even though one cell is empty?
