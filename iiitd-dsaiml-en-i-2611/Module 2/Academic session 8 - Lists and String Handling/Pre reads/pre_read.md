## <span style="color:#2F7DDE">Lists and String Handling</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Lists and String Handling"]
  Q["<b>The Big Question</b><br/><i>How do you pick, rank and tidy items kept in order?</i>"]
  CV["<b>Course use case</b><br/>Ranking 6 quiz scores and cleaning learner names typed into a sign-up form"]
  RL["<b>Real-world example</b><br/>Keeping your colony cricket team's season scores and player names tidy"]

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

Have you ever wondered how a team scorer finds the top 3 innings of a whole season?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Use**</span> positions from the front and the back to pick the first and last match score.
- <span style="color:#D9660B">**Apply**</span> a start, stop and step to pull out every other match of the season.
- <span style="color:#D9660B">**Demonstrate**</span> adding one new score, then a batch of 3 scores, to the season list.
- <span style="color:#D9660B">**Solve**</span> the scorer's question: which 3 scores are the highest?
- <span style="color:#D9660B">**Determine**</span> the season year hidden inside a jersey code like CT-2026-07.
- <span style="color:#D9660B">**Build**</span> a tidy player list from names typed as "  rohit " and "ROHIT".

> <span style="color:#2F7DDE">**Topics you will meet:**</span> lists and indexing, list slicing, append and extend, sorting a list, string slicing, and string methods.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

You keep score for your colony cricket team. Every match adds a new score to the season.

Players type their own names in the team group. One types "  rohit ", another types "ROHIT". Your sheet now shows 2 Rohits.

A <span style="color:#D9660B">**list**</span> means a set of items kept in a fixed order, each with a position number.

In your course, you will rank learner scores and clean names before you count them.

> <span style="color:#2F7DDE">**Think about it:**</span> How would you tell the computer that "ROHIT" and "  rohit " are the same player?

---

### <span style="color:#2F7DDE">The Cricket Scorer Puzzle</span>

Here are Rohit's scores from his first 5 matches.

| Match | Opponent | Runs |
|:-----:|:--------:|:----:|
| 1 | Green Park | 45 |
| 2 | Lake View | 12 |
| 3 | Sunrise XI | 78 |
| 4 | Hill Top | 30 |
| 5 | River Side | 61 |

<span style="color:#D9660B">**What you want to happen:**</span>

- Read the first and the latest score in one line.
- Show the top 3 scores, highest first.
- Count "  rohit " and "ROHIT" as one player.

Here is how it might start. You do not need to understand it yet.

```python
scores = [45, 12, 78, 30, 61]
print(scores[0], scores[-1])
print(sorted(scores, reverse=True)[:3])
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Why would the first score sit at position 0, not position 1?
> - What do you think the minus sign in scores[-1] means?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Which match number holds Rohit's highest score?**
Hint: Scan the Runs column for the biggest number.

**2. If a 6th match adds 52 runs, where should that score go?**
Hint: Think about where the newest match sits in the season.

**3. Which 2 changes make "  rohit " look exactly like "Rohit"?**
Hint: Look at the spaces first, then the capital letters.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**How does a computer find, rank and clean items when each one only has a position?**</span>
>
> And what changes when those items are letters instead of numbers?
