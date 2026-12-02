## <span style="color:#2F7DDE">AI for Documents and Research</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>AI for Documents and Research"]
  Q["<b>The Big Question</b><br/><i>How do you make AI answer from your document, not from its memory?</i>"]
  CV["<b>Course use case</b><br/>Asking AI about a 30-page data dictionary and checking every answer against it"]
  RL["<b>Real-world example</b><br/>Reading your new phone's 40-page warranty booklet to see if a cracked screen is covered"]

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

Have you ever wondered what your phone's warranty booklet says about a cracked screen?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Describe**</span> why a chatbot may not know about a phone model launched last month.
- <span style="color:#D9660B">**Summarise**</span> a 40-page warranty booklet into 5 points with a free chatbot.
- <span style="color:#D9660B">**Classify**</span> 6 chatbot claims as backed by the booklet or not backed by it.
- <span style="color:#D9660B">**Check**</span> each claim against the exact page it came from.
- <span style="color:#D9660B">**Write**</span> a request that keeps the chatbot inside the booklet and nothing else.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> document upload and summary, grounded prompts, knowledge cutoff, and fact-checking against the source.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

You drop your new phone and the screen cracks. The warranty booklet has 40 pages of small print.

You upload it to a chatbot and ask, "Is my screen covered?" It says yes, with a free repair. Page 12 says accidental damage is not covered.

A <span style="color:#D9660B">**grounded answer**</span> means an answer taken only from the document you gave, with the page shown.

In your course, you will ask AI about data documents and check each answer against the source.

> <span style="color:#2F7DDE">**Think about it:**</span> Where did the chatbot get "free repair" if the booklet never said it?

---

### <span style="color:#2F7DDE">The Warranty Booklet Puzzle</span>

Here is what the chatbot told you, next to what the booklet says.

| Chatbot claim | What the booklet says | Page |
|:-------------:|:---------------------:|:----:|
| Warranty lasts 1 year | 1 year from purchase | 3 |
| Cracked screen is covered | Accidental damage is not covered | 12 |
| Free pickup from your home | Not mentioned anywhere | none |
| Battery covered for 6 months | Battery covered for 6 months | 15 |

<span style="color:#D9660B">**What you want to happen:**</span>

- Every answer comes only from the booklet.
- The chatbot says "not in the booklet" instead of guessing.
- You can find each answer's page in 10 seconds.

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Why would a chatbot add a promise the booklet never makes?
> - Would it know about an offer the company announced last week?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Which 2 rows in the table can you trust?**
Hint: Compare the chatbot claim with the booklet column.

**2. What sentence could you add so the chatbot stops guessing?**
Hint: Tell it what to say when the booklet is silent.

**3. Why should you ask for the page number with every answer?**
Hint: Think about how long checking 40 pages would take.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**How do you keep a chatbot honest about a document it has read?**</span>
>
> And how do you catch it when it adds something that is not there?
