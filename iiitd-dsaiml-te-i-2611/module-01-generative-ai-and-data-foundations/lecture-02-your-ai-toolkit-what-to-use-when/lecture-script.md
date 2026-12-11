# Instructor Reference: Session 1.2 — Your AI Toolkit: What to Use When

Duration: 86 min teaching + 2 × 5-min breaks + 24 min final block (Common Mistakes 10 + Recap 14) = 120 min
Domain: Conceptual | Tools: ChatGPT (Free plan), Claude (Free plan), Gemini (Free plan), Perplexity (Free plan) | Prior: How AI and LLMs Work with Prompts | Next: Prompting Patterns: Chaining Critique and Personas | Visual load: Medium

**Goal:** Equip learners to pick the right AI tool for a work task, compare tools on the same task, judge unfamiliar tools and vendor claims, choose between zero-shot and few-shot prompting, and use AI safely by verifying answers and protecting sensitive data.

**Student profile:** A beginner who now knows how an LLM works (tokens, temperature, hallucination) but defaults to whichever chatbot they opened first for every task.

**Key outcome:** Each learner can name the best-fit tool category for a task, run one task through three tools and state each tool's trade-off, and say what must never be pasted into a public chatbot.

| LO_ID | Learning Outcome | Segment |
|---|---|---|
| PROMPT-040 | Classify a work task into the AI tool category that suits it: writing, research, images, presentations or productivity | 1 |
| PROMPT-041 | Compare the output of one task run through three AI tools and name the trade-off of each | 2 |
| AIBIZ-018 | Classify an AI vendor's claim as backed by verifiable evidence or as an unverifiable superlative | 3 |
| PROMPT-003 | Compare zero-shot and few-shot prompting by the task types each suits | 4 |
| LLMEVAL-015 | Analyze a generated answer to identify hallucinated entities and citations | 5 |
| ETHICS-040 | Identify information unsafe to paste into a public AI chatbot | 5 |

| Block | Minutes | Running total |
|---|---|---|
| Segment 1 — Tool categories and matching a tool to the task | 17 | 17 |
| Segment 2 — One task, three tools | 17 | 34 |
| Break 1 | 5 | 39 |
| Segment 3 — Sizing up a tool you have never seen | 17 | 56 |
| Segment 4 — Zero-shot vs few-shot | 17 | 73 |
| Break 2 | 5 | 78 |
| Segment 5 — Catching hallucinations and what never to share | 18 | 96 |
| Segment 6 — Common Mistakes | 10 | 106 |
| Segment 7 — Session Recap and Quiz | 14 | 120 |

---

## SEGMENT 1 — Tool Categories: Matching a Tool to the Task `(17 min)`

> Instructor note: Learners met next-token prediction, context windows and hallucination in "How AI and LLMs Work with Prompts". Reference them by name only; do not reteach.

**Hook-in** `(30 sec)`
"Last session we said every LLM is a next-token predictor. If they all work the same way underneath, why are there hundreds of AI tools? Because the wrapper around the model — search, image generation, slides, your email — decides what job it's good at."

**Concept** `(4 min)`
Think of a toolbox at home. A hammer, a screwdriver and a spanner are all made of steel, but you would not tighten a bolt with a hammer. AI tools are similar: many share similar models inside, but each is built and connected for a different job.

**An AI tool category is a group of AI tools defined by the kind of work output they are built for — writing, research, images, presentations, or productivity inside the apps you already use.**

Why it matters: starting with the right category saves time and reduces errors — a research tool that cites live web sources is a better start for "latest market numbers" than a general chatbot answering from training data.

| Category | Typical job | Example tools (free tiers vary) |
|---|---|---|
| Writing | Drafting, rewriting, summarising, tone changes | ChatGPT, Claude, Gemini |
| Research | Answers with linked sources from the live web | Perplexity, Gemini (with Google Search) |
| Images | Creating or editing pictures from a text description | ChatGPT image generation, Gemini, Canva AI |
| Presentations | Turning an outline into slides | Gamma, Canva, Copilot in PowerPoint |
| Productivity | AI inside email, docs, sheets and meetings | Gemini in Google Workspace, Copilot in Microsoft 365 |

**Visual** `(visual only, no extra time)`

```mermaid
flowchart TD
  Q["What output do I need?"] --> W["Words I'll edit<br/>→ Writing tool"]
  Q --> R["Facts with sources<br/>→ Research tool"]
  Q --> I["A picture<br/>→ Image tool"]
  Q --> P["Slides<br/>→ Presentation tool"]
  Q --> D["Help inside Gmail / Docs / Excel<br/>→ Productivity tool"]
```

> **Say while pointing:** "Always start at the top question — the *output* you need picks the branch, not the tool you happen to have open."

**Implementation / Demonstration** `(7 min)`
Worked example — classify six real work tasks live. Reveal answers one at a time.

| Work task | Best-fit category | Why |
|---|---|---|
| Rewrite a harsh customer reply in a polite tone | Writing | Output is text you will edit |
| Find the current repo rate set by the RBI, with a source | Research | Needs a live, cited source — a chatbot's training data may be out of date |
| Create a poster image for a Diwali office party | Images | Output is a picture |
| Turn a 1-page project plan into 8 slides | Presentations | Output is a slide deck |
| Summarise the last 20 emails in your Gmail inbox | Productivity | AI needs access to your own app data |
| Draft 5 interview questions for a data-analyst role | Writing | Output is text you will edit |

Live in Perplexity (Free plan):
```
What is the current RBI repo rate? Give the source.
```

Expected:
```
A short answer stating the current repo rate, with numbered source links (e.g. RBI website or news outlets) shown beside or below the answer. The exact rate depends on the latest RBI policy.
```

**Key point**
**Pick the category from the output you need — words, sourced facts, pictures, slides, or help inside your own apps.**

**Room check** `(30 sec)`
> **Ask:** "You need to know which smartphones launched in India *last week*, with links. Writing tool or research tool?"
> **Answer:** Research tool — the task needs recent facts with sources, which a writing chatbot answering from training data may not have.

**Student try** `(3 min)`
Classify these in the Zoom chat: (a) a logo idea for a bakery, (b) a summary of today's Google Meet call notes in your Docs, (c) a cover letter draft.
Success: (a) Images, (b) Productivity, (c) Writing.

---

## SEGMENT 2 — One Task, Three Tools: ChatGPT, Claude and Gemini `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 1, ChatGPT, Claude and Gemini all landed in the same 'Writing' row. So are they interchangeable? Let's give all three the exact same job and look closely."

**Concept** `(4 min)`
Think of asking three chefs to cook the same dal from the same ingredients. All three bowls are dal, but one is spicier, one is creamier, and one comes out faster. You only see the difference when you taste them side by side.

**A side-by-side tool comparison is running the identical prompt through several AI tools and judging each output against the same criteria — accuracy, completeness, tone, format-following and length — to identify each tool's trade-off.**

Why it matters: no single tool is best at everything, and tools change often, so a quick side-by-side test on *your* task beats relying on someone else's ranking.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  P["Same prompt"] --> A["ChatGPT"]
  P --> B["Claude"]
  P --> C["Gemini"]
  A --> S["Score on the same<br/>5 criteria"]
  B --> S
  C --> S
  S --> T["Trade-off of each tool"]
```

> **Say while pointing:** "The one box on the left is the key — if the prompt is different, the comparison on the right means nothing."

**Implementation / Demonstration** `(7 min)`
Open ChatGPT, Claude and Gemini in three tabs. Paste this identical prompt into each:

```
Task: Write a polite email to a client explaining that their order of 200 office chairs will arrive 5 days late.
Context: The delay is due to a supplier strike. The client is a long-term customer.
Format: Subject line plus no more than 3 short paragraphs.
Constraints: Under 120 words. Offer a 5% discount on this order. No blame on the supplier by name.
```

Expected:
```
Three usable emails, each with a subject line and a 5% discount. Typical differences to look for: one is shorter and more direct, one is warmer and more apologetic, one may exceed the word limit or add an extra paragraph. Exact outputs vary run to run.
```

Fill this scoring table live with the class (1 = poor, 3 = good). The scores below are an illustrative example — score what your actual outputs show:

| Criterion | ChatGPT | Claude | Gemini |
|---|---|---|---|
| Followed format (subject + ≤3 paragraphs) | 3 | 3 | 2 |
| Within 120 words | 3 | 2 | 3 |
| Tone fits a long-term client | 2 | 3 | 2 |
| Included the 5% discount | 3 | 3 | 3 |
| Avoided naming/blaming supplier | 3 | 3 | 3 |
| **Trade-off in one line** | Fast and concise, slightly formal | Warmest tone, a little long | Concise but drifted from the format |

**Key point**
**Compare tools on one identical prompt and the same criteria — the "best" tool is the one that wins on the criteria your task cares about.**

**Room check** `(30 sec)`
> **Ask:** "A colleague says 'Claude is better than ChatGPT' after asking Claude for an email and ChatGPT for a poem. What's wrong with that comparison?"
> **Answer:** The prompts were different, so the outputs can't be compared — a fair comparison needs the identical prompt and the same criteria.

**Student try** `(3 min)`
Send this prompt to any two tools: "Explain what an EMI is to a first-time borrower in 3 sentences." Post in chat which one you'd use and one trade-off of the other.
Success: Your message names a preferred tool and a specific trade-off (e.g. "Gemini used jargon like 'amortisation'", "ChatGPT went to 4 sentences").

---

## Break 1 `(5 min)`

Re-entry hook: "You've now compared three famous tools. But next month someone will send you a link to a tool you've never heard of, with a homepage that says 'The world's most accurate AI'. After the break: how to size it up in five minutes."

---

## SEGMENT 3 — Sizing Up a Tool You Have Never Seen `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 2 we judged tools by testing them ourselves. With a new tool, the first thing you see is not output — it's marketing. Let's learn to read marketing like an analyst."

**Concept** `(4 min)`
Think of two ads for a pressure cooker. One says "India's best cooker!" The other says "ISI-certified, 5-year warranty, tested for 10,000 whistles." Only the second gives you something you can check.

**A verifiable claim names specific, checkable evidence — a named test or benchmark, a number, a published report, a certification or a customer you can contact; an unverifiable superlative is praise like "best", "most accurate" or "revolutionary" with nothing you can check.**

Why it matters: tools that will touch your work data deserve evidence, not adjectives — and a 5-minute check prevents wasted trials and data-privacy surprises.

Five-question checklist for any unfamiliar AI tool:
- [ ] What category from Segment 1 is it, and what exactly does it output?
- [ ] Which claims on the homepage are verifiable, and which are superlatives?
- [ ] What does the free plan include and limit?
- [ ] What does the privacy policy say about using my data for training?
- [ ] Does it beat my current tool on a 2-minute side-by-side test of my real task?

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  C["Vendor claim"] --> Q{"Can I check it<br/>against named evidence?"}
  Q -- Yes --> V["Verifiable<br/>→ go check it"]
  Q -- No --> U["Unverifiable superlative<br/>→ ignore until tested"]
```

> **Say while pointing:** "Every claim goes through this one diamond — the question isn't 'does it sound impressive?', it's 'can I check it?'"

**Implementation / Demonstration** `(7 min)`
Worked example — classify these claims (from a fictional tool, "WriteWizard AI"). Show one at a time and poll the class.

| Claim | Verifiable or superlative? | What you could check |
|---|---|---|
| "The smartest AI writer on the planet." | Unverifiable superlative | Nothing — "smartest" has no test named |
| "Rated 4.6/5 from 2,300 reviews on G2 (Oct 2026)." | Verifiable | Open G2 and look up the rating and count |
| "Revolutionary results guaranteed." | Unverifiable superlative | No result or measure is named |
| "Scored 88% on the public MMLU benchmark; full report linked." | Verifiable | Open the linked report and the benchmark's own leaderboard |
| "Trusted by thousands of businesses." | Unverifiable (vague) | No named customers or count source |
| "SOC 2 Type II certified; report available on request." | Verifiable | Request the report |

Then use AI to help — live in Claude (Free plan):
```
Here is a product homepage claim list:
1. "The most powerful AI assistant ever built"
2. "Used by 4 of the top 10 Indian banks (case studies linked)"
3. "10x faster than any competitor"
For each, label it VERIFIABLE or UNVERIFIABLE SUPERLATIVE and say what evidence would make it checkable. Use a table.
```

Expected:
```
A 3-row table: claim 1 UNVERIFIABLE SUPERLATIVE; claim 2 VERIFIABLE (check the linked case studies); claim 3 UNVERIFIABLE as written (no benchmark, task or competitor named) with a suggestion of the evidence needed.
```

**Key point**
**If you can't name what you'd check, it's a superlative — treat it as marketing until your own test proves otherwise.**

**Room check** `(30 sec)`
> **Ask:** "'Our AI reduces report-writing time by 40%, based on a study of 120 analysts, methodology linked.' Verifiable or superlative?"
> **Answer:** Verifiable — it names a number, a sample size and a linked methodology you can check.

**Student try** `(3 min)`
Write one unverifiable superlative and rewrite it as a verifiable claim for an imaginary AI resume-writing tool. Post both in chat.
Success: Your rewritten claim includes at least one checkable element — a number, a named source, a named test or a linked report.

---

## SEGMENT 4 — Zero-Shot vs Few-Shot: Asking With or Without Examples `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 2's email test, we described what we wanted in words. But sometimes it's easier to *show* the model what you want than to describe it. That's the difference between zero-shot and few-shot."

**Concept** `(4 min)`
Teaching a new team member to tag support tickets: you can either explain the rules ("label billing issues as BILLING…"), or hand them three tickets you've already labelled and say "do the rest like these". For familiar tasks, the explanation is enough. For your company's own quirky style, the examples work far better.

**Zero-shot prompting gives the model only an instruction with no examples; few-shot prompting includes a small number of worked input → output examples in the prompt so the model copies their pattern, format and labels.**

Why it matters: zero-shot is faster for common, well-understood tasks (summarise, translate, draft an email); few-shot is better when you need a specific format, custom labels or a house style the model can't guess.

| | Zero-shot | Few-shot |
|---|---|---|
| What you give | Instruction only | Instruction + 2–5 examples |
| Best for | Common tasks: summarise, translate, explain, draft | Custom labels, strict formats, house style, consistent tone |
| Effort | Low | Medium (you write examples) |
| Risk | Model guesses your format | Model may copy example quirks too closely |

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  T["Task"] --> Q{"Can the model guess the<br/>exact format or labels I want?"}
  Q -- Yes --> Z["Zero-shot:<br/>instruction only"]
  Q -- No --> F["Few-shot:<br/>instruction + 2–5 examples"]
```

> **Say while pointing:** "This diamond is the whole decision — if the model would have to guess your labels or format, move right to few-shot."

**Implementation / Demonstration** `(7 min)`
Live in ChatGPT (Free plan). Task: tag customer feedback with the company's own labels.

Zero-shot prompt:
```
Classify this customer feedback: "The app keeps logging me out every time I switch to UPI payment."
```

Expected:
```
A free-form answer such as "Category: Technical issue / Bug — Sentiment: Negative", in the model's own label names and layout.
```

Few-shot prompt:
```
Classify customer feedback using only these labels: APP-BUG, PAYMENT, DELIVERY, PRAISE.
Answer with the label only.

Feedback: "My parcel reached 3 days late." -> DELIVERY
Feedback: "Love the new dark mode!" -> PRAISE
Feedback: "Money was debited twice for one order." -> PAYMENT

Feedback: "The app keeps logging me out every time I switch to UPI payment." ->
```

Expected:
```
APP-BUG
```
(Some runs may answer PAYMENT, since UPI is mentioned — use this to discuss that examples set the format, but ambiguous cases still need a clear rule or an extra example.)

**Key point**
**Use zero-shot when the model already knows what "good" looks like; use few-shot when you need it to copy your exact labels, format or style.**

**Room check** `(30 sec)`
> **Ask:** "You want 50 product descriptions in your company's exact 3-line style with a fixed emoji at the end. Zero-shot or few-shot?"
> **Answer:** Few-shot — a specific house format is best shown with 2–3 examples rather than described.

**Student try** `(3 min)`
Write a few-shot prompt with 2 examples that converts dates like "14 Dec 2026" into "2026-12-14", then test it on "9 Jan 2027".
Success: The model returns exactly `2027-01-09` in the same format as your examples.

---

## Break 2 `(5 min)`

Re-entry hook: "Every output we've seen today *looked* good. Last session you saw a model invent citations. In the final segment, you'll learn a repeatable way to catch that — and the one category of mistake that can't be undone: pasting the wrong thing into a chatbot."

---

## SEGMENT 5 — Catching Hallucinations and What Never to Share `(18 min)`

**Hook-in** `(30 sec)`
"In 'How AI and LLMs Work with Prompts' we saw *why* models hallucinate. Today it's about catching it — a checklist you can run in two minutes on any answer — and then protecting what goes *in*."

**Concept** `(4 min)`
Part A — Think of a newspaper fact-checker. They don't reread the article for style; they underline every name, number, date and quote, and check each one against an original source.

**Checking for hallucinations means isolating every checkable item in an AI answer — named people, organisations, numbers, dates, quotes, citations and links — and confirming each one against a trusted, primary source.**

Part B — Think of a public library photocopier. You wouldn't leave your bank statement on it, because you don't control who sees it next.

**Information unsafe to paste into a public AI chatbot is anything that could harm you, your customers or your employer if it were stored, reviewed by people, or used for training — passwords, OTPs, government IDs, financial account details, other people's personal data, health records and confidential company information.**

Why it matters: verification protects the quality of your work; data discipline protects people — and a leak, unlike a typo, can't be fixed afterwards.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  A["AI answer"] --> U["Underline names, numbers,<br/>dates, quotes, citations, links"]
  U --> C["Check each against<br/>a trusted source"]
  C --> K["Keep: confirmed"]
  C --> X["Fix or remove:<br/>not found / mismatched"]
```

> **Say while pointing:** "The middle step is where the work happens — every underlined item gets its own check before anything reaches the 'keep' box."

**Implementation / Demonstration** `(8 min)`
Part A — Live in Gemini (Free plan):
```
Write a 4-sentence profile of Infosys, including when it was founded, by whom, where it is headquartered, and one quote from its founder with the source.
```

Expected:
```
A fluent 4-sentence profile. Most well-known facts will be correct (founded 1981, founders including N. R. Narayana Murthy, headquartered in Bengaluru). The quote and its "source" are the high-risk items — they may be paraphrased, misattributed or invented.
```

Run the checklist on screen:

| Item underlined | Trusted source to check | Result |
|---|---|---|
| Founded 1981 | Infosys official website — "About us" | Confirmed |
| Founders named | Infosys website / annual report | Confirm each name; remove any not listed |
| HQ Bengaluru | Infosys website | Confirmed |
| Founder quote + source | Search the exact quote in quotes and the named source | Often not found verbatim → remove or replace with a verified quote |

Then cross-check one item in Perplexity (Free plan) and open the linked source — show that a citation is only useful once you've opened it and confirmed it says what was claimed.

Part B — "Would you paste it?" — poll each line (Yes / No):

| Item | Safe to paste into a public chatbot? | Why |
|---|---|---|
| Your own draft LinkedIn post | Yes | Public anyway, no sensitive data |
| A customer's name, phone number and complaint | No | Other people's personal data |
| Your net-banking password to "check it's strong" | No | Credentials are never shared with any tool |
| Your company's unreleased quarterly results | No | Confidential company information |
| A public RBI circular you want summarised | Yes | Already public |
| Your Aadhaar or PAN number | No | Government ID — identity theft risk |

Show the safer pattern — anonymise before pasting:
```
Rewrite this complaint reply more politely. Customer: [CUSTOMER], Order: [ORDER-ID]. "Your refund is delayed because of a system issue on our side."
```

Expected:
```
A polite rewritten reply that keeps the [CUSTOMER] and [ORDER-ID] placeholders, which you fill in yourself after copying it out.
```

Also worth knowing: free chat tools may use your conversations to improve their models depending on your settings — e.g. ChatGPT has a data-controls option to turn this off. Your employer's AI policy always overrides personal preference.

**Key point**
**Check every name, number, quote and citation before you use an AI answer — and never paste what you wouldn't post publicly.**

**Room check** `(30 sec)`
> **Ask:** "An AI answer cites 'a 2024 McKinsey report' with a link. What's the minimum you must do before quoting it?"
> **Answer:** Open the link and confirm the report exists and actually says what the AI claimed — a link alone is not proof.

**Student try** `(3 min)`
Ask any tool: "Give me 2 statistics about UPI usage in India with sources." Check one statistic against its source and post: the statistic, CONFIRMED / NOT FOUND / MISMATCH, and the source you opened.
Success: You post one statistic with a verdict and the URL of the page you actually opened.

---

## SEGMENT 6 — Common Mistakes `(10 min)`

### Mistake 1: Using one chatbot for everything

**Wrong:** Asking a general chatbot for "today's petrol price in Delhi" and trusting the answer.
**Right:** Use a research tool with live sources (e.g. Perplexity) and open the cited page.
**Why it matters:** General chatbots may answer from out-of-date training data for live facts.

### Mistake 2: Comparing tools on different prompts

**Wrong:** "Gemini is worse — its summary was longer," after giving Gemini a different instruction.
**Right:** Send the identical prompt to every tool and score on the same criteria.
**Why it matters:** Different prompts make the comparison meaningless.

### Mistake 3: Believing homepage superlatives (live room check)

> **Ask:** "A tool's homepage says 'Most accurate AI for finance, trusted worldwide.' A colleague wants to buy it today. What two things do you check first?"
> **Answer:** Look for verifiable evidence (named benchmarks, case studies, certifications, reviews) and run your own side-by-side test on a real task — plus read the privacy policy before uploading any finance data.

### Mistake 4: Few-shot examples that contradict each other

**Wrong:** Two examples in "YYYY-MM-DD" format and one in "DD/MM/YYYY".
**Right:** Keep every example in exactly the format you want back.
**Why it matters:** The model copies the pattern — inconsistent examples produce inconsistent output.

### Mistake 5: Treating a citation link as proof

**Wrong:** "It had a link, so it's sourced."
**Right:** Open the link and confirm the page exists and says what was claimed.
**Why it matters:** Links can be broken, irrelevant or invented.

### Mistake 6: Pasting real customer or company data

**Wrong:** Pasting a spreadsheet of customer names, phones and complaints into a free chatbot.
**Right:** Replace personal fields with placeholders, or use your company's approved AI tool.
**Why it matters:** Once pasted, you can't control where that data goes — it's a privacy and policy breach.

---

## SEGMENT 7 — Session Recap `(14 min)`

| Learning Outcome | What to Remember |
|---|---|
| Classify a work task into the AI tool category that suits it | Pick writing, research, images, presentations or productivity from the output you need. |
| Compare the output of one task run through three AI tools and name the trade-off of each | Same prompt, same criteria, then name each tool's trade-off. |
| Classify an AI vendor's claim as verifiable or an unverifiable superlative | If you can't name what you'd check, it's a superlative. |
| Compare zero-shot and few-shot prompting by the task types each suits | Zero-shot for common tasks; few-shot for custom labels, formats and house style. |
| Analyze a generated answer to identify hallucinated entities and citations | Underline names, numbers, dates, quotes and citations; check each against a trusted source. |
| Identify information unsafe to paste into a public AI chatbot | Never paste credentials, IDs, financial details, others' personal data, health data or confidential company info. |

**10-Question Recap Quiz** (Zoom poll or cold-call; answers in Appendix)

1. Which category fits "find this week's GST rule changes with sources"?
2. Which category fits "draft a farewell message for a colleague"?
3. What two things must stay the same when comparing three AI tools?
4. "The world's #1 AI for HR." Verifiable or superlative?
5. Give one example of evidence that makes a vendor claim verifiable.
6. Define few-shot prompting in one sentence.
7. Which suits "translate this paragraph into Hindi" better — zero-shot or few-shot?
8. Name three types of item to underline when checking an AI answer.
9. Is a citation link proof that a fact is correct? Why or why not?
10. Name three things you should never paste into a public chatbot.

**Path forward:**
**Prompting Patterns: Chaining Critique and Personas** — You can now choose the right tool and keep its answers honest. Next session we level up the prompts themselves: giving the AI a persona, making it critique and fix its own work, chaining one prompt's output into the next, and building reusable templates for tasks you repeat every week.

---

## SECTION 11: Instructor Companion Appendix

### Instructor Notes
- Free-plan features and limits change frequently. Before class, open each tool and confirm what's available (image generation, file upload, web search) so demos don't stall.
- The scoring table in Segment 2 is illustrative — always score the outputs your live run actually produced; disagreements between learners about scores are a good discussion.
- In Segment 5, if Gemini's Infosys quote turns out to be accurate and correctly sourced, use that: "This one passed the check — that's the point of checking, not assuming it's wrong."
- Common Q: "Is Perplexity always correct because it shows sources?" No — sources reduce risk but the summary can still misread a source; open the link.
- Common Q: "Can I use ChatGPT at work?" Defer to their employer's AI policy; many companies provide an approved enterprise tool.

### Materials Checklist
- [ ] ChatGPT, Claude, Gemini and Perplexity free accounts open in four tabs
- [ ] Segment 1 task-classification table with answers hidden
- [ ] Segment 2 delay-email prompt ready to paste and a blank scoring table
- [ ] WriteWizard AI claims table on a slide
- [ ] "Would you paste it?" poll set up in Zoom
- [ ] Zoom polls for the 10-question quiz

### Timing Contingencies
- If running short: drop the Claude claim-classification demo in Segment 3 (keep the manual table) and use only two tools in the Segment 2 demo.
- If ahead: in Segment 4, ask learners to break the few-shot classifier with an ambiguous feedback line and then fix it with a better example.

### Answer Key
- Segment 1 student try: (a) Images, (b) Productivity, (c) Writing.
- Segment 4 student try: `2027-01-09`.
- Quiz: 1. Research. 2. Writing. 3. The identical prompt and the same scoring criteria. 4. Unverifiable superlative. 5. Any of: named benchmark score with report, number with methodology, review-site rating, certification, named customer case study. 6. Few-shot prompting includes a few worked input → output examples in the prompt so the model copies the pattern. 7. Zero-shot. 8. Any three of: names, organisations, numbers, dates, quotes, citations, links. 9. No — the link must be opened and the page must actually say what was claimed. 10. Any three of: passwords/OTPs, government IDs (Aadhaar, PAN), bank/card details, other people's personal data, health records, confidential company information.

### Glossary
| Term | Meaning |
|---|---|
| Tool category | A group of AI tools defined by the output they are built for |
| Side-by-side comparison | Running one identical prompt through several tools and scoring on the same criteria |
| Trade-off | What a tool gives up to be good at something else |
| Verifiable claim | A claim backed by evidence you can check |
| Unverifiable superlative | Praise ("best", "most accurate") with nothing checkable behind it |
| Zero-shot prompting | Prompting with an instruction only, no examples |
| Few-shot prompting | Prompting with a few worked examples of the desired output |
| Hallucinated entity | A name, organisation, number or citation the model made up |
| Anonymise | Replace personal or confidential details with placeholders before sharing |
