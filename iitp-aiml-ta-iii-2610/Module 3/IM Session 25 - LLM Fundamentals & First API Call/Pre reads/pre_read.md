## <span style="color:#2F7DDE">LLM Fundamentals & First API Call</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>LLM Fundamentals &amp; First API Call"]
  Q["<b>The Big Question</b><br/><i>How do you ask an AI model for help from inside your own program?</i>"]
  CV["<b>Course use case</b><br/>Write a Python script that answers a food app customer and knows what the answer cost"]
  RL["<b>Real-world example</b><br/>A small hotel answering guest messages in the middle of the night"]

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

Have you ever wondered what happens between your question and the chatbot's answer?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Describe**</span> how a model cuts your sentence into small pieces before reading it.
- <span style="color:#D9660B">**Explain**</span> why a long chat fills up the space a model can read.
- <span style="color:#D9660B">**Write**</span> a short script that sends a message and prints only the reply.
- <span style="color:#D9660B">**Choose**</span> settings that suit a job: steady for facts, varied for ideas.
- <span style="color:#D9660B">**Calculate**</span> what one reply costs.
- <span style="color:#D9660B">**Justify**</span> which model to use, by quality, speed and price.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> tokens, context window, API calls, temperature, top-p, max tokens, cost per call, and latency.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

Joseph runs a 12-room hotel in Puri. Guests write at 2 am to ask about parking and early check-in. He copies each message into a chatbot, then copies the answer back. After 30 messages, he has not slept.

A <span style="color:#D9660B">**token**</span> means a small piece of text, often part of a word, that a language model reads and writes.

In this course, you will let a script do the copying, and you will know the price of every answer.

> <span style="color:#2F7DDE">**Think about it:**</span> What should the script tell the model about the hotel before it answers a guest?

---

### <span style="color:#2F7DDE">The Night Desk Puzzle</span>

Joseph is comparing three made-up assistants on the same 20 guest messages.

| Assistant | Good answers | Waiting time | Cost for 1,000 messages |
|:----:|:----:|:----:|:----:|
| Asha | 15 of 20 | 1 second | ₹20 |
| Bela | 18 of 20 | 2 seconds | ₹150 |
| Chand | 19 of 20 | 9 seconds | ₹600 |

<span style="color:#D9660B">**What you want to happen:**</span>

- Guests get a short and correct answer within a few seconds.
- The answer to "What time is breakfast?" never changes from night to night.
- Joseph knows the monthly cost before he starts.

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Can the model know if room 4 is free tonight?
> - Would you want the same settings for facts and for a poem on the welcome card?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Which assistant would you choose for guests who are waiting?**
Hint: Rule out the ones that fail before you compare prices.

**2. A guest writes only "ok". What else might the model need to read?**
Hint: Think about the earlier messages in the chat.

**3. The model writes, "Your room is confirmed." Can Joseph trust it?**
Hint: Ask where the model could have learnt that.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**What do you need to control before you let a program speak to your customers?**</span>
>
> Which matters most to you: the answer, the wait or the price?
