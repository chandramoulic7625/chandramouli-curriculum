## <span style="color:#2F7DDE">Prompting Patterns: Chaining Critique and Personas</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Prompting Patterns: Chaining Critique and Personas"]
  Q["<b>The Big Question</b><br/><i>How do you get a strong first draft from AI every single time?</i>"]
  CV["<b>Course use case</b><br/>Reusing one saved request to write 12 monthly sales-report summaries"]
  RL["<b>Real-world example</b><br/>Writing notices for your 48-flat housing society as its new secretary"]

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

Have you ever wondered why your housing society's notices always sound either too strict or too vague?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Apply**</span> a role like "friendly society secretary" to change the words the chatbot picks.
- <span style="color:#D9660B">**Use**</span> a 5-point checklist so the chatbot checks and fixes its own notice.
- <span style="color:#D9660B">**Demonstrate**</span> how one chatbot reply becomes the starting point of your next request.
- <span style="color:#D9660B">**Plan**</span> which approach fits a notice email, a vendor search and the Diwali event.
- <span style="color:#D9660B">**Build**</span> a saved request with blanks for the date, the amount and the event name.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> role-based prompting, self-critique, prompt chaining, prompt templates, and email, research and planning examples.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

You became secretary of your 48-flat housing society. Every month you send a maintenance notice. You also find vendors and plan the Diwali event.

Your first AI notice sounded like a bank warning. Residents complained. Next month you typed the whole request again from memory.

A <span style="color:#D9660B">**prompt pattern**</span> means a tested way of asking that you can reuse for the same type of job.

In your course, you will reuse prompt patterns to write repeat reports from new data each month.

> <span style="color:#2F7DDE">**Think about it:**</span> What would change if the chatbot knew it was writing as a friendly neighbour?

---

### <span style="color:#2F7DDE">The Society Secretary Puzzle</span>

Here are 4 jobs on your list this month.

| Job | Type of work | How often |
|:---:|:------------:|:---------:|
| Maintenance notice of Rs 2,500 due 10 January | Email | Every month |
| Water-tank cleaning vendor | Research | Twice a year |
| Diwali event for 120 residents | Planning | Once a year |
| Lift repair update | Email | When needed |

<span style="color:#D9660B">**What you want to happen:**</span>

- Notices sound polite but firm, and stay under 80 words.
- The chatbot catches a missing due date before residents do.
- Next month's notice takes 2 minutes, not 20.

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Could the chatbot spot its own mistakes if you gave it a checklist?
> - Could the vendor shortlist from one request feed straight into the next request?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Who should the chatbot pretend to be for the maintenance notice?**
Hint: Think about who residents listen to without feeling scolded.

**2. Which 3 checks would you want every notice to pass?**
Hint: Look at the due date, the amount and the length.

**3. Which job in the table is worth saving as a fill-in-the-blanks request?**
Hint: Look at the "How often" column.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**Can a chatbot review and fix its own work if you tell it what to look for?**</span>
>
> And which of your weekly tasks would you turn into a saved request first?
