## <span style="color:#2F7DDE">Joining and Summarising Tables for Analysis</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Joining and Summarising Tables for Analysis"]
  Q["<b>The Big Question</b><br/><i>How do two separate lists answer one money question together?</i>"]
  CV["<b>Course use case</b><br/>Match 14 store orders to customers and products to find the top region by revenue"]
  RL["<b>Real-world example</b><br/>A chai stall owner reading a monthly credit book for regular customers"]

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

Have you ever wondered how a chai stall owner tracks who owes what?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Determine**</span> the month's total credit, the average entry and the largest entry in one line.
- <span style="color:#D9660B">**Use**</span> a shared customer number to put a name next to every credit entry.
- <span style="color:#D9660B">**Apply**</span> a check that finds regulars with no entry at all this month.
- <span style="color:#D9660B">**Calculate**</span> the credit owed by each lane of the colony.
- <span style="color:#D9660B">**Solve**</span> one owner's question with one instruction that matches, filters and adds.
- <span style="color:#D9660B">**Examine**</span> a map of the two lists to decide which list and which shared number a question needs.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> schema diagrams, INNER JOIN, LEFT JOIN, IS NULL, COUNT, SUM, AVG, MIN, MAX and GROUP BY.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

Raju's chai stall regulars drink on credit and pay at the month's end. One page lists each regular's number, name and lane. Another page lists every credit entry, with only the regular's number. On the 30th, Raju must add the entries by person and by lane.

A <span style="color:#D9660B">**join**</span> means matching rows from two tables through a shared column, like a regular's number.

In this course, the answers a manager asks for almost always sit across two or three tables.

> <span style="color:#2F7DDE">**Think about it:**</span> How would Raju spot a regular who has stopped coming?

---

### <span style="color:#2F7DDE">The Chai Stall Puzzle</span>

Here is Raju's credit page for one week. In Lane A live regulars 1 Anil and 4 Deepa. In Lane B live 2 Bhavna and 3 Chotu.

| Entry | Regular number | Day | Amount (₹) |
|:----:|:----:|:----:|:----:|
| E1 | 1 | Monday | 40 |
| E2 | 2 | Monday | 60 |
| E3 | 1 | Wednesday | 30 |
| E4 | 3 | Thursday | 20 |
| E5 | 2 | Saturday | 50 |

<span style="color:#D9660B">**What you want to happen:**</span>

- Every entry shows the regular's name, not only a number.
- Raju sees one total for Lane A and one for Lane B.
- Raju learns that Deepa, regular 4, has not come this week.

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - How could a list of entries show the name of someone who has no entry?
> - Should Bhavna's two entries count as one row or two in her total?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. What is Anil's total credit this week?**
Hint: Find every entry with regular number 1.

**2. Which lane owes more this week, A or B?**
Hint: Put the entries into two piles, then add each pile.

**3. To answer "Who in Lane B owes the most?", which pages do you need?**
Hint: Check where the name lives and where the amount lives.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**When one page has the names and another has the money, how do you read them as one?**</span>
>
> What should happen to a regular who has no money entry at all?
