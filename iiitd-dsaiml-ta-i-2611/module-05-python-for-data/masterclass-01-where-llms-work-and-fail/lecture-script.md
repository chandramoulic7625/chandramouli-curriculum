# <font color='#1d4ed8'>Lecture Script: Where LLMs Work and Fail</font>

---

## <font color='blue'>Topics and LO Levels</font>

> <font color="red">**🎯 Instructor Note**</font> The level of each LO comes from the LO bank. **Level 2 (Understand)**: learners compare, describe and classify, then explain in their own words; no hands-on task.

| Topic | LO_ID | Learning objective | Level | Type |
|:-:|:--|:--|:-:|:-:|
| 1 | LLM-017 | Compare open-weight and proprietary hosted models on cost, control and deployment | 2 | Understand |
| 2 | LLM-019 | Compare a reasoning model with a standard chat model on latency, cost and task fit | 2 | Understand |
| 3 | LLM-020 | Describe the input types a multimodal model accepts beyond text | 2 | Understand |
| 4 | LLM-030 | Classify tasks as reliable or unreliable for a hosted LLM without external tools | 2 | Understand |

Not today's LOs, so mention only briefly: how to install and run an open-weight model, API pricing tables, and tool use by AI agents (a later module).

---

## <font color='blue'>Agenda</font>

The lecture runs as four topics. Each topic ends with an **optional** quiz, which is not counted in the planned minutes; use it if time allows. The content below is planned for 104 minutes (about 87%). The remaining 16 minutes are buffer time, so planned content plus buffer makes the full 120 minutes.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Rent it or run it yourself? | Compare open-weight and proprietary hosted models on cost, control and deployment | 24 |
| 2 | Think longer, or answer fast? | Compare a reasoning model with a standard chat model on latency, cost and task fit | 22 |
| 3 | More than text | Describe the input types a multimodal model accepts beyond text | 20 |
| 4 | Trust it, or check it with a tool? | Classify tasks as reliable or unreliable for a hosted LLM without external tools | 26 |
| — | Closing: Outcome & Summary | | 12 |
| | **Planned content** | | **104** |
| — | Buffer: edge cases and doubts, picked by the IM | | 16 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: every LO today is level 2, so there are no timed student tries. The minutes go to live comparisons and to room checks where 2 or 3 learners explain or classify in their own words. Topic 4 gets the most time because learners label every task themselves before the reveal. The 16-minute buffer has no set content. Use it for edge cases and doubts you choose, as they come up during the session. If it isn't needed, finish with open doubts.

---

## <font color='blue'>Scenario</font>

Chai Adda (Meera's three chai stalls in Pune, plus the Kalyani Tech Park contract) is growing. Meera's nephew wants to build her an "AI assistant", and asks her which model to use, and for what.

| Today | Goal |
|:--|:--|
| Meera uses whichever free chatbot is open, for every kind of task | For each task, Meera knows which kind of model fits, what it can read, and whether it can be trusted without a tool |

> <font color="red">**🎯 Instructor Note**</font> Model names and plans change every few months. Before class, check the current names of the reasoning modes in ChatGPT, Claude and Gemini, and of the open-weight families you mention. This script names families (Llama, Mistral, Gemma, Qwen, DeepSeek), not exact versions.

---

## <font color='blue'>Problem Statement</font>

Meera's list for the assistant: (1) reply to customer WhatsApp questions, (2) read photos of handwritten supplier bills, (3) multiply 48,739 cups by ₹6,218 for a yearly quote, (4) count how many times "c" appears in a review, (5) tell her today's milk price in Pune, and (6) plan next month's staff rota with 9 rules.

> <font color='purple'>**Which of these six can a hosted chatbot do reliably on its own, and which need a different kind of model or a tool?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "How many of Meera's six tasks can a plain hosted chatbot do reliably, with no tools?" Options: All 6 / 4 or 5 / 2 or 3 / 0 or 1. Give learners 30 seconds. Reveal in the Closing.

---

## <font color='blue'>What We Will Use</font>

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | A cost, control and deployment table | Rented hosted models vs models you download and run |
| 2 | ChatGPT, Claude or Gemini with and without the reasoning mode | Slower and costlier thinking vs fast answers, by task |
| 3 | Gemini or ChatGPT with a photo, a PDF and a voice note | What a multimodal model can read, and what it gives back |
| 4 | A six-task labelling table, then one Python cell | Which tasks an LLM can't do reliably without a tool |

> <font color='#b45309'>**Watch out for**</font>
> - "Open-weight" means the trained model can be downloaded. It doesn't mean free to run: you pay for the computer instead.
> - A reasoning model isn't "smarter at everything". It is slower and costs more, so it suits hard multi-step problems, not quick rewrites.
> - Multimodal means more kinds of **input**. Most models still answer in text.
> - Exact arithmetic, counting letters and today's prices are unreliable for an LLM with no tools, however confident it sounds.

---

## <font color='blue'>How: Walking Through Meera's Six Tasks</font>

```mermaid
flowchart LR
    A["Topic 1<br>Hosted or open-weight?"] --> B["Topic 2<br>Reasoning or standard?"]
    B --> C["Topic 3<br>Text or multimodal?"]
    C --> D["Topic 4<br>Reliable or unreliable?"]
    D --> F["Closing<br>Six tasks, six verdicts"]
    style A fill:#fef3c7,stroke:#d97706
    style B fill:#fef3c7,stroke:#d97706
    style C fill:#fef3c7,stroke:#d97706
    style D fill:#fef3c7,stroke:#d97706
    style F fill:#fee2e2,stroke:#dc2626
```

> <font color="red">**🎯 Instructor Note**</font> All four boxes are amber because every topic is level 2: learners compare, describe or classify, and explain.

---

## <font color='blue'>Topic 1: Rent It or Run It Yourself?</font> `24 min`

> **LLM-017 · Level 2.** Learners must be able to compare a proprietary hosted model with an open-weight model on cost, control and deployment, and say which suits a stated need.

> <font color='purple'>**Meera's nephew says, "We could download a free model and run it ourselves." What actually changes?**</font>

### <font color='green'>Example: the same job, two ways to get a model</font>

**Predict before revealing: If the internet goes down at the stall, which option still works?**

| | Proprietary hosted model | Open-weight model |
|:--|:--|:--|
| What it is | The provider runs it; you send requests over the internet | The trained model is published; you download it and run it on your own computer or server |
| Examples (families) | GPT models in ChatGPT (OpenAI), Claude (Anthropic), Gemini (Google) | Llama (Meta), Mistral (Mistral AI), Gemma (Google), Qwen (Alibaba), DeepSeek |
| **Cost** | Free tier, then per request or per month | No per-request fee, but you pay for the computer, its power and someone to run it |
| **Control** | The provider can change or retire the model at any time | The version you downloaded behaves the same until you change it |
| **Deployment** | Needs the internet; your data goes to the provider | Can run offline; your data stays on your machine |

> <font color='green'>**Result**</font> Neither is simply better. A hosted model trades control for convenience; an open-weight model trades convenience for control. For Meera's customer replies, hosted is easiest. For bills she won't send outside the shop, open-weight is an option.

> <font color="red">**🎯 Instructor Note**</font> Google appears in both columns on purpose: Gemini is hosted, while Gemma is a separate open-weight family. One company can offer both.

### <font color='green'>Say it in two sentences</font>

> <font color='green'>**The explanation learners should be able to give**</font> A proprietary hosted model runs on the provider's servers, so it's easy to start but needs the internet, sends my data out, and can change without notice. An open-weight model is one I download and run myself, so I control the version and the data, but I pay for and manage the computer it runs on.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners to place each of these with its provider and column: ChatGPT, Llama, Claude, Gemma, Gemini, Mistral, Qwen, DeepSeek. Then ask: "The Kalyani Tech Park contract says no client data may leave Chai Adda's laptop. Which column, and why?" Expected: open-weight, run locally, because the data never goes to a provider.

> <font color='#b45309'>**Common mistake**</font> "Open-weight means free." The download is free; running it needs a capable computer, electricity and someone to keep it working.

### <font color='purple'>Quiz 1 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Meera needs an AI that works during an internet outage and never sends data outside the shop. Which fits?

**Options:**
- A) A proprietary hosted model on its free tier
- B) An open-weight model running on her own computer
- C) Any model, as long as she pays for it
- D) A hosted model with a faster internet plan

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: hosted models need the internet, and data goes to the provider.
- **B)** Correct: run locally, it works offline and the data stays on her machine.
- **C)** Wrong: paying doesn't make a hosted model work offline.
- **D)** Wrong: a faster connection is still a connection; an outage stops it.

---

## <font color='blue'>Topic 2: Think Longer, or Answer Fast?</font> `22 min`

> **LLM-019 · Level 2.** Learners must be able to compare a reasoning model with a standard chat model on latency, cost and task fit, and assign a task to each with a reason.

> <font color='purple'>**Some chatbots now have a "Thinking" mode that takes longer before answering. When is the wait worth it?**</font>

### <font color='green'>Example: one quick task, one hard task</font>

**Predict before running: Will the thinking mode do better on the rewrite, the rota, or both?**

> <font color="red">**🎯 Instructor Note**</font> Run both prompts yourself, once in the standard mode and once with the reasoning mode switched on (it's called "Thinking", "extended thinking" or similar, depending on the tool). Learners only watch. Point at the time each one takes.

```text
Task A (quick):
Rewrite this in a friendly tone: "Stall closed Sunday. Go to Baner."

Task B (multi-step):
Make a Monday-to-Sunday rota for 4 staff (Asha, Ravi, Imran, Neha) across
3 stalls (Kothrud, Baner, Aundh). Rules:
1. Each stall has exactly 1 person every day.
2. Nobody works more than 6 days.
3. Asha can't work Mondays.
4. Neha works only at Baner.
5. Ravi and Imran never work at the same stall in the same week.
6. Ravi doesn't work on Sunday.
7. Nobody works more than 4 days in a row.
8. Imran works Kothrud on Friday.
9. Asha works at least 2 days at Aundh.
Show the rota as a table, then check that every rule holds.
```

```text
Expected pattern:
Task A: both modes give a good rewrite. The reasoning mode just takes longer.
Task B: the standard mode answers quickly but often breaks one or two rules.
The reasoning mode takes noticeably longer and more often checks each rule
before answering.
```

> <font color="red">**🎯 Instructor Note**</font> The 9 rules do have a valid answer, so you can check each model's rota against it. One valid rota (Kothrud / Baner / Aundh): Mon Imran / Neha / Ravi; Tue Asha / Imran / Ravi; Wed Asha / Imran / Ravi; Thu Asha / Neha / Ravi; Fri Imran / Neha / Asha; Sat Imran / Neha / Ravi; Sun Imran / Neha / Asha. Other valid rotas exist.

> <font color='green'>**Result**</font> A **reasoning model** works through intermediate steps before it answers. That costs time (latency) and, on paid plans, more money, so it pays off only when the task really has many steps or rules.

### <font color='green'>Say it in two sentences</font>

| | Standard chat model | Reasoning model |
|:--|:--|:--|
| Latency | Answers in seconds | Can take much longer, working through steps first |
| Cost | Lower per request | Higher: it produces many more tokens while thinking |
| Task fit | Rewrites, summaries, quick explanations, drafts | Multi-step logic, rules to satisfy, tricky maths word problems, debugging |

> <font color='green'>**The explanation learners should be able to give**</font> A reasoning model spends extra time and tokens working through steps before it answers, so it is slower and costs more. I use it when a task has many steps or rules to satisfy, and a standard chat model for quick tasks like a rewrite or a summary.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners to assign each task and give a reason: (a) translate the menu into Hindi, (b) find why a 30-line billing script gives the wrong total, (c) write 3 Instagram captions. Expected: (a) standard, (b) reasoning, (c) standard.

> <font color='#b45309'>**Common mistake**</font> Leaving the reasoning mode on for everything. Quick tasks get slower, and on paid plans they cost more, with no better answer.

### <font color='purple'>Quiz 2 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Why does a reasoning model usually cost more per request than a standard chat model?

**Options:**
- A) It is always a bigger download
- B) It produces many more tokens while working through its steps
- C) It searches the web on every request
- D) It only runs on weekends

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: hosted models aren't downloaded at all.
- **B)** Correct: the intermediate thinking is extra tokens, and tokens are what cost time and money.
- **C)** Wrong: web search is a separate tool, not what makes it a reasoning model.
- **D)** Wrong: this is not a real limit.

---

## <font color='blue'>Topic 3: More Than Text</font> `20 min`

> **LLM-020 · Level 2.** Learners must be able to describe the input types a multimodal model accepts beyond text, with a use for each, and say what it gives back.

> <font color='purple'>**Meera's supplier bills are handwritten. Can she just send a photo?**</font>

### <font color='green'>Example: a photo, a PDF and a voice note</font>

**Predict before running: When you send a photo of a bill, does the model send back a photo or text?**

> <font color="red">**🎯 Instructor Note**</font> Run these yourself in Gemini or ChatGPT; learners only watch. Use a photo of any handwritten list (don't use a real bill with someone's details), the vendor policy PDF from Session 2.2, and a short voice note recorded on your phone.

```text
1. Photo of a handwritten list → "List each item and its quantity as a table."
2. The vendor policy PDF       → "What time must deliveries reach Gate 4?"
3. A 10-second voice note       → "Write this as a WhatsApp message to my supplier."
```

```text
Expected pattern:
1. A text table of items and quantities. Messy handwriting may be misread,
   so check every number.
2. A text answer quoting the 7:00 to 8:30 am window.
3. A short text message. Some apps also offer to read the reply aloud.
```

> <font color='green'>**Result**</font> A **multimodal model** accepts more than one kind of input (text, images, documents, audio and, in some tools, video) and usually answers in text.

### <font color='green'>Say it in two sentences</font>

| Input type | Meera's use | What comes back |
|:--|:--|:--|
| Image or photo | Read a handwritten supplier bill | Text: a table of items and quantities |
| Document (PDF) | Ask questions about the vendor policy | Text: an answer, ideally quoting the section |
| Audio | Turn a voice note into a message | Text, sometimes read aloud |
| Video (some tools) | Summarise a 2-minute recipe video for new staff | Text: the steps |
| Screenshot | Explain an error on the billing app | Text: what the error means |

> <font color='green'>**The explanation learners should be able to give**</font> A multimodal model can read inputs beyond typed text, such as photos, PDFs, audio and sometimes video. It still mostly answers in text, so a photo of a bill comes back as a typed list that I should check against the photo.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners to name two input types beyond text, with one Chai Adda use for each, and what the model returns.

> **Brief mention (1 min).** Some tools can also **create** images or speech, but that's a different feature from reading them. Today's LO is about inputs.

> <font color='#b45309'>**Common mistake**</font> Trusting numbers read from a photo. Handwriting, glare and folds cause misreads, so check each number against the original.

### <font color='purple'>Quiz 3 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Meera sends a multimodal chatbot a photo of a handwritten bill and asks for the total. What does she usually get back?

**Options:**
- A) A cleaned-up photo of the bill
- B) A text answer, which may contain misread numbers
- C) Nothing; chatbots can't read images
- D) A guaranteed-correct total

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: reading an image usually produces text, not a new image.
- **B)** Correct: the reply is text, and handwriting can be misread, so she checks it.
- **C)** Wrong: multimodal models accept images.
- **D)** Wrong: both the reading and the adding can go wrong (Topic 4).

---

## <font color='blue'>Topic 4: Trust It, or Check It with a Tool?</font> `26 min`

> **LLM-030 · Level 2.** Learners must be able to label a task as reliable or unreliable for a hosted LLM with no tools, and give the reason.

> <font color='purple'>**Session 1.1 said an LLM predicts the next token. Which tasks does that make it bad at?**</font>

### <font color='green'>Example: three tasks a predictor gets wrong</font>

**Predict before running: Will the chatbot get 48,739 × 6,218 exactly right?**

> <font color="red">**🎯 Instructor Note**</font> Run these yourself in a chatbot with web search and code tools switched **off** if the tool allows it. Learners only watch. If the model gets one right, say so; the point is that you can't tell **which** answers are right without checking.

```text
1. What is 48,739 × 6,218? Reply with just the number.
2. How many times does the letter "c" appear in: "The Kothrud stall sells
   cutting chai, ginger chai and elaichi chai every morning"?
3. What is the price of 1 litre of Amul Gold milk in Pune today?
```

```text
Expected pattern:
1. A confident number, sometimes off by a few digits.
2. A confident count, often wrong, because the model sees tokens, not letters.
3. An old price from its training data, or an invented one, unless it searches.
```

> <font color="red">**🎯 Instructor Note**</font> Now show the exact answers with one Python cell. Run this yourself; learners only watch.

```python
print(48739 * 6218)
review = "The Kothrud stall sells cutting chai, ginger chai and elaichi chai every morning"
print(review.lower().count("c"), len(review.split()))
```

**Output**

```
303059102
5 13
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Python multiplies exactly; it doesn't predict.
- **Line 2–3** `.count("c")` counts every letter c (after making everything lowercase), and `len(review.split())` counts the words.

> <font color='green'>**Result**</font> Python is exact every time. The chatbot predicts what an answer usually looks like, so it can be close, or confidently wrong, and you can't tell which without a tool.

### <font color='green'>Say it in two sentences</font>

| Task | Reliable for a hosted LLM with no tools? | Why |
|:--|:-:|:--|
| Rewrite a WhatsApp reply politely | Reliable | Language is what it predicts well |
| Summarise a pasted 1-page policy | Reliable (check it) | The text is in its context window |
| Exact multiplication of large numbers | **Unreliable** | It predicts digits; it doesn't calculate |
| Counting letters or words | **Unreliable** | It sees tokens, not single letters |
| Today's price or news | **Unreliable** | It stops at its knowledge cutoff |
| Explain what GST is | Reliable | A stable idea, well covered in training text |

> <font color='green'>**The explanation learners should be able to give**</font> An LLM with no tools is reliable for language tasks, like rewriting, summarising and explaining, because predicting likely text is what it does. It's unreliable for exact arithmetic, counting and anything current, because it predicts what an answer looks like instead of calculating or looking it up, so those need a calculator, code or a dated source.

> <font color="red">**🎯 Instructor Note**</font> Room check: every learner labels Meera's six tasks from the Problem Statement as RELIABLE or UNRELIABLE in chat before you reveal them in the Closing. Then ask 2 or 3 learners to explain one UNRELIABLE label.

> <font color='#b45309'>**Common mistake**</font> "It got the sum right last time, so it's reliable." One right answer doesn't make a task reliable. The test is whether you'd trust it **without checking**.

### <font color='purple'>Quiz 4 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Which task is reliable for a hosted LLM with no tools?

**Options:**
- A) The exact total of 340 order amounts
- B) Today's gold price in Mumbai
- C) Turning a rough note into a polite email
- D) The number of "a"s in a 200-word paragraph

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: exact arithmetic over many numbers needs a calculator or code.
- **B)** Wrong: a current price is past the knowledge cutoff.
- **C)** Correct: rewriting text is the kind of prediction an LLM does well.
- **D)** Wrong: the model sees tokens, not letters, so counting is unreliable.

---

## <font color='blue'>Closing: Outcome & Summary</font> `12 min`

Back to the problem: which of Meera's six tasks can a hosted chatbot do reliably on its own? We answer it using each topic once.

> <font color='purple'>**1. Hosted or open-weight for the assistant? (Topic 1)**</font>

Hosted for customer replies (easy and always up to date). Open-weight on her own laptop only if client data must never leave the shop.

> <font color='purple'>**2. Which task needs the reasoning mode? (Topic 2)**</font>

The 9-rule staff rota. The others are quick, so a standard model is faster and cheaper.

> <font color='purple'>**3. Can it read the bills? (Topic 3)**</font>

Yes. A multimodal model reads the photo and returns a typed table, which she checks against the bill.

> <font color='purple'>**4. Which tasks need a tool? (Topic 4)**</font>

### <font color='green'>Outcome</font>

| # | Meera's task | Model to use | Reliable with no tools? |
|:-:|:--|:--|:-:|
| 1 | Reply to customer WhatsApp questions | Standard, hosted | Reliable |
| 2 | Read photos of handwritten bills | Multimodal | Reliable to read, but check every number |
| 3 | 48,739 × ₹6,218 for a yearly quote | Any, **plus a calculator or code** | Unreliable |
| 4 | Count the c's in a review | Any, **plus code** | Unreliable |
| 5 | Today's milk price in Pune | One with **web search**, then open the source | Unreliable |
| 6 | Staff rota with 9 rules | Reasoning mode | Reliable only after checking each rule |

> <font color='green'>**Therefore,**</font> only 2 of the 6 tasks (customer replies, and reading bills she then checks) are safe to hand to a plain hosted chatbot. The other four need a different kind of model (reasoning), or a tool (a calculator, code or web search). The right question is never "which AI is best?", but "which model, and which tool, for this task?"

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll next to the Outcome table: the answer was "2 or 3". Ask learners who chose "All 6" which task surprised them most.

### <font color='green'>Summary</font>

| Learning objective | Level | Takeaway |
|:--|:-:|:--|
| Hosted vs open-weight (LLM-017) | 2 | Hosted: easy, needs the internet, provider controls it. Open-weight: you run it, you control version and data, you pay for the computer |
| Reasoning vs standard (LLM-019) | 2 | Reasoning is slower and costs more; use it for many-step problems, not quick rewrites |
| Multimodal inputs (LLM-020) | 2 | Images, PDFs, audio and sometimes video go in; mostly text comes out |
| Reliable vs unreliable (LLM-030) | 2 | Language tasks are reliable; exact maths, counting and current facts need a tool |
| **Practical value** | | Matching each task to the right model, and to a tool where needed, stops confident wrong answers reaching a quote or a customer |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
