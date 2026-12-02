# Instructor Reference: Session 2.2 — AI for Documents and Research

Duration: 85 min teaching + 2 × 5-min breaks + 25 min final block (Common Mistakes 10 + Recap 15) = 120 min
Domain: Conceptual | Tools: ChatGPT (Free plan), Claude (Free plan), Gemini (Free plan) | Prior: Prompting Patterns: Chaining Critique and Personas | Next: Variables and Condition Logic in Colab | Visual load: Medium

**Goal:** Teach learners to use free AI chat tools on real documents safely — summarising an uploaded file, keeping answers grounded in that file, recognising knowledge-cutoff gaps, and checking every claim against the source before use.

**Student profile:** A beginner who can write structured, reusable prompts but has only asked AI general-knowledge questions, not questions about their own documents.

**Key outcome:** Each learner can upload a document, get a grounded summary, and label each claim in an AI answer as GROUNDED or UNSUPPORTED by pointing to the exact source line.

| LO_ID | Learning Outcome | Segment |
|---|---|---|
| (Topic) | Uploading and summarising a document inside a free AI chat tool | 1 |
| PROMPT-024 | Write a prompt that instructs the model to answer only from supplied reference text | 2 |
| LLM-028 | Describe a model's knowledge cutoff and its effect on recent-fact questions | 3 |
| LLMEVAL-013 | Classify a generated claim as grounded in or unsupported by the provided context | 4 |
| (Topic) | Fact-checking every AI-generated claim against the source document before using it | 4, 5 |

| Block | Minutes | Running total |
|---|---|---|
| Segment 1 — Uploading and summarising a document | 17 | 17 |
| Segment 2 — Grounding: answer only from the document | 17 | 34 |
| Break 1 | 5 | 39 |
| Segment 3 — Knowledge cutoff | 17 | 56 |
| Segment 4 — Grounded vs unsupported claims | 17 | 73 |
| Break 2 | 5 | 78 |
| Segment 5 — End-to-end: a document workflow you can trust | 17 | 95 |
| Segment 6 — Common Mistakes | 10 | 105 |
| Segment 7 — Session Recap and Quiz | 15 | 120 |

Demo file used throughout: `data/brightpath_hybrid_work_policy.txt` — a fictional 1-page, 9-section company hybrid-work policy (full text in the Appendix). It is fictional on purpose so that every correct answer can be checked against one known source. If the file is not alongside this script, copy the Appendix text into a plain-text file with that name before class.

---

## SEGMENT 1 — Uploading and Summarising a Document in a Free AI Chat Tool `(17 min)`

> Instructor note: Learners know personas, self-critique, chaining and templates from "Prompting Patterns: Chaining Critique and Personas", and the context window from Session 1.1. Reference by name only.

**Hook-in** `(30 sec)`
"Last session every prompt used text you typed. But most of your real work lives in documents — policies, reports, contracts, minutes. Today the AI reads *your* file, and you learn how to keep it honest about it."

**Concept** `(4 min)`
Imagine handing a long circular to a sharp new colleague and saying "give me the gist". They'll read it and tell you the main points — but only as well as your request was clear, and only the parts they actually read carefully.

**Document summarisation in an AI chat tool means attaching a file (or pasting its text) into the conversation so its content enters the model's context window, then prompting for a summary with a specified length, audience and format.**

Why it matters: summarising saves reading time, but the file shares the context window with everything else — so very long files can be partly skimmed or truncated, and the quality of the summary still depends on your prompt.

How to attach a file (free plans; limits vary and change):
- ChatGPT / Claude / Gemini: click the **+** or **paperclip** icon beside the message box and choose the file (PDF, DOCX or TXT), or paste the text directly.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  F["Your file<br/>(PDF / DOCX / TXT)"] --> U["Upload or paste"]
  U --> CW["Text enters the<br/>context window"]
  CW --> P["Summary prompt:<br/>length + audience + format"]
  P --> S["Summary"]
```

> **Say while pointing:** "The middle box is the one from Session 1.1 — once the file is in the context window, it's just more tokens the model reads, with the same limits."

**Implementation / Demonstration** `(7 min)`
Live in Claude (Free plan). Upload `brightpath_hybrid_work_policy.txt`.

Weak prompt:
```
Summarise this.
```

Expected:
```
A general paragraph or bullet list covering hybrid work, office days and remote days — correct in broad terms but not targeted at any reader, and it may skip details like the Rs 1,500 allowance or the probation rule.
```

Strong prompt (four elements from Session 1.1):
```
Summarise the attached policy for a new employee in their first week.
Format: 5 bullet points, each starting with a bold label.
Constraints: Under 90 words. Include every number and day mentioned in the policy for office attendance and allowances.
```

Expected:
```
Five labelled bullets such as:
- **Eligibility:** hybrid only after the 3-month probation.
- **Office days:** at least 3 per week; Tuesday and Thursday mandatory.
- **Remote days:** 2 per week, within India only.
- **Allowance:** Rs 1,500 per month internet allowance.
- **Core hours:** 11 am–4 pm IST, reachable on Slack.
(Exact wording varies.)
```

**Key point**
**Uploading puts the document into the context window — your summary prompt still needs audience, format and limits to get a useful result.**

**Room check** `(30 sec)`
> **Ask:** "You upload a 300-page annual report and ask for a summary. Based on Session 1.1, why might the summary miss details from later chapters?"
> **Answer:** The report may exceed or crowd the context window, so parts can be truncated or only lightly covered — better to summarise section by section (a chain).

**Student try** `(3 min)`
Upload or paste any short public document (a news article, a public circular, or the BrightPath policy shared in chat). Prompt for a 3-bullet summary for a specific audience of your choice.
Success: You get exactly 3 bullets, written for the audience you named, and each bullet matches something actually in the document.

---

## SEGMENT 2 — Grounding: Answering Only from the Uploaded Document `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 1 the summary looked right. Now ask a question the policy *doesn't* answer — like 'Can I claim a chair?' — and watch whether the AI admits that or fills the gap from general knowledge."

**Concept** `(4 min)`
An open-book exam has one rule: answer from the book, not from memory. If the book doesn't cover it, you write "not in the text" — you don't guess.

**A grounded prompt instructs the model to answer only from the supplied reference text, to say clearly when the answer is not in that text, and ideally to quote or cite the section it used.**

Why it matters: without grounding, the model blends your document with its general knowledge — and you can't tell which parts came from your company's actual policy.

A grounding instruction has three parts:
1. **Source rule:** "Answer only using the attached document."
2. **Fallback rule:** "If the answer is not in the document, reply exactly: 'Not stated in the document.'"
3. **Evidence rule:** "Quote the sentence or name the section you used."

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  Q["Question"] --> C{"Is the answer<br/>in the document?"}
  C -- Yes --> A["Answer + quote<br/>the section used"]
  C -- No --> N["'Not stated in<br/>the document.'"]
```

> **Say while pointing:** "Without a grounding prompt, the model quietly invents a third arrow out of this diamond — 'answer from general knowledge' — and that's the one we're shutting off."

**Implementation / Demonstration** `(7 min)`
Live in ChatGPT (Free plan). Upload the BrightPath policy.

Ungrounded question:
```
Can I get reimbursed for buying an office chair for working from home?
```

Expected:
```
Often a general answer such as "Many companies offer a home-office allowance; check with HR…", possibly suggesting it may be reimbursable — mixing general knowledge with the document.
```

Grounded prompt:
```
Answer only using the attached policy document. If the answer is not in the document, reply exactly: "Not stated in the document." For every answer, quote the sentence you used and name its section number.

Question 1: Can I get reimbursed for buying an office chair for working from home?
Question 2: Can I work remotely from Dubai for two weeks?
Question 3: Does the company pay for my mobile phone bill?
```

Expected:
```
Q1: No. "The company does not reimburse furniture purchases." (Section 5)
Q2: Only with written approval from HR at least 30 days in advance. "Working from another country requires written approval from HR at least 30 days in advance." (Section 4)
Q3: Not stated in the document.
```

Point out Q3: the policy mentions an *internet* allowance, not a phone bill — a correct grounded answer refuses to stretch one into the other.

**Key point**
**Ground every document question: answer only from the file, say "not stated" when it isn't there, and quote the section used.**

**Room check** `(30 sec)`
> **Ask:** "Which of the three grounding rules lets you check the answer in seconds?"
> **Answer:** The evidence rule — quoting the sentence and section lets you find and verify it in the document immediately.

**Student try** `(3 min)`
Using the BrightPath policy, write a grounded prompt (all three rules) and ask: "Are interns allowed to work from home on Fridays?"
Success: The answer says interns must work from the office every working day, quotes Section 2, and doesn't add outside information.

---

## Break 1 `(5 min)`

Re-entry hook: "Grounding fixed questions about *your* document. But what happens when you ask an AI about something that happened last month — something no document you uploaded mentions? After the break: the AI's calendar problem."

---

## SEGMENT 3 — Knowledge Cutoff: Why an AI Can Be Out of Date `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 2, when the answer wasn't in the document, the model's fallback was its own training. So how old *is* that training? That's the knowledge cutoff."

**Concept** `(4 min)`
Picture someone returning from a year at an Antarctic research station with no internet. They're smart and well-read — but ask them who won last month's cricket series and they'll either say they don't know or confidently give you last year's result.

**A model's knowledge cutoff is the date after which no information was included in its training data; the model has no built-in knowledge of events, prices, rules or releases after that date.**

Why it matters: questions about recent facts — prices, interest rates, laws, product launches, job openings, election results — can get outdated or invented answers unless the tool searches the web and shows sources, and even then you must open those sources.

| Question type | Cutoff risk | What to do |
|---|---|---|
| Stable concepts ("What is compound interest?") | Low | Use the answer, sanity-check |
| Slow-changing facts ("Capital of a country") | Low to medium | Quick check |
| Recent or changing facts ("Current repo rate", "latest tax slab") | High | Use web search with sources, then open the source |

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  T["Training data<br/>(up to the cutoff)"] --> CO["Knowledge cutoff"]
  CO --> G["Gap: events after cutoff<br/>unknown to the model"]
  G --> N["Today"]
```

> **Say while pointing:** "Everything to the right of the cutoff marker is invisible to the model unless the tool searches the web — and that gap grows every day the model stays in use."

**Implementation / Demonstration** `(7 min)`
Live in two tools.

In Claude (Free plan):
```
What is your knowledge cutoff date? Then tell me: what is the latest version of the iPhone available today?
```

Expected:
```
The model states an approximate cutoff (month/year) and either names the newest iPhone it knows of with a caveat that newer models may exist, or — if the tool runs a web search — returns a current answer with source links. The response depends on the tool's settings and plan.
```

In Gemini (Free plan) — a tool that can use Google Search:
```
What is the current RBI repo rate? Give the date of the decision and the source link.
```

Expected:
```
A rate with a decision date and a link (e.g. RBI or a news site). Open the link live and confirm the date and figure match — if no link is given, treat the number as unverified.
```

Teaching move: ask the class — "If the first tool answered without searching, how would you know if its answer was out of date?" (You wouldn't, from the answer alone — check the date of the source.)

**Key point**
**Anything that changes over time needs a dated, current source — a model's training stops at its cutoff, even when its tone doesn't.**

**Room check** `(30 sec)`
> **Ask:** "Your manager asks an AI chatbot for 'the new income-tax slabs announced in this year's Budget'. What's the risk, and what do you do?"
> **Answer:** The Budget may be after the model's cutoff, so the answer could be old or invented. Use a tool with web search and open the official source (e.g. the government's Budget or Income Tax website) to confirm.

**Student try** `(3 min)`
Ask any tool: "What is your knowledge cutoff?" and then ask one question about something that happened in the last month. Post in chat: the cutoff it stated, and whether the recent answer came WITH a source link or WITHOUT.
Success: You post both items and say whether you'd trust the recent answer as-is (only if it has a source you opened).

---

## SEGMENT 4 — Grounded vs Unsupported: Classifying Every Claim `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 2, our grounded prompt behaved well. But prompts reduce errors — they don't eliminate them. The final safety net is you, checking each claim against the document."

**Concept** `(4 min)`
An auditor doesn't say "the accounts look fine". They tick each line: "matches the invoice", "matches the bank statement", "no supporting document". Every line gets a verdict.

**A claim is grounded if the provided source text directly states or clearly supports it; it is unsupported if it is missing from, goes beyond, or contradicts the source — even if it sounds reasonable or is true elsewhere.**

Why it matters: an AI summary can be 90% right and still contain one unsupported line — and that one line, repeated in an email to your team, is the one that causes the problem.

The 3-step claim check:
1. **Split** the answer into individual claims (one fact each).
2. **Find** the exact supporting line in the document.
3. **Label** each claim: GROUNDED (with section) or UNSUPPORTED (missing / goes beyond / contradicts).

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  A["AI answer"] --> S["Split into<br/>single claims"]
  S --> F{"Exact supporting<br/>line in the source?"}
  F -- Yes --> G["GROUNDED<br/>(note section)"]
  F -- "No / goes beyond / contradicts" --> U["UNSUPPORTED<br/>→ remove or fix"]
```

> **Say while pointing:** "The diamond asks for an *exact* line — 'it sounds like something the policy would say' takes the bottom arrow."

**Implementation / Demonstration** `(7 min)`
Show this AI-generated summary of the BrightPath policy on screen (prepared in advance; contains planted errors). Ask learners to vote on each claim before you reveal.

> "BrightPath employees can work from home 2 days a week after probation. Tuesday and Friday are mandatory office days. Hybrid employees get Rs 1,500 per month for internet and a one-time Rs 5,000 home-office setup grant. Remote work is allowed from anywhere with a stable connection. Core hours are 11 am to 4 pm IST."

| # | Claim | Verdict | Evidence |
|---|---|---|---|
| 1 | Work from home 2 days a week after probation | GROUNDED | Sections 2 and 4 |
| 2 | Tuesday and Friday are mandatory office days | UNSUPPORTED — contradicts | Section 3 says Tuesday and **Thursday** |
| 3 | Rs 1,500 per month internet allowance | GROUNDED | Section 5 |
| 4 | One-time Rs 5,000 home-office setup grant | UNSUPPORTED — missing | Not in the policy; Section 5 says furniture is not reimbursed |
| 5 | Remote work from anywhere with a stable connection | UNSUPPORTED — goes beyond | Section 4: within India; abroad needs HR approval |
| 6 | Core hours 11 am–4 pm IST | GROUNDED | Section 6 |

Then show AI-assisted checking — live in Gemini (Free plan), with the policy uploaded:
```
Here is a summary of the attached policy. Split it into individual claims. For each claim, label it GROUNDED or UNSUPPORTED, quote the supporting sentence from the policy, or write "no supporting sentence". Use a table.

[paste the summary above]
```

Expected:
```
A table of 6 claims matching the instructor table: claims 2, 4 and 5 labelled UNSUPPORTED with reasons, claims 1, 3 and 6 GROUNDED with quotes. If the AI misses one, that is the teaching point: the AI check helps, but you confirm every UNSUPPORTED and GROUNDED label yourself against the document.
```

**Key point**
**Every claim gets a verdict and a source line — no supporting line means it doesn't go into your work.**

**Room check** `(30 sec)`
> **Ask:** "An AI says 'Employees get a company laptop and a company phone.' The policy only mentions a laptop. Grounded or unsupported — and which part?"
> **Answer:** The laptop part is grounded (Section 5); the company phone part is unsupported (missing) — so the claim as written is unsupported and must be corrected.

**Student try** `(3 min)`
Classify these two claims against the BrightPath policy and post your verdicts with section numbers: (a) "Medical emergencies allow up to 4 weeks of full remote work with team-lead and HR approval." (b) "Employees can use personal laptops if they connect via VPN."
Success: (a) GROUNDED — Section 8. (b) UNSUPPORTED — contradicts Section 7 (company data only on the company laptop through the VPN).

---

## Break 2 `(5 min)`

Re-entry hook: "You've now got four skills: upload and summarise, ground, check the cutoff, and classify claims. After the break we chain them into one workflow you can reuse every time a document lands on your desk."

---

## SEGMENT 5 — End-to-End: A Document Workflow You Can Trust `(17 min)`

**Hook-in** `(30 sec)`
"In 'Prompting Patterns: Chaining Critique and Personas' you built chains and templates. Let's apply both to documents so you never have to remember these steps under deadline pressure."

**Concept** `(4 min)`
Pilots run the same pre-flight checklist every single time, no matter how experienced they are — because the checklist catches the mistake the expert is too busy to notice.

**A trusted document workflow is a fixed sequence — upload, grounded summary, grounded Q&A, claim check against the source, and a cutoff check for any outside facts — applied every time before an AI answer about a document is used in real work.**

Why it matters: following the same steps each time makes fact-checking a habit instead of an afterthought, and turns "the AI said so" into "the document says so, Section 4".

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  U["1. Upload"] --> S["2. Grounded<br/>summary"] --> Q["3. Grounded Q&A<br/>with quotes"] --> C["4. Check each claim<br/>vs the source"] --> K["5. Outside or recent facts?<br/>Check a dated source"] --> O["Use it"]
```

> **Say while pointing:** "Steps 4 and 5 on the right are the ones people skip — and they're the only ones that make the output safe to use."

**Implementation / Demonstration** `(7 min)`
Build and run a reusable template (from last session) for the workflow, live in ChatGPT (Free plan) with the BrightPath policy uploaded:

```
You are a careful HR analyst.
Use only the attached document: [DOCUMENT_NAME].
Step 1: Summarise it for [AUDIENCE] in [N] bullet points.
Step 2: Answer this question: [QUESTION]
Rules: If something is not in the document, write "Not stated in the document." After every bullet and answer, add the section number in brackets.
Step 3: List any statement in your answer that relies on information outside the document.
```

Fill: [DOCUMENT_NAME] = BrightPath Hybrid Work Policy; [AUDIENCE] = team leads; [N] = 4; [QUESTION] = "Can a team lead choose Monday as the third office day?"

Expected:
```
Four bullets for team leads, each ending with a section number (e.g. "[Section 3]"). Answer: Yes — the third office day is chosen by each team lead, in addition to the mandatory Tuesday and Thursday [Section 3]. Step 3: "None" (or a short list if it added outside information).
```

Then finish step 4 manually: pick two cited sections, open the document, and confirm both quotes on screen.

**Key point**
**Upload, ground, cite, check each claim, and date-check outside facts — every time, before you use it.**

**Room check** `(30 sec)`
> **Ask:** "The workflow output says '[Section 6]' next to a claim. Is that enough to use it?"
> **Answer:** No — a section label can be wrong too. Open Section 6 and confirm it actually supports the claim (step 4).

**Student try** `(3 min)`
Fill the workflow template with your own [AUDIENCE] and [QUESTION] about the BrightPath policy, run it, then verify one cited section yourself. Post the question, the AI's answer, and CONFIRMED or NOT CONFIRMED.
Success: You post a section-cited answer and your own verification verdict.

---

## SEGMENT 6 — Common Mistakes `(10 min)`

### Mistake 1: "Summarise this" with no audience or format

**Wrong:** `Summarise this.`
**Right:** `Summarise this for new joiners in 5 bullets, under 90 words, including every number.`
**Why it matters:** Unscoped summaries drop the details your reader actually needs.

### Mistake 2: Asking document questions without grounding

**Wrong:** `Can I claim a chair?`
**Right:** `Answer only from the attached policy. If not stated, say "Not stated in the document." Quote the section.`
**Why it matters:** Without grounding, general knowledge gets mixed into a company-specific answer.

### Mistake 3: Trusting a chatbot for recent facts (live room check)

> **Ask:** "A teammate pastes 'the latest GST rate on restaurant bills' from a chatbot into a client proposal with no link. What's wrong?"
> **Answer:** Tax rates change and may be after the model's knowledge cutoff; with no dated source, it's unverified. Confirm it on an official source before using it.

### Mistake 4: Accepting "sounds right" as grounded

**Wrong:** "The policy probably allows a setup grant — most companies do."
**Right:** "No line in the policy mentions a setup grant → UNSUPPORTED."
**Why it matters:** Plausible-but-missing claims are the hardest errors to spot.

### Mistake 5: Trusting the AI's own claim check

**Wrong:** "Gemini labelled everything GROUNDED, so we're done."
**Right:** Spot-check the quoted lines yourself, especially for numbers, days and names.
**Why it matters:** The checker is also an LLM and can miss or misquote.

### Mistake 6: Uploading confidential files to a public tool

**Wrong:** Uploading a client contract to a free chatbot to summarise it.
**Right:** Use your company's approved AI tool, or remove confidential details first (Session 1.2).
**Why it matters:** Uploads can breach confidentiality and company policy — BrightPath's own Section 7 forbids it.

---

## SEGMENT 7 — Session Recap `(15 min)`

| Learning Outcome | What to Remember |
|---|---|
| Uploading and summarising a document in a free AI chat tool | The file enters the context window; your prompt still needs audience, format and limits. |
| Write a prompt that instructs the model to answer only from supplied reference text | Source rule + fallback ("Not stated in the document") + evidence (quote and section). |
| Describe a model's knowledge cutoff and its effect on recent-fact questions | The model knows nothing after its cutoff; recent facts need a dated, current source. |
| Classify a generated claim as grounded in or unsupported by the provided context | Grounded = an exact supporting line exists; otherwise unsupported (missing, goes beyond, contradicts). |
| Fact-checking every AI-generated claim against the source before using it | Split, find the line, label — every claim, every time. |

**10-Question Recap Quiz** (Zoom poll or cold-call; answers in Appendix)

1. When you upload a file to a chat tool, where does its text go?
2. Why might a summary of a very long document miss details?
3. Name the three parts of a grounding instruction.
4. What exact reply should a grounded prompt give when the answer isn't in the document?
5. Define knowledge cutoff in one sentence.
6. Give one example of a question with high knowledge-cutoff risk.
7. What should you check about a source given for a recent fact?
8. The policy says "Tuesday and Thursday"; the AI says "Tuesday and Friday". Grounded or unsupported, and which type?
9. Name the three steps of the claim check.
10. Why isn't an AI's own GROUNDED label enough?

**Path forward:**
**Variables and Condition Logic in Colab** — This closes Module 1: you can now choose tools, prompt with patterns, and work with documents you can trust. Next session we start Python for Data in Google Colab — running your first code cells, storing values in variables, and writing if/else rules — the foundation for analysing data yourself rather than only asking AI about it.

---

## SECTION 11: Instructor Companion Appendix

### Instructor Notes
- Share `brightpath_hybrid_work_policy.txt` in the Zoom chat at the start so learners can upload the same file and get comparable answers.
- Free-plan upload limits, supported file types and web-search availability change often — test each tool's upload the day before class.
- The Segment 4 summary has three planted errors (Friday, setup grant, "anywhere"). Don't reveal them early; let the class find them.
- Common Q: "Is pasting text safer than uploading a file?" Same data-privacy rules apply either way — content enters the provider's system.
- Common Q: "Does grounding guarantee no hallucination?" No — it reduces it. That's why Segment 4's claim check exists.

### Materials Checklist
- [ ] `data/brightpath_hybrid_work_policy.txt` downloaded and ready to share
- [ ] ChatGPT, Claude and Gemini free accounts open, upload tested in each
- [ ] Segment 4 planted-error summary on a slide
- [ ] Workflow template from Segment 5 in a notes file
- [ ] Zoom polls set up for the 10-question quiz

### Timing Contingencies
- If running short: in Segment 3 run only the Gemini repo-rate demo; in Segment 4 skip the AI-assisted check and keep the manual table.
- If ahead: have learners write their own planted-error summary of the policy and swap with a partner in breakout rooms.

### Answer Key
- Segment 2 student try: interns must work from the office every working day (Section 2).
- Segment 4 student try: (a) GROUNDED, Section 8; (b) UNSUPPORTED, contradicts Section 7.
- Quiz: 1. Into the model's context window. 2. It may exceed or crowd the context window, so parts are truncated or covered lightly. 3. Source rule, fallback rule, evidence rule. 4. "Not stated in the document." 5. The date after which no information was included in the model's training data. 6. Any recent/changing fact: current interest rates, latest tax slabs, recent product launches, election results, prices. 7. That it's current (dated) and actually states the fact — open it. 8. Unsupported — contradicts the source. 9. Split into claims, find the supporting line, label each. 10. The checker is also an LLM and can mislabel or misquote; you must confirm against the document.

### Demo Document (full text of `data/brightpath_hybrid_work_policy.txt`)

BrightPath Analytics Pvt. Ltd. — Hybrid Work Policy (Version 2.1, effective 1 January 2027)

1. **Purpose** — This policy explains how employees at BrightPath Analytics can combine office and remote work.
2. **Eligibility** — All full-time employees who have completed their 3-month probation period are eligible for hybrid work. Interns and employees on probation must work from the office every working day.
3. **Office attendance** — Eligible employees must work from the office at least 3 days per week. Tuesday and Thursday are mandatory office days for all teams. The third office day is chosen by each team lead.
4. **Remote work days** — Employees may work remotely on the remaining 2 working days. Remote work must be done from within India. Working from another country requires written approval from HR at least 30 days in advance.
5. **Equipment and allowance** — BrightPath provides a company laptop to every employee. Eligible hybrid employees receive an internet allowance of Rs 1,500 per month, paid with the monthly salary. The company does not reimburse furniture purchases.
6. **Working hours** — Core collaboration hours are 11:00 am to 4:00 pm IST. Employees must be reachable on Slack during core hours on remote days.
7. **Data security** — Company data may only be accessed on the company laptop through the company VPN. Employees must not upload client data to any public AI tool or personal cloud storage.
8. **Exceptions** — Medical or family emergencies may allow full remote work for up to 4 weeks, with approval from both the team lead and HR.
9. **Contact** — Questions about this policy should be sent to hr-policy@brightpath.example.

### Glossary
| Term | Meaning |
|---|---|
| Upload / attach | Adding a file to the chat so its text enters the context window |
| Grounding | Restricting the model to answer only from supplied reference text |
| Reference text / source | The document the answer must come from |
| Knowledge cutoff | The date after which the model has no training data |
| Grounded claim | A claim directly supported by a line in the source |
| Unsupported claim | A claim missing from, going beyond, or contradicting the source |
| Claim check | Splitting an answer into claims and verifying each against the source |
