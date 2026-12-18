## <span style="color:#2F7DDE">SQL on Normalised Tables: Create, Load and Query</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>SQL on Normalised Tables: Create, Load and Query"]
  Q["<b>The Big Question</b><br/><i>How do you stop a record book from accepting wrong entries?</i>"]
  CV["<b>Course use case</b><br/>Build a store's customers and orders tables, then load and question 14 July orders"]
  RL["<b>Real-world example</b><br/>A tuition centre keeping its student register and fee receipts"]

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

Have you ever wondered how a tuition centre knows whose fee is still due without flipping every page?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Explain**</span> why the register refuses a fee receipt for a student who never joined.
- <span style="color:#D9660B">**Demonstrate**</span> setting up a register where each column accepts one fixed type of value.
- <span style="color:#D9660B">**Use**</span> one instruction to add three new students to the register.
- <span style="color:#D9660B">**Apply**</span> a fix to one wrong receipt and remove one duplicate, leaving the rest untouched.
- <span style="color:#D9660B">**Determine**</span> which receipts are ₹1,500 or more, showing only the name and amount.
- <span style="color:#D9660B">**Solve**</span> a sorting request: batch first, then the newest student at the top.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> CREATE TABLE, data types, keys, INSERT, UPDATE, DELETE, SELECT, WHERE, ORDER BY and online SQL compilers.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

Meera runs a tuition centre with 40 students and keeps one notebook of students and fee receipts. Last month, a receipt was written for a roll number that does not exist. Another receipt was copied twice, so a parent was asked to pay again. Now Meera wants a register that refuses mistakes like these.

A <span style="color:#D9660B">**table**</span> means a grid where each row is one record and each column holds one type of value.

In this course, every business report you pull starts from tables built and checked this way.

> <span style="color:#2F7DDE">**Think about it:**</span> What rule would have stopped the receipt for a roll number that does not exist?

---

### <span style="color:#2F7DDE">The Tuition Centre Puzzle</span>

Here are four fee receipts from Meera's notebook. Her student list has roll numbers 11 to 50.

| Receipt | Roll number | Month | Amount (₹) |
|:----:|:----:|:----:|:----:|
| R1 | 12 | July | 1,500 |
| R2 | 27 | July | 1,200 |
| R3 | 27 | July | 1,200 |
| R4 | 63 | July | 1,500 |

<span style="color:#D9660B">**What you want to happen:**</span>

- A receipt for roll number 63 is refused, because no such student exists.
- The duplicate receipt R3 is removed, and R2 stays.
- Meera sees the July receipts of ₹1,500 or more in one step.

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - How could the register tell R2 and R3 apart, when every value matches?
> - Should "₹1,500 or more" include a receipt of exactly ₹1,500?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Which column should never be left blank on a receipt?**
Hint: Think about what a receipt is useless without.

**2. If you remove a student, what should happen to their old receipts?**
Hint: Picture a receipt that points to nobody.

**3. Two students joined on the same day in the same batch. Who goes first in the list?**
Hint: Pick a second column to break the tie.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**How do you change one wrong record without touching the other 39?**</span>
>
> What would happen if you forgot to say which record?
