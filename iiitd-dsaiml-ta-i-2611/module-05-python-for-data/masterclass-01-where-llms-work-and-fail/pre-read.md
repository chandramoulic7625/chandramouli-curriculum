## <span style="color:#2F7DDE">Where LLMs Work and Fail</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Where LLMs Work and Fail"]
  Q["<b>The Big Question</b><br/><i>Which jobs can a chatbot do alone, and which need a check?</i>"]
  CV["<b>Course use case</b><br/>Sort a chai shop's 6 tasks: only 2 are safe for a plain chatbot"]
  RL["<b>Real-world example</b><br/>A Class 12 student using AI chatbots to prepare for board exams"]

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

Have you ever wondered why a chatbot writes a neat essay but miscounts its own words?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Describe**</span> what a chatbot can read besides typed text, such as a photo of class notes.
- <span style="color:#D9660B">**Classify**</span> six study tasks as safe or risky to hand to a chatbot alone.
- <span style="color:#D9660B">**Compare**</span> a fast-answer chatbot with a slower "thinking" one on time, cost and fit.
- <span style="color:#D9660B">**Differentiate**</span> a chatbot a company runs online from one you download and run yourself.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> hosted vs open models, reasoning models, multimodal inputs, and reliable vs unreliable tasks.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

Riya has her Class 12 board exams in six weeks. She asks a chatbot to summarise her biology chapter, and it does well. Then she asks it to count the words in her English essay. It says 430, and she believes it. Later she counts by hand and finds 512.

A <span style="color:#D9660B">**reasoning model**</span> means a chatbot that works through steps before it gives an answer.

In this course, you will use AI tools daily, so knowing when to trust them matters.

> <span style="color:#2F7DDE">**Think about it:**</span> Why would a tool that writes so well get a simple count wrong?

---

### <span style="color:#2F7DDE">The Board Exam Puzzle</span>

Here are five jobs Riya wants a chatbot to do this week.

| Task | Riya's request |
|:----:|:----:|
| Summary | Shorten a 20-page biology chapter into one page |
| Word count | Count the words in her English essay |
| Exam date | Tell her the date of the physics paper |
| Notes photo | Read a photo of her handwritten chemistry notes |
| Hard sum | Solve a 3-step physics problem with working |

<span style="color:#D9660B">**What you want to happen:**</span>

- Riya knows which answers she can use straight away.
- She knows which answers need a calculator, a website or a second look.
- She picks the right type of chatbot for the hard physics problem.

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Why might the chatbot give an old exam date with full confidence?
> - Would a slower chatbot that "thinks first" be worth the wait for every task?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Which of Riya's five tasks would you trust a chatbot to do alone?**
Hint: Think about which tasks are about language and which need exact facts.

**2. What could go wrong when a chatbot reads her handwritten notes?**
Hint: Picture messy handwriting and a blurry photo.

**3. Riya wants her notes to stay on her own laptop. What type of chatbot fits?**
Hint: Think about where the chatbot runs and where her notes go.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**How can you tell, before you ask, whether a chatbot's answer will need checking?**</span>
>
> What tool would you use to check it?
