## <span style="color:#2F7DDE">Foundations of Data and Data Collection</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Foundations of Data and Data Collection"]
  Q["<b>The Big Question</b><br/><i>How do scattered messages become one table you can count?</i>"]
  CV["<b>Course use case</b><br/>Downloading a public dataset from data.gov.in and collecting 5 classmates' answers with a Google Form"]
  RL["<b>Real-world example</b><br/>Collecting RSVPs from 150 guests for a cousin's wedding"]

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

Have you ever wondered how a family knows the wedding head count by the evening before?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Identify**</span> where each guest reply came from: a WhatsApp text, a phone call or a paper card.
- <span style="color:#D9660B">**Describe**</span> each reply as a recorded fact about a guest and the wedding.
- <span style="color:#D9660B">**Classify**</span> replies into numbers, names, dates and voice notes, and into neat rows or loose messages.
- <span style="color:#D9660B">**Use**</span> a free government website to download a table and open it in an online sheet.
- <span style="color:#D9660B">**Compare**</span> 3 ways to gather replies: download a list, export one from an app, or ask with a form.
- <span style="color:#D9660B">**Build**</span> a 4-question online form that drops each guest's answer into its own row.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> data, data types, structured and unstructured data, data sources, fetching data, Google Sheets and Google Forms.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

Your cousin's wedding is in 3 weeks. You are in charge of the guest list.

Replies arrive as WhatsApp texts, voice notes, phone calls and paper cards. The caterer needs one head count by Friday.

Every reply is a small fact about a person and an event.

<span style="color:#D9660B">**Data**</span> means facts that are written down so you can count, compare and use them.

In your course, you will download a real public table and collect answers with your own form.

> <span style="color:#2F7DDE">**Think about it:**</span> Which reply is the hardest to add to a head count, and why?

---

### <span style="color:#2F7DDE">The Wedding RSVP Puzzle</span>

Here are 4 replies from the first day.

| Guest | How they replied | What they said |
|:-----:|:----------------:|:--------------:|
| Mehta family | WhatsApp text | "Coming, 4 of us" |
| Priya | Voice note | A 30-second audio clip |
| Raju uncle | Phone call | "Maybe, will confirm" |
| Sana | Paper card | Ticked "Yes", 2 guests |

<span style="color:#D9660B">**What you want to happen:**</span>

- Every reply sits in one table with the same columns.
- The head count updates each evening without retyping.
- Nobody is counted twice.

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Is Priya's voice note data, even though it has no numbers in it?
> - Could every guest answer the same 4 questions in the same place?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Which of the 4 replies can you count without listening or reading closely?**
Hint: Look for replies that already hold a clear number.

**2. How could 150 replies reach one table without you typing each one?**
Hint: Picture every guest filling in the same short form.

**3. What 4 questions would your reply form ask each guest?**
Hint: Picture the columns of your final head-count table.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**How do you turn scattered replies into one table you can count?**</span>
>
> And where else could a ready-made table come from?
