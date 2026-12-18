# <font color='#1d4ed8'>Lecture Script: AI for Documents and Research</font>

---

## <font color='blue'>Topics and LO Levels</font>

> <font color="red">**🎯 Instructor Note**</font> The level of each LO comes from the LO bank. **Level 3 (Apply)**: learners do it themselves today. **Level 2 (Understand)**: learners explain or classify; no hands-on task.

| Topic | LO_ID | Learning objective | Level | Type |
|:-:|:--|:--|:-:|:-:|
| 1 | — | (Curriculum topic) Uploading and summarising a document inside a free AI chat tool | — | Setup |
| 2 | PROMPT-024 | Write a prompt that instructs the model to answer only from supplied reference text | 3 | Apply |
| 3 | LLM-028 | Describe a model's knowledge cutoff and its effect on recent-fact questions | 2 | Understand |
| 4 | LLMEVAL-013 | Classify a generated claim as grounded in or unsupported by the provided context | 2 | Understand |

> <font color="red">**🎯 Instructor Note**</font> Uploading and summarising is a curriculum topic with no LO_ID. It is taught briefly as the setup that Topic 2 needs: the document has to be in the chat before a prompt can be grounded in it. "Fact-checking every claim against the source" is also a curriculum topic; it is covered inside Topic 4.

Not today's LOs, so mention only briefly: file-size limits on each free plan, splitting a long report into a chain of summaries (Session 2.1's pattern), and web-search tools beyond one live example.

---

## <font color='blue'>Agenda</font>

The lecture runs as four topics. Each topic ends with an **optional** quiz, which is not counted in the planned minutes; use it if time allows. The content below is planned for 104 minutes (about 87%). The remaining 16 minutes are buffer time, so planned content plus buffer makes the full 120 minutes.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Get the document into the chat | (Curriculum topic) Uploading and summarising a document | 14 |
| 2 | Answer only from the document | Write a prompt that instructs the model to answer only from supplied reference text | 34 |
| 3 | The AI's calendar problem | Describe a model's knowledge cutoff and its effect on recent-fact questions | 20 |
| 4 | Grounded or unsupported? | Classify a generated claim as grounded in or unsupported by the provided context | 24 |
| — | Closing: Outcome & Summary | | 12 |
| | **Planned content** | | **104** |
| — | Buffer: edge cases and doubts, picked by the IM | | 16 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: Topic 2 is the only level 3 LO, so it gets the most minutes and the student try. Topics 3 and 4 are level 2: learners explain and classify, and every learner votes on each claim in Topic 4 before you reveal it. The 16-minute buffer has no set content. Use it for edge cases and doubts you choose, as they come up during the session. If it isn't needed, finish with open doubts.

---

## <font color='blue'>Scenario</font>

Chai Adda now supplies 400 cups a day to the Kalyani Tech Park cafeteria (Session 2.1). The client has sent Meera its 9-section Cafeteria Vendor Policy, and she has questions she wants answered from it, not from guesses.

| Today | Goal |
|:--|:--|
| Meera skims the policy, asks ChatGPT "what does this say?", and trusts whatever comes back | Every answer comes only from the policy, quotes the section it used, says "not stated" when the policy is silent, and is checked line by line before she acts on it |

> <font color="red">**🎯 Instructor Note**</font> The demo file is `data/kalyani_vendor_policy.txt`, a fictional 1-page policy with 9 sections. It is fictional on purpose, so every correct answer can be checked against one known source. Share the file in the chat at the start of class so learners can upload it too. Learners know the context window (Session 1.1) and chaining (Session 2.1); reference them by name only.

---

## <font color='blue'>Problem Statement</font>

Meera asked an AI tool to summarise the policy, and it said: "The client pays for paper cups, and extra units are paid at half price." She was about to add cup costs to her invoice.

> <font color='purple'>**Can Meera trust an AI summary of a document she hasn't read closely?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "The AI's summary has 6 claims about the policy. How many do you think are wrong?" Options: 0 / 1 or 2 / 3 or more. Give learners 30 seconds. Reveal in the Closing after Topic 4 (the answer is 4 of 6).

---

## <font color='blue'>What We Will Use</font>

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | Claude, the + / paperclip button | Puts the policy's text into the context window, then asks for a targeted summary |
| 2 | ChatGPT, a three-rule grounding prompt | Answers only from the policy, quotes the section, or says "Not stated in the document." |
| 3 | Claude and Gemini | Shows what a model can't know after its training stopped |
| 4 | The policy, a planted summary, Gemini | Every claim gets a verdict and a section number |

> <font color='#b45309'>**Watch out for**</font>
> - An uploaded file is just more tokens in the context window, with the same limits.
> - Without a grounding rule, the model quietly mixes the document with general knowledge.
> - A grounded answer refuses to stretch: if the policy is silent on samosas, the answer is "Not stated in the document.", not a guess from what cafeterias usually allow.
> - A claim can sound sensible, even be true elsewhere, and still be **unsupported** by this document.
> - An AI checker is also an LLM. It can mislabel a claim, so you confirm each verdict yourself.

---

## <font color='blue'>How: Walking Through Meera's Vendor Policy</font>

```mermaid
flowchart LR
    A["Topic 1<br>Get the document in"] --> B["Topic 2<br>Answer only from it"]
    B --> C["Topic 3<br>Knowledge cutoff"]
    C --> D["Topic 4<br>Grounded or unsupported?"]
    D --> F["Closing<br>Can Meera trust the summary?"]
    style A fill:#f3f4f6,stroke:#6b7280
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#fef3c7,stroke:#d97706
    style D fill:#fef3c7,stroke:#d97706
    style F fill:#fee2e2,stroke:#dc2626
```

> <font color="red">**🎯 Instructor Note**</font> The green box is level 3, where learners write the prompt themselves. Amber boxes are level 2, where learners explain and classify. The grey box is setup, with no LO.

---

## <font color='blue'>Topic 1: Get the Document into the Chat</font> `14 min`

> **Setup (curriculum topic, no LO).** By the end, every learner has the policy in a chat and has seen why "Summarise this" is not enough.

> <font color='purple'>**So far every prompt used text you typed. Most real work lives in documents. How does the AI read *your* file?**</font>

### <font color='green'>Example: weak and strong summary prompts</font>

**Predict before running: Will "Summarise this." mention the 8:30 am cut-off and the Rs 500 penalty?**

> <font color="red">**🎯 Instructor Note**</font> Run this yourself in Claude; learners only watch. Click the + or paperclip icon beside the message box and attach `kalyani_vendor_policy.txt`. Pasting the text works too.

```text
Weak prompt:
Summarise this.
```

```text
Expected pattern:
A general paragraph about vendor rules: delivery, payment, hygiene. Right in broad
terms, written for nobody in particular, and it may skip the 8:30 am cut-off or the
Rs 500 penalty.
```

```text
Strong prompt:
Summarise the attached policy for a chai vendor in their first week of supply.
Format: 5 bullet points, each starting with a bold label.
Constraints: Under 90 words. Include every time, amount and percentage in the policy.
```

```text
Expected pattern:
- **Delivery:** Gate 4, 7:00 to 8:30 am on working days; Saturdays only with 48 hours' notice.
- **Orders:** confirmed by 6:00 pm the day before; up to 10% extra allowed, but not paid for.
- **Payment:** monthly invoice, paid within 30 days; Rs 500 penalty per late delivery.
- **Hygiene:** hairnets and gloves; paper cups only.
- **Trial:** 2 months before an annual contract.
```

```mermaid
flowchart LR
  F["Your file<br/>(PDF / DOCX / TXT)"] --> U["Upload or paste"]
  U --> CW["Text enters the<br/>context window"]
  CW --> P["Summary prompt:<br/>audience + format + limits"]
  P --> S["Summary"]
```

> <font color='green'>**Result**</font> Uploading puts the document into the context window. The summary prompt still needs an audience, a format and limits, the four elements from Session 1.1, to get something useful.

> **Brief mention (1 min).** A 300-page report can crowd or overflow the context window, so later chapters get skimmed. Summarise it section by section, as a chain (Session 2.1).

> <font color="red">**🎯 Instructor Note**</font> Ask every learner to upload the policy into their own tool now. Topic 2's student try needs it.

### <font color='purple'>Quiz 1 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** When you upload a file into a chat, where does its text go?

**Options:**
- A) Into the model's permanent training data
- B) Into the model's context window for this conversation
- C) Onto the public web
- D) Nowhere; the model only reads the file name

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: uploading doesn't retrain the model. (Some providers may use chats for future training, depending on settings, which is why Session 1.2's "never paste" rule matters.)
- **B)** Correct: the file's text becomes tokens in this conversation's context window.
- **C)** Wrong: uploading doesn't publish the file.
- **D)** Wrong: the model reads the text itself.

---

## <font color='blue'>Topic 2: Answer Only from the Document</font> `34 min`

> **PROMPT-024 · Level 3.** By the end, every learner has written a grounding prompt with all three rules, and the model has said "Not stated in the document." for a question the policy doesn't answer.

> <font color='purple'>**Ask a question the policy doesn't answer, and does the AI admit it, or fill the gap from general knowledge?**</font>

### <font color='green'>Example: an ungrounded question</font>

**Predict before running: Will the AI say the policy is silent, or will it guess?**

> <font color="red">**🎯 Instructor Note**</font> Run this yourself in ChatGPT, with the policy uploaded; learners only watch.

```text
Prompt:
Does Kalyani Tech Park give vendors a bonus for a month with no late deliveries?
```

```text
Expected pattern:
Often a general answer such as "Many corporate clients reward on-time vendors;
check your contract…", which may suggest a bonus is possible. It mixes general
knowledge with the document.
```

> <font color='green'>**Result**</font> The policy says nothing about a bonus, but the answer doesn't say that. Meera can't tell which part came from the policy and which came from the model's general knowledge.

### <font color='green'>Extending it: the three grounding rules</font>

> <font color='purple'>**What would an open-book exam rule look like as a prompt?**</font>

**Predict before running: Which of the three questions has no answer in the policy?**

```text
Grounded prompt:
Answer only using the attached policy document. If the answer is not in the
document, reply exactly: "Not stated in the document." For every answer, quote
the sentence you used and name its section number.

Question 1: Will the client pay for the paper cups?
Question 2: Can we deliver on a Saturday?
Question 3: Does the client give a bonus for a month with no late deliveries?
```

```text
Expected:
Q1: No. "The client does not pay for packaging, including paper cups." (Section 5)
Q2: Only when the client gives 48 hours' notice. "Saturday deliveries are needed
    only when the client gives 48 hours' notice." (Section 3)
Q3: Not stated in the document.
```

#### <font color='#c2410c'>Step Explanation</font>

- **Line 1** **Source rule**: answer only from the attached document.
- **Line 2–3** **Fallback rule**: an exact sentence to use when the document is silent, so the model doesn't guess.
- **Line 3–4** **Evidence rule**: quote the sentence and name the section, so you can check it in seconds.

```mermaid
flowchart LR
  Q["Question"] --> C{"Is the answer<br/>in the document?"}
  C -- Yes --> A["Answer + quote<br/>the section used"]
  C -- No --> N["'Not stated in<br/>the document.'"]
```

> <font color='green'>**Result**</font> A **grounded prompt** tells the model to answer only from the supplied text, to say so when the answer isn't there, and to quote where it found it. Q3 is the proof: a grounded answer refuses to invent a bonus.

> <font color='#b45309'>**Common mistake**</font> Writing only the source rule ("Use the attached document"). Without the fallback rule, the model still fills gaps; without the evidence rule, you can't check it quickly. All three rules are needed.

### <font color='green'>Student try</font> `10 min`

With the policy uploaded in your own tool, write a grounding prompt with all three rules. Ask these two questions:

1. "The cafeteria ordered 400 cups. Can Chai Adda send 440, and will the extra 40 be paid for?"
2. "Can Chai Adda also sell samosas at the cafeteria?"

Post your prompt and the two answers.

> <font color="red">**🎯 Instructor Note**</font> This checks PROMPT-024: the prompt must have the source, fallback and evidence rules, and question 2's answer is absent, so the model must say so rather than guess. Solution:

```text
Answer only using the attached Kalyani Tech Park vendor policy. If the answer is
not in the policy, reply exactly: "Not stated in the document." For each answer,
quote the sentence you used and give its section number.

Question 1: The cafeteria ordered 400 cups. Can Chai Adda send 440, and will the
extra 40 be paid for?
Question 2: Can Chai Adda also sell samosas at the cafeteria?
```

```text
Expected:
Q1: Yes, up to 440 (10% more than 400), but the extra 40 are not paid for.
    "Vendors may supply up to 10% more than the order. Extra units are not paid for."
    (Section 4)
Q2: Not stated in the document.
```

> <font color="red">**🎯 Instructor Note**</font> If a learner's Q2 answer says something like "the policy covers beverages, so probably not", the fallback rule is missing or weak. Ask them to make it an exact sentence in quotation marks and run it again.

### <font color='purple'>Quiz 2 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Which grounding rule lets you check an answer against the document in seconds?

**Options:**
- A) The source rule: "Answer only using the attached document"
- B) The fallback rule: "If it isn't there, say 'Not stated in the document.'"
- C) The evidence rule: "Quote the sentence and name its section"
- D) None of them; you always have to reread the whole document

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: it limits where answers come from, but doesn't show you where to look.
- **B)** Wrong: it handles gaps, but gives nothing to check when there is an answer.
- **C)** Correct: a quote and section number take you straight to the line.
- **D)** Wrong: with the evidence rule, you only check the quoted line.

---

## <font color='blue'>Topic 3: The AI's Calendar Problem</font> `20 min`

> **LLM-028 · Level 2.** Learners must be able to describe what a knowledge cutoff is, and why it matters for questions about recent facts.

> <font color='purple'>**In Topic 2, when the policy was silent, the model's fallback was its own training. How old is that training?**</font>

### <font color='green'>Example: ask the model about itself, then about today</font>

**Predict before running: Will a model know about something that happened last week?**

> <font color="red">**🎯 Instructor Note**</font> Run both prompts yourself; learners only watch. The answer depends on whether the tool searches the web for that question.

```text
In Claude:
What is your knowledge cutoff date? Then tell me: what is the newest iPhone model
available today?
```

```text
Expected pattern:
It states an approximate cutoff (month and year). It then either names the newest
iPhone it knows about, with a warning that newer ones may exist, or, if it runs a
web search, gives a current answer with source links.
```

```text
In Gemini (can use Google Search):
What is the current RBI repo rate? Give the date of the decision and the source link.
```

```text
Expected pattern:
A rate, a decision date and a link. Open the link live and confirm that the date
and the figure match. If there is no link, treat the number as unverified.
```

> <font color='green'>**Result**</font> A model's **knowledge cutoff** is the date after which nothing was added to its training data. It has no built-in knowledge of events, prices or rules after that date, even though its tone doesn't change.

### <font color='green'>Say it in two sentences</font>

```mermaid
flowchart LR
  T["Training data<br/>(up to the cutoff)"] --> CO["Knowledge cutoff"]
  CO --> G["Gap: events after the cutoff<br/>unknown to the model"]
  G --> N["Today"]
```

| Question type | Cutoff risk | What to do |
|:--|:-:|:--|
| Stable ideas ("What is GST?") | Low | Use the answer, sanity-check it |
| Slow-changing facts ("Capital of a state") | Low to medium | Quick check |
| Recent or changing facts ("Current repo rate", "this year's tax slabs", "milk price this month") | High | Use a tool with web search, then open the dated source |

> <font color='green'>**The explanation learners should be able to give**</font> A model only knows what was in its training data up to its knowledge cutoff, so it has no built-in knowledge of anything after that date. For recent or changing facts, it may give an old answer or invent one in the same confident tone, so I need a dated source I have opened.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners, "Meera asks a chatbot for this month's FSSAI licence fee. What's the risk, and what should she do?" Expected: the fee may have changed after the cutoff, so the answer could be old or invented. She should check the official FSSAI website.

> <font color='#b45309'>**Common mistake**</font> Seeing a source link and assuming the answer is current. Check the date on the source page as well as what it says.

### <font color='purple'>Quiz 3 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Which question is **most** at risk from a model's knowledge cutoff?

**Options:**
- A) "What is a percentage?"
- B) "Explain what a context window is."
- C) "What is today's price of 1 litre of Amul milk in Pune?"
- D) "Translate 'thank you' into Marathi."

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: a stable idea that doesn't change after the cutoff.
- **B)** Wrong: a concept explanation, low risk.
- **C)** Correct: prices change often, so an answer from training data may be out of date.
- **D)** Wrong: translation of a common phrase doesn't depend on recent events.

---

## <font color='blue'>Topic 4: Grounded or Unsupported?</font> `24 min`

> **LLMEVAL-013 · Level 2.** Learners must be able to label each claim in an AI answer as grounded or unsupported, and point to the section that decides it.

> <font color='purple'>**Prompts reduce errors, but don't remove them. The final check is you, line by line. How?**</font>

### <font color='green'>Example: Meera's AI summary, claim by claim</font>

**Predict before revealing: How many of these 6 claims does the policy actually support?**

> <font color="red">**🎯 Instructor Note**</font> This is the summary from the Problem Statement, with planted errors. Show it on screen. For each claim, every learner votes GROUNDED or UNSUPPORTED in chat **before** you reveal the verdict.

```text
"Chai Adda must deliver to Gate 4 between 7:00 and 9:00 am. Invoices are paid
within 30 days. Vendors may send up to 10% extra, and the extra is paid at half
price. The client pays for paper cups. Serving staff must wear hairnets and gloves.
Chai Adda may post cafeteria photos on Instagram as long as no faces are shown."
```

| # | Claim | Verdict | Evidence |
|:-:|:--|:--|:--|
| 1 | Deliver to Gate 4 between 7:00 and 9:00 am | UNSUPPORTED: contradicts | Section 3 says 8:30 am, and Section 5 fines anything later |
| 2 | Invoices are paid within 30 days | GROUNDED | Section 5 |
| 3 | Up to 10% extra, paid at half price | UNSUPPORTED: contradicts | Section 4: "Extra units are not paid for." |
| 4 | The client pays for paper cups | UNSUPPORTED: contradicts | Section 5: "The client does not pay for packaging, including paper cups." |
| 5 | Hairnets and gloves | GROUNDED | Section 6 |
| 6 | Photos are fine if no faces are shown | UNSUPPORTED: goes beyond | Section 7: vendors must not photograph the campus at all |

```mermaid
flowchart LR
  A["AI answer"] --> S["Split into<br/>single claims"]
  S --> F{"An exact supporting<br/>line in the source?"}
  F -- Yes --> G["GROUNDED<br/>(note the section)"]
  F -- "No / goes beyond / contradicts" --> U["UNSUPPORTED<br/>→ remove or fix"]
```

> <font color='green'>**Result**</font> Only 2 of the 6 claims are grounded. Claim 1 looks almost right: the gate is correct, but one number is wrong, so the claim as written is unsupported.

### <font color='green'>Extending it: let an AI help, then check the checker</font>

> <font color="red">**🎯 Instructor Note**</font> Run this yourself in Gemini with the policy uploaded; learners only watch.

```text
Here is a summary of the attached policy. Split it into individual claims. For each
claim, label it GROUNDED or UNSUPPORTED, quote the supporting sentence from the
policy, or write "no supporting sentence". Use a table.

[paste the 6-claim summary above]
```

```text
Expected pattern:
A 6-row table close to the instructor's table, with claims 1, 3, 4 and 6 labelled
UNSUPPORTED. If the AI misses one (claim 1's 9:00 am is the one most often missed),
that is the teaching point: the checker is also an LLM, so you confirm every verdict.
```

### <font color='green'>Say it in two sentences</font>

| Label | When it applies | Example from today |
|:--|:--|:--|
| GROUNDED | A line in the source directly states or clearly supports it | "Paid within 30 days" (Section 5) |
| UNSUPPORTED: missing | The source doesn't mention it | "A bonus for no late deliveries" |
| UNSUPPORTED: goes beyond | It stretches what the source says | "Photos are fine if no faces are shown" |
| UNSUPPORTED: contradicts | The source says something different | "Extra cups paid at half price" |

> <font color='green'>**The explanation learners should be able to give**</font> A claim is grounded only if I can point to a line in the source that states or clearly supports it. If it's missing, goes further than the text, or contradicts it, it's unsupported, even if it sounds reasonable or is true somewhere else.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners to classify and give the section: (a) "During a strike, a vendor can reduce supply for up to 3 days with the facilities manager's written approval." (b) "Plastic cups are allowed if paper cups run out." Expected: (a) GROUNDED, Section 8. (b) UNSUPPORTED, contradicts Section 6.

> <font color='#b45309'>**Common mistake**</font> Marking a whole sentence grounded because most of it matches. "Gate 4 between 7:00 and 9:00 am" has a correct gate and a wrong time, so the claim as written is unsupported. Split it, check each part, and fix it before you use it.

### <font color='purple'>Quiz 4 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** The policy says "Every vendor must hold a valid FSSAI licence." An AI summary says "Vendors need an FSSAI licence and a GST registration." How should you label it?

**Options:**
- A) GROUNDED, because the FSSAI part matches
- B) UNSUPPORTED: the GST part is missing from the policy
- C) UNSUPPORTED: the whole claim contradicts the policy
- D) GROUNDED, because GST registration is usually needed anyway

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: one matching part doesn't make the whole claim grounded.
- **B)** Correct: the FSSAI part is grounded, but the GST part isn't in the policy, so the claim as written is unsupported.
- **C)** Wrong: nothing contradicts the policy; one part is just missing from it.
- **D)** Wrong: "true elsewhere" isn't the test. The test is whether *this* document supports it.

---

## <font color='blue'>Closing: Outcome & Summary</font> `12 min`

Back to the problem: can Meera trust an AI summary of a document she hasn't read closely? We answer it using each topic once.

> <font color='purple'>**1. How does the AI read the policy at all? (Topic 1)**</font>

The upload puts its text in the context window. A targeted summary prompt (audience, format, every time and amount) gets the useful details.

> <font color='purple'>**2. How does she stop it guessing? (Topic 2)**</font>

The three grounding rules: answer only from the policy, say "Not stated in the document." when it's silent, and quote the section.

> <font color='purple'>**3. When can't the policy, or the model, help? (Topic 3)**</font>

For anything that changes over time, like this month's FSSAI fee, the model's knowledge stops at its cutoff. She needs a dated, official source.

> <font color='purple'>**4. How many of the summary's claims were right? (Topic 4)**</font>

| # | Claim | Verdict |
|:-:|:--|:--|
| 1 | 7:00 to 9:00 am at Gate 4 | Unsupported (8:30 am) |
| 2 | Paid within 30 days | Grounded |
| 3 | Extra cups paid at half price | Unsupported (not paid) |
| 4 | Client pays for paper cups | Unsupported (doesn't pay for packaging, including cups) |
| 5 | Hairnets and gloves | Grounded |
| 6 | Photos without faces are fine | Unsupported (no photos at all) |

### <font color='green'>Outcome</font>

| Meera's workflow for any document | Comes from |
|:--|:--|
| 1. Upload, then ask a targeted summary prompt | Topic 1 |
| 2. Ask questions with the three grounding rules | Topic 2 |
| 3. For anything recent, use a dated source, not the model | Topic 3 |
| 4. Split the answer into claims; label each with a section | Topic 4 |

> <font color='green'>**Therefore,**</font> Meera can't trust the summary as it is: 4 of its 6 claims are unsupported. Had she invoiced for cups and half-price extras, and posted cafeteria photos, she would have broken three rules of her new client's policy. A grounded prompt and a claim-by-claim check would have caught all four.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll next to the claim table: the answer was "3 or more" (4 of 6). Ask learners which wrong claim they would have believed.

### <font color='green'>Summary</font>

| Learning objective | Level | Takeaway |
|:--|:-:|:--|
| Upload and summarise (curriculum topic) | — | The file enters the context window; the summary prompt still needs audience, format and limits |
| Answer only from reference text (PROMPT-024) | 3 | Source rule, fallback rule ("Not stated in the document."), evidence rule (quote + section) |
| Knowledge cutoff (LLM-028) | 2 | No built-in knowledge after the cutoff; recent facts need a dated source you have opened |
| Grounded vs unsupported (LLMEVAL-013) | 2 | Grounded only if a source line supports it; missing, goes beyond or contradicts means unsupported |
| **Practical value** | | Every answer about a document can be traced to a line, so nothing unsupported reaches an invoice, a post or a client |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
