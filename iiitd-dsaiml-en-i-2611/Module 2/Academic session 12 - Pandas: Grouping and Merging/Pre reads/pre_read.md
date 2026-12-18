## <span style="color:#2F7DDE">Pandas: Grouping and Merging</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Pandas: Grouping and Merging"]
  Q["<b>The Big Question</b><br/><i>How do two separate lists answer one question together?</i>"]
  CV["<b>Course use case</b><br/>Join 12 quiz scores to an 8-learner roster and find the top city per quiz"]
  RL["<b>Real-world example</b><br/>An aunt collecting Diwali sweet orders from four families"]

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

Have you ever wondered how a sweet shop totals orders when the addresses sit in a different book?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Explain**</span> how a long list is split into groups, totalled, then put back together.
- <span style="color:#D9660B">**Calculate**</span> the total boxes ordered for each sweet, such as kaju katli or ladoo.
- <span style="color:#D9660B">**Determine**</span> three numbers per family in one step: boxes, rupees and the largest order.
- <span style="color:#D9660B">**Use**</span> a shared family ID to bring each family's address into the order list.
- <span style="color:#D9660B">**Compare**</span> four ways of joining two lists by which families survive each one.
- <span style="color:#D9660B">**Build**</span> a family-by-sweet table that shows every total at a glance.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> split-apply-combine, groupby, multi-column aggregation, merge, join types, and pivot_table.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

Every Diwali, your aunt collects sweet orders from four families. The orders arrive on one list, with only a family ID. The addresses sit in a separate address book. The shop wants a total for each sweet. The delivery boy wants an address for each order.

A <span style="color:#D9660B">**merge**</span> means joining two tables by matching a shared column, like a family ID.

In this course, real answers often need two tables, so grouping and joining come up every week.

> <span style="color:#2F7DDE">**Think about it:**</span> What should happen to an order whose family is missing from the address book?

---

### <span style="color:#2F7DDE">The Diwali Sweets Puzzle</span>

Here is the order list. The address book has families F1, F2 and F3, but not F4.

| Order | Family ID | Sweet | Boxes |
|:----:|:----:|:----:|:----:|
| O1 | F1 | Kaju katli | 2 |
| O2 | F2 | Ladoo | 3 |
| O3 | F1 | Ladoo | 1 |
| O4 | F4 | Soan papdi | 2 |
| O5 | F3 | Kaju katli | 1 |

<span style="color:#D9660B">**What you want to happen:**</span>

- The shop sees one total for each sweet.
- Every order carries its family's address, where one exists.
- Your aunt sees which order has no address, before delivery day.

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - How would you total the ladoo boxes without adding them one by one?
> - Should order O4 stay in the delivery list or drop out?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. What number of boxes of each sweet does the shop need to pack?**
Hint: Group the orders by sweet, then add the boxes in each group.

**2. Which family ordered the most boxes in total?**
Hint: Group by family this time, not by sweet.

**3. After matching orders to addresses, which orders have an address?**
Hint: Check each family ID against F1, F2 and F3.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**When two lists don't match perfectly, who decides which rows survive?**</span>
>
> How would you show the shop the missing address without losing the order?
