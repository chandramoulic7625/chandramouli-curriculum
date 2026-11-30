## <span style="color:#2F7DDE">Snack App: Ingest, Clean, Explore</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Snack App: Ingest, Clean, Explore"]
  Q["<b>The Big Question</b><br/><i>What would it take to turn a one-person favor into something a whole street can use safely, every day?</i>"]
  CV["<b>Course use case</b><br/>Packaging the restaurant pipeline from earlier sessions into one script, a hidden key, and a page showing 4 cleaned restaurants"]
  RL["<b>Real-world example</b><br/>A shared neighborhood tool shed with a sign-up sheet pinned by the door"]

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

Have you ever wondered how a shared tool shed stays organised? Ten neighbors drop tools off and pick them up on their own schedule.

By the end of this session, you will be able to:

- <span style="color:#D9660B">**List**</span> the fixed order a hand-off checklist always follows, so two different neighbors running it get the same result.
- <span style="color:#D9660B">**Explain**</span> why a shed's spare-key code belongs in a separate, hidden note rather than on the sign-up sheet everyone reads.
- <span style="color:#D9660B">**Determine**</span> which exact version of a shared tool list keeps everyone's shed working the same way a year from now.
- <span style="color:#D9660B">**Apply**</span> a rule that stops one broken tool's entry from shutting down sign-ups for every other tool.
- <span style="color:#D9660B">**Build**</span> a one-page sign-up sheet that updates itself the moment someone changes what they are filtering for.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> converting a notebook into a script, .env configuration, requirements.txt, try/except error handling, Streamlit.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

At first, you lend your own drill from memory, one favor at a time. You scrawl a name on a scrap of paper by the door, in whatever order people happen to knock. One week, a neighbor copies your note down wrong. A hedge trimmer with a cracked handle gets handed out anyway, because nothing on the sheet flagged it.

A **pipeline** means a fixed, repeatable series of steps that always run in the same order.

This session turns that same gather-clean-share habit from earlier sessions into one dependable system.

> <span style="color:#2F7DDE">**Think about it:**</span> What is the real difference between a one-time favor and a system the whole street can rely on?

---

### <span style="color:#2F7DDE">Tool Shed Puzzle</span>

Here is this week's sign-up sheet, pinned by the shed door.

| Tool | Condition Rating | Currently Borrowed By |
|:--:|:--:|:--:|
| Drill | 4.5 | — |
| Ladder | 3.8 | Rohit |
| Hedge Trimmer | 2.1 | — |
| Wheelbarrow | 4.8 | — |

<span style="color:#D9660B">**What you want to happen:**</span>

- Anyone can see which tools are free right now, without texting you directly.
- A tool rated too low for safe use never shows up as "available."
- If one entry on the sheet is broken, the rest of the list still works fine.

Here is how it might start. You do not need to understand it yet.

```python
tools = [{"name": "Wheelbarrow", "rating": 4.8}, {"name": "Hedge Trimmer", "rating": 2.1}]
available = [t for t in tools if t["rating"] >= 3.0]
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Where should the shed's spare-key code live, if not on the sheet everyone reads?
> - What should happen to the rest of the list if one tool's entry is broken?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. If a hand-written sign-up order could get copied wrong by a neighbor, what would stop that from happening again?**
Hint: think about turning the steps into something that runs the same way every time, no matter who repeats it.

**2. Where is the safest place to write down a code that only neighbors should see?**
Hint: think about keeping it off the one sheet that everyone, including strangers, could read.

**3. If one tool's listing on the sheet is broken, should checking the other tools still work?**
Hint: think about what should happen to the rest of a list when a single entry in it fails.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**What would it take to turn a handwritten sign-up sheet into something that runs itself?**</span>
>
> Keep an eye out for how today's session answers this with the Snack App.
