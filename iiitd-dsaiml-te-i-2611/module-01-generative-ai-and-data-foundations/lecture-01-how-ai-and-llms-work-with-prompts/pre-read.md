## <span style="color:#2F7DDE">How AI and LLMs Work with Prompts</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>How AI and LLMs Work with Prompts"]
  Q["<b>The Big Question</b><br/><i>How does a chatbot write words it has never seen together before?</i>"]
  CV["<b>Course use case</b><br/>Writing one clear request that turns 200 customer reviews into a one-page summary"]
  RL["<b>Real-world example</b><br/>Asking a chatbot to write a message for your grandmother's 70th birthday"]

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

Have you ever wondered why a chatbot writes a different birthday wish each time you ask?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**List**</span> the 4 parts a clear request needs: the job, the background, the shape and the limits.
- <span style="color:#D9660B">**Describe**</span> how a chatbot builds a birthday message one small piece at a time.
- <span style="color:#D9660B">**Explain**</span> why a chatbot can forget your first instruction in a 60-message chat.
- <span style="color:#D9660B">**Predict**</span> how a more adventurous setting changes 3 replies to the same request.
- <span style="color:#D9660B">**Interpret**</span> why a confident, well-written message can still get Grandma's age wrong.
- <span style="color:#D9660B">**Compare**</span> a calculator, a spam filter and a chatbot by the type of smart system each one is.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> AI vs ML vs GenAI, next-token prediction, tokens, context window, temperature, hallucination, four prompt elements.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

Your grandmother turns 70 on Sunday. You type "write a birthday message for my grandmother" into a chatbot. It replies with a warm paragraph.

You ask again and get a different paragraph. One version even says she turns 80. You never told it her age, so it guessed.

A <span style="color:#D9660B">**large language model**</span> means a program that writes by predicting the next word piece, again and again.

In your course, you will write requests that turn raw data, like customer reviews, into clear summaries.

> <span style="color:#2F7DDE">**Think about it:**</span> If the chatbot does not know your grandmother, where does its message come from?

---

### <span style="color:#2F7DDE">The Birthday Message Puzzle</span>

You asked the same chatbot the same request 4 times. Here is what came back.

| Try | Opening line | Age it mentioned |
|:---:|:------------:|:----------------:|
| 1 | Happy 70th, dear Nani! | 70 |
| 2 | Wishing you joy on your special day! | none |
| 3 | Eighty years of love and laughter! | 80 |
| 4 | To the heart of our family, happy birthday! | none |

<span style="color:#D9660B">**What you want to happen:**</span>

- Get the correct age, 70, every time.
- Keep the message under 50 words for a WhatsApp card.
- Mention her love of gardening and her famous mango pickle.

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Why did try 3 sound so sure about a wrong age?
> - What could you add to your request so all 4 tries say 70?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Is the chatbot looking up your grandmother, or making a guess?**
Hint: Remember that you never typed her age.

**2. Why might 4 tries give 4 different opening lines?**
Hint: Picture your phone keyboard offering 3 next-word choices.

**3. Which details would you add to your request to fix tries 2 and 3?**
Hint: Think about her age, the length and what to include.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**If a chatbot only predicts the next word piece, how can its answers sound so human?**</span>
>
> And how will you know when that human-sounding answer is wrong?
