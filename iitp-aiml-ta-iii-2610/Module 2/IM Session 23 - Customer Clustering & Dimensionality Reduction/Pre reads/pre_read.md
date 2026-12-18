## <span style="color:#2F7DDE">Customer Clustering & Dimensionality Reduction</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Customer Clustering &amp; Dimensionality Reduction"]
  Q["<b>The Big Question</b><br/><i>How do you find groups in data when nobody has labelled them?</i>"]
  CV["<b>Course use case</b><br/>Group 23 food-delivery customers into 3 segments by how they order"]
  RL["<b>Real-world example</b><br/>A gym sorting its 400 members into groups by how they use it"]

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

Have you ever wondered how a gym knows to send you a morning-batch offer and not a weekend one?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Classify**</span> a problem as one with answers to learn from, one without answers, or one learnt from rewards.
- <span style="color:#D9660B">**Interpret**</span> each group's average member as a plain name, such as "weekend regulars".
- <span style="color:#D9660B">**Apply**</span> a grouping method that places similar members together, after putting every habit on one scale.
- <span style="color:#D9660B">**Use**</span> a method that squeezes five member habits into two, for one flat chart.
- <span style="color:#D9660B">**Justify**</span> the number of groups to keep, with a rule you fix before you see the numbers.
- <span style="color:#D9660B">**Judge**</span> the number of summary axes to keep, using a share of information you set in advance.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> unsupervised learning, k-means clustering, the elbow method, segment profiles, and PCA.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

FitZone gym in Indore has 400 members and one offer for everyone. The manager wants three or four offers instead. Nobody has ever marked a member as "morning person" or "weekend only". She has only the habits: visits, usual time, classes and spend.

<span style="color:#D9660B">**Clustering**</span> means placing similar items into groups without being told what the groups are.

In this course, you will group real customers this way, with no label to predict.

> <span style="color:#2F7DDE">**Think about it:**</span> How would you decide whether 3 groups or 4 groups is right?

---

### <span style="color:#2F7DDE">The Gym Members Puzzle</span>

Here are four FitZone members and their monthly habits.

| Member | Visits a month | Usual hour | Classes a month | Spend (₹) |
|:----:|:----:|:----:|:----:|:----:|
| Ananya | 22 | 6 am | 8 | 1,500 |
| Rohit | 6 | 10 am (Sat, Sun) | 0 | 900 |
| Farah | 14 | 7 pm | 12 | 2,400 |
| Vikram | 3 | 6 pm | 0 | 900 |

<span style="color:#D9660B">**What you want to happen:**</span>

- Members with similar habits land in the same group.
- Each group gets a name the manager can use in an offer.
- All groups show up on one flat chart, even with five habits each.

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Why might spend in rupees drown out the number of classes when comparing members?
> - Is "more groups" always a sharper answer?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Which two members look most alike?**
Hint: Compare visits and classes before you compare spend.

**2. What name would you give a group of members like Rohit?**
Hint: Look at when he comes, not only how often.

**3. If you had to draw all 400 members on one sheet of paper, what would you plot?**
Hint: A sheet has only two directions: across and up.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**Without any labels, how do you prove your groups are real and not a guess?**</span>
>
> What rule would you write down before you look at the results?
