# Instructor Reference: Session 2.1 — Prompting Patterns: Chaining Critique and Personas

Duration: 85 min teaching + 2 × 5-min breaks + 25 min final block (Common Mistakes 10 + Recap 15) = 120 min
Domain: Conceptual | Tools: ChatGPT (Free plan), Claude (Free plan), Gemini (Free plan) | Prior: Your AI Toolkit: What to Use When | Next: AI for Documents and Research | Visual load: Medium

**Goal:** Move learners from one-off prompts to repeatable prompting patterns — personas, self-critique, chaining and templates — that produce better first drafts for everyday work.

**Student profile:** A beginner who can write a four-element prompt and pick the right tool, but still accepts the first answer and retypes similar prompts from scratch every week.

**Key outcome:** Each learner leaves with one working reusable prompt template for a task they repeat at work, built using at least one persona, one self-critique step or one chain.

| LO_ID | Learning Outcome | Segment |
|---|---|---|
| PROMPT-008 | Apply role prompting to set the vocabulary and depth of an answer | 1 |
| PROMPT-013 | Apply self-correction by asking the model to critique and revise its own output | 2 |
| PROMPT-023 | Apply prompt chaining so one prompt's output becomes the next prompt's input | 3 |
| PROMPT-017 | Build a reusable prompt template with named placeholders for the variable inputs | 4 |
| (Topic) | Worked examples across everyday work scenarios: email, research and planning | 5 |

| Block | Minutes | Running total |
|---|---|---|
| Segment 1 — Role-based prompting (personas) | 17 | 17 |
| Segment 2 — Self-critique: check and revise | 17 | 34 |
| Break 1 | 5 | 39 |
| Segment 3 — Prompt chaining | 17 | 56 |
| Segment 4 — Reusable prompt templates | 17 | 73 |
| Break 2 | 5 | 78 |
| Segment 5 — Worked examples: email, research, planning | 17 | 95 |
| Segment 6 — Common Mistakes | 10 | 105 |
| Segment 7 — Session Recap and Quiz | 15 | 120 |

---

## SEGMENT 1 — Role-Based Prompting: Giving the AI a Persona `(17 min)`

> Instructor note: Learners know the four prompt elements (Session 1.1) and zero-/few-shot prompting (Session 1.2). Reference by name; don't reteach.

**Hook-in** `(30 sec)`
"Last session, few-shot examples showed the model *what* format to copy. Today's first pattern shows it *who* to be — and that one line changes vocabulary, depth and tone more than you'd expect."

**Concept** `(4 min)`
Ask "What is inflation?" to a school teacher, a bank economist and a stand-up comedian. Same question, three very different answers — different words, different depth, different examples. You get the answer that fits the role of the person you asked.

**Role-based prompting (a persona) tells the model which expert or character to act as — and, ideally, who the audience is — so it adjusts its vocabulary, depth and tone to match that role.**

Why it matters: a persona is the fastest way to move an answer from generic to fit-for-audience, without listing every style rule yourself.

A strong persona line has two parts: **who the AI is** + **who it is talking to**.
> "You are a senior chartered accountant explaining to a first-time small-business owner…"

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  Q["Same question:<br/>'What is GST input tax credit?'"] --> A["Persona: tax lawyer → legal terms, sections, precise"]
  Q --> B["Persona: CA talking to a shop owner → plain words, an example"]
  Q --> C["Persona: teacher for Class 8 → analogy, very simple"]
```

> **Say while pointing:** "The question on the left never changes — only the persona on each arrow does, and look how far apart the three answers land."

**Implementation / Demonstration** `(7 min)`
Live in ChatGPT (Free plan). Run the same question with two personas.

Prompt A:
```
You are a senior tax lawyer writing for other tax professionals. Explain GST input tax credit in 4 sentences.
```

Expected:
```
A dense, technical 4-sentence answer using terms such as "inward supplies", "eligible ITC", "Section 16 of the CGST Act" and conditions for claiming credit.
```

Prompt B:
```
You are a friendly chartered accountant talking to a first-time owner of a small kirana shop. Explain GST input tax credit in 4 sentences with one rupee example.
```

Expected:
```
A plain-language answer, e.g. "If you paid ₹180 GST when buying stock and collected ₹300 GST when selling, you only pay the difference of ₹120 to the government." Few or no legal section numbers.
```

Ask learners in chat: "Which words appeared in A but not in B?" Collect 3–4 examples (e.g. "inward supply", "Section 16", "eligible").

**Key point**
**Name who the AI is and who it's talking to — that one line sets the vocabulary and depth of everything that follows.**

**Room check** `(30 sec)`
> **Ask:** "You want a product-return policy explained to elderly customers who are new to online shopping. Write just the persona line."
> **Answer:** Something like: "You are a patient customer-support executive explaining to an elderly customer who has never shopped online." It must include both the role and the audience.

**Student try** `(3 min)`
Pick any concept from your job (e.g. "KPI", "SLA", "EMI"). Ask any tool to explain it twice — once as an expert to experts, once as a mentor to a fresher. Post the two persona lines and one difference you noticed.
Success: You post two persona lines (each with role + audience) and name one concrete vocabulary or depth difference.

---

## SEGMENT 2 — Self-Critique: Asking the AI to Check and Revise Its Own Answer `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 1 we took the first answer and moved on. But in Session 1.2 we saw first answers can miss the format or overrun the word limit. What if the model checked its own work before you did?"

**Concept** `(4 min)`
A good writer doesn't hand in a first draft. They reread it against the brief — "Is it under 200 words? Did I answer the question? Is the tone right?" — and fix what fails. You can ask an AI to do the same pass.

**The self-critique pattern asks the model to review its own output against an explicit standard (a checklist or rubric), list where it falls short, and then produce a revised version that fixes those issues.**

Why it matters: an explicit standard turns vague "make it better" into specific, checkable fixes — and catches format slips and some errors before you ever read the draft. It does not replace your own fact-check from Session 1.2.

The pattern in three moves: **Draft → Critique against a standard → Revise.**

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  D["1. Draft"] --> C["2. Critique against<br/>a named standard"]
  C --> R["3. Revised version"]
  R -. "optional second pass" .-> C
```

> **Say while pointing:** "The middle box only works if you name the standard — 'critique it' with no checklist gives you vague praise."

**Implementation / Demonstration** `(7 min)`
Live in Claude (Free plan). Step 1 — draft:
```
Write a LinkedIn post announcing that our team completed a 6-month data-cleanup project for our hospital's patient-records system.
```

Expected:
```
A post of roughly 150–250 words, often with several hashtags, broad phrases such as "thrilled to announce", and possibly no specific numbers.
```

Step 2 — critique and revise (same chat):
```
Critique your post against this standard:
1. Under 120 words.
2. Includes one specific measurable result (use a placeholder like [X%] if you don't know it).
3. Thanks the team without naming individuals.
4. No more than 3 hashtags.
5. No phrases like "thrilled to announce" or "game-changer".
List each point as PASS or FAIL with a reason. Then write a revised post that passes all five.
```

Expected:
```
A 5-line PASS/FAIL list (typically FAIL on length, measurable result, hashtags and cliché phrases), followed by a shorter revised post under 120 words with a placeholder such as "[X%] fewer duplicate records", a team thank-you, and at most 3 hashtags.
```

Point out: the model flagged its own clichés only because the standard named them.

**Key point**
**"Critique it" alone gets you praise; "critique it against these 5 points, then revise" gets you a better draft.**

**Room check** `(30 sec)`
> **Ask:** "Why does the self-critique prompt list specific numbered standards instead of saying 'improve this'?"
> **Answer:** Because the model can only check against what it's told — named standards turn a vague request into specific PASS/FAIL checks it can fix.

**Student try** `(3 min)`
Ask any tool to write a 3-line out-of-office message. Then ask it to critique the message against 3 standards of your choice (e.g. includes return date, includes backup contact, under 40 words) and revise.
Success: You get a PASS/FAIL list for your 3 standards and a revised message that passes all three.

---

## Break 1 `(5 min)`

Re-entry hook: "Self-critique used two steps in *one* chat. After the break, we'll split a big job into a chain of steps — where each step's output becomes the next step's input, even across different tools."

---

## SEGMENT 3 — Prompt Chaining: Carrying One Output into the Next Prompt `(17 min)`

**Hook-in** `(30 sec)`
"Self-critique was a mini-chain: draft, then fix. Real work is bigger — research, then outline, then write, then polish. Asking for all of that in one giant prompt is where quality drops."

**Concept** `(4 min)`
Think of an assembly line in a car factory. One station fits the frame, the next fits the engine, the next paints. Each station does one job well and passes its work forward. Asking one worker to build the whole car at once is slower and more error-prone.

**Prompt chaining splits a complex task into a sequence of smaller prompts, where the output of one prompt is pasted in as the input to the next, differently-scoped prompt.**

Why it matters: each step stays small and checkable, you can review or fix the output between steps, and you can use a different tool for each step — for example research in one tool, writing in another.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  P1["Prompt 1: Extract<br/>key points"] --> O1["Output 1:<br/>bullet list"]
  O1 --> P2["Prompt 2: Turn bullets<br/>into an email"]
  P2 --> O2["Output 2:<br/>draft email"]
  O2 --> P3["Prompt 3: Shorten +<br/>adjust tone"]
  P3 --> O3["Final email"]
```

> **Say while pointing:** "Each output box becomes the input of the next prompt box — and every output box is a checkpoint where *you* can fix things before passing them on."

**Implementation / Demonstration** `(7 min)`
Live chain across two tools. Scenario: turn rough meeting notes into a client email.

Step 1 — in Gemini (Free plan):
```
From these meeting notes, list the decisions made and the action items with owners and dates as two bullet lists. Do not add anything not in the notes.

Notes: met client Sharma Textiles 12 Dec. agreed new dashboard go-live 15 Jan. Priya to share data dictionary by 20 Dec. client to give DB access by 18 Dec. weekly sync Thursdays 4pm. budget unchanged.
```

Expected:
```
Decisions: go-live 15 Jan; weekly sync Thursdays 4 pm; budget unchanged.
Action items: Priya — share data dictionary by 20 Dec; Client — provide database access by 18 Dec.
```

Check the output against the notes on screen (checkpoint).

Step 2 — copy that output into Claude (Free plan):
```
You are a project manager writing to a client. Using only the decisions and action items below, write a follow-up email to Sharma Textiles. Subject line + under 150 words + action items as a short list.

[paste Output 1 here]
```

Expected:
```
A professional follow-up email with a subject line such as "Summary and next steps — 12 Dec meeting", restating the 15 Jan go-live, the Thursday 4 pm sync, unchanged budget, and a 2-item action list with owners and dates, under 150 words.
```

Contrast (mention, don't run): one giant prompt "read my notes and write the client email" often mixes decisions with discussion, drops a date or invents an owner — and gives you no checkpoint to catch it.

**Key point**
**Chain small, checkable prompts — and check each output before it becomes the next input.**

**Room check** `(30 sec)`
> **Ask:** "In a chain, step 1 lists the wrong deadline and you don't notice. What happens at step 2?"
> **Answer:** Step 2 uses the wrong deadline as input, so the error carries into the final email — that's why you check each output before passing it on.

**Student try** `(3 min)`
Build a 2-step chain: Step 1 — ask a tool for "5 key points about [a topic you know] for beginners". Step 2 — paste those points into a new prompt: "Turn these 5 points into a 3-question quiz with answers."
Success: Your quiz's 3 questions are clearly based on the 5 points from step 1 (not new topics).

---

## SEGMENT 4 — Building a Reusable Prompt Template with Placeholders `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 3 you wrote a careful client-email prompt. Next week you'll need the same email for a different client and different notes. Retyping it from memory means the quality drifts. Let's freeze the good version."

**Concept** `(4 min)`
A wedding-invitation printer keeps one master design and only changes the names, date and venue for each couple. The layout, font and wording are fixed — that's why every card looks professional.

**A reusable prompt template is a tested prompt with fixed instructions and named placeholders in brackets — such as [CLIENT_NAME] or [MEETING_NOTES] — that you replace with new values each time you repeat the task.**

Why it matters: templates give consistent quality, save time on repeated work, and can be shared with your team so everyone gets the same standard of output.

Good templates combine what we've learned:

| Template part | Comes from |
|---|---|
| Persona line | Segment 1 — role-based prompting |
| Task, Context, Format, Constraints | Session 1.1 — four elements of a prompt |
| Named placeholders like [CLIENT_NAME] | This segment |
| Optional self-check line | Segment 2 — self-critique |

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  T["Template<br/>(fixed instructions +<br/>[PLACEHOLDERS])"] --> F["Fill placeholders<br/>with this week's values"]
  F --> R["Run in any AI tool"]
  R --> O["Consistent output"]
  O -. "improve template if a rule was missing" .-> T
```

> **Say while pointing:** "Only the middle box changes week to week — the template on the left stays fixed, and you improve it only when an output shows a missing rule."

**Implementation / Demonstration** `(7 min)`
Turn Segment 3's email prompt into a template. Show on screen:

```
You are a project manager writing to a client.

Task: Write a meeting follow-up email to [CLIENT_NAME].
Context: The meeting was on [MEETING_DATE]. Use only the decisions and action items below — do not add anything else.
[DECISIONS_AND_ACTIONS]
Format: Subject line, a 2-sentence summary, then action items as a list with owner and due date.
Constraints: Under [WORD_LIMIT] words. Tone: [TONE].
Before answering, check that every date and owner matches the input exactly.
```

Fill it live in ChatGPT (Free plan):
- [CLIENT_NAME] = Mehta Logistics
- [MEETING_DATE] = 16 Dec
- [DECISIONS_AND_ACTIONS] = "Decision: pilot route-optimisation in Pune first. Action: Ravi to send pilot plan by 22 Dec; client to share route data by 19 Dec."
- [WORD_LIMIT] = 120
- [TONE] = warm and professional

Expected:
```
A follow-up email to Mehta Logistics with a subject line, a 2-sentence summary mentioning the Pune pilot, and two action items (Ravi — pilot plan by 22 Dec; Client — route data by 19 Dec), under 120 words in a warm professional tone.
```

Naming tip: use UPPERCASE_WITH_UNDERSCORES in square brackets so placeholders stand out and nobody forgets to fill one.

**Key point**
**A template freezes your best prompt — fixed instructions stay, only the [PLACEHOLDERS] change.**

**Room check** `(30 sec)`
> **Ask:** "In the template, why is TONE a placeholder but 'use only the decisions below' is fixed text?"
> **Answer:** Tone changes from client to client, so it's a variable; "use only the input" is a rule that should apply every single time, so it's fixed.

**Student try** `(3 min)`
Write a template for a task you repeat (e.g. weekly status update, leave request, customer reply) with at least 3 named placeholders. Fill it once and run it.
Success: Your template has ≥3 placeholders in [UPPER_CASE] and the filled version produces usable output with no leftover brackets.

---

## Break 2 `(5 min)`

Re-entry hook: "You now have four patterns: persona, self-critique, chaining and templates. After the break, we stop learning patterns and start *combining* them on three jobs you'll do this week: an email, a piece of research, and a plan."

---

## SEGMENT 5 — Worked Examples Across Everyday Work: Email, Research and Planning `(17 min)`

**Hook-in** `(30 sec)`
"Every pattern today was shown on its own. Real tasks need two or three at once. Let's see which pattern combination suits which kind of work."

**Concept** `(4 min)`
A good cook doesn't use one technique per dish — they marinate, then roast, then garnish. Prompting patterns combine the same way: a persona sets the voice, a chain breaks up the work, self-critique polishes the result, and a template makes it repeatable.

**Combining prompting patterns means choosing the right mix of persona, chaining, self-critique and templates for a given task, based on what the task needs most: the right voice, multiple steps, a quality bar, or repetition.**

Why it matters: knowing which pattern solves which problem lets you design a prompt in under a minute instead of trial-and-error.

| Task | Main need | Pattern mix |
|---|---|---|
| Email | Right voice for the reader | Persona + self-critique |
| Research | Multiple steps, accuracy | Chaining + fact-check (Session 1.2) |
| Planning | Repeated every week/month | Template + persona |

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  E["Email"] --> E1["Persona"] --> E2["Self-critique"]
  R["Research"] --> R1["Chain: gather → summarise"] --> R2["Fact-check sources"]
  P["Planning"] --> P1["Template + persona"] --> P2["Fill & run each week"]
```

> **Say while pointing:** "Read each row left to right — the task on the left picks which patterns come next."

**Implementation / Demonstration** `(7 min)`
Run one compact example per scenario (rotate tools).

Example 1 — Email (Claude, Free plan), persona + self-critique in one prompt:
```
You are an HR manager writing to a new employee joining on Monday. Write a welcome email covering first-day timing (9:30 am), what to bring (ID proof, laptop charger) and who to meet (buddy: Anjali). Then check it against: under 100 words, friendly tone, all 3 details included. If any check fails, revise and show only the final version.
```

Expected:
```
One friendly welcome email under 100 words mentioning 9:30 am, ID proof and laptop charger, and buddy Anjali — shown once, already revised.
```

Example 2 — Research (Gemini, Free plan), 2-step chain:
Step 1:
```
List 4 factors small Indian restaurants consider when choosing a food-delivery platform. Bullets only.
```
Step 2 (new prompt, paste Step 1 output):
```
You are a business consultant. Turn these 4 factors into a comparison table with columns Factor | Why it matters | Question to ask the platform.
[paste Step 1 bullets]
```

Expected:
```
Step 1: 4 bullets such as commission rate, customer reach, payout cycle, and delivery reliability. Step 2: a 4-row, 3-column table built from exactly those 4 factors.
```
Remind: any numbers (e.g. commission percentages) would still need checking against a trusted source.

Example 3 — Planning (ChatGPT, Free plan), template + persona:
```
You are an experienced team lead. Create a weekly plan for [TEAM_SIZE] people working on [PROJECT]. Format: a table with Day | Focus | Owner. Constraints: Friday afternoon kept free for review; no more than 2 focus items per day.
```
Fill: [TEAM_SIZE] = 3, [PROJECT] = "monthly sales dashboard refresh".

Expected:
```
A Monday–Friday table for a 3-person team with at most 2 focus items per day and Friday afternoon marked for review.
```

**Key point**
**Pick patterns by need: persona for voice, chaining for multi-step work, self-critique for a quality bar, templates for repetition.**

**Room check** `(30 sec)`
> **Ask:** "You prepare the same monthly vendor-performance summary for your manager. Which pattern matters most?"
> **Answer:** A reusable template — the task repeats every month, so fixed instructions with placeholders (vendor name, month, metrics) give consistent results.

**Student try** `(3 min)`
Choose email, research or planning from your own work. Write one prompt that uses at least two patterns from today, run it, and post the prompt in chat with the patterns labelled.
Success: Your posted prompt clearly contains two labelled patterns (e.g. [PERSONA] + [SELF-CRITIQUE]) and the output follows them.

---

## SEGMENT 6 — Common Mistakes `(10 min)`

### Mistake 1: Persona without an audience

**Wrong:** `You are an expert. Explain cloud computing.`
**Right:** `You are a cloud architect explaining to a non-technical finance team. Explain cloud computing.`
**Why it matters:** "Expert" alone doesn't set depth — the audience is what controls vocabulary.

### Mistake 2: "Critique your answer" with no standard

**Wrong:** `Now critique and improve it.`
**Right:** `Critique it against: under 100 words, includes a deadline, no jargon. Mark PASS/FAIL, then revise.`
**Why it matters:** Without a standard the model gives vague praise and cosmetic edits.

### Mistake 3: Not checking between chain steps (live room check)

> **Ask:** "A learner chains: notes → action items → client email. The client email lists a deadline of 25 Dec, but the notes said 20 Dec. Where should they have caught it?"
> **Answer:** At the checkpoint after step 1 — compare the action-item list with the original notes before pasting it into step 2.

### Mistake 4: Cramming a whole chain into one prompt

**Wrong:** `Research the market, write the report, make slides and an email about it.`
**Right:** Four separate prompts, each using the checked output of the previous one.
**Why it matters:** Big all-in-one prompts produce shallow output and hide errors.

### Mistake 5: Leaving placeholders unfilled

**Wrong:** Sending `Write a follow-up email to [CLIENT_NAME]…` without replacing the placeholder.
**Right:** Fill every placeholder; scan for leftover `[` brackets before running.
**Why it matters:** The model may invent a name or leave "[CLIENT_NAME]" in a client-facing email.

### Mistake 6: Treating self-critique as a fact-check

**Wrong:** "It critiqued itself and said the figures were correct, so they're verified."
**Right:** Self-critique checks the answer against your standard; facts still get checked against trusted sources.
**Why it matters:** A model can confidently "confirm" its own hallucination.

---

## SEGMENT 7 — Session Recap `(15 min)`

| Learning Outcome | What to Remember |
|---|---|
| Apply role prompting to set the vocabulary and depth of an answer | Name who the AI is *and* who it's talking to. |
| Apply self-correction by asking the model to critique and revise its own output | Draft → critique against a named standard → revise. |
| Apply prompt chaining so one prompt's output becomes the next prompt's input | Split big jobs into small prompts and check each output before passing it on. |
| Build a reusable prompt template with named placeholders | Fixed instructions + [UPPER_CASE] placeholders that change each time. |
| Worked examples: email, research, planning | Persona + critique for email, chaining + fact-check for research, template + persona for planning. |

**10-Question Recap Quiz** (Zoom poll or cold-call; answers in Appendix)

1. What two things should a strong persona line include?
2. What changes most when you switch personas: the facts, or the vocabulary and depth?
3. Name the three moves of the self-critique pattern.
4. Why must the critique step include a named standard?
5. Define prompt chaining in one sentence.
6. What should you do between two steps of a chain?
7. Give one benefit of using a different tool for each chain step.
8. Write one example of a named placeholder.
9. In a template, should "use only the input provided" be a placeholder or fixed text?
10. Which pattern best suits a task you repeat every week?

**Path forward:**
**AI for Documents and Research** — Your prompts are now structured, self-checking and reusable. Next session we point them at real documents: uploading and summarising files, grounding the AI so it answers only from your document, understanding knowledge cutoffs, and fact-checking every claim against the source before you use it.

---

## SECTION 11: Instructor Companion Appendix

### Instructor Notes
- Keep each demo prompt pre-typed in a notes file so you can paste quickly; typing long prompts live eats time.
- In Segment 2, if the first draft already passes several standards, that's fine — show that the PASS/FAIL list still documents quality.
- In Segment 3, deliberately make one checkpoint visible: point to a specific date in Output 1 and compare it to the notes aloud.
- Common Q: "Does the persona make the AI an actual expert?" No — it changes style and framing, not the model's knowledge; facts still need checking.
- Common Q: "Where do I store templates?" A shared doc or notes app works; some tools offer saved instructions or custom assistants, but availability varies by plan.

### Materials Checklist
- [ ] ChatGPT, Claude and Gemini free accounts open in three tabs
- [ ] Notes file with all demo prompts ready to paste
- [ ] Sharma Textiles meeting notes for the chaining demo
- [ ] Email template on a slide with placeholders highlighted
- [ ] Zoom polls set up for the 10-question quiz

### Timing Contingencies
- If running short: in Segment 5 run only the email and planning examples; describe the research chain verbally.
- If ahead: in Segment 4, have a volunteer share their template and let the class suggest one improvement to it.

### Answer Key
- Segment 4 room check: tone varies per client; the "use only the input" rule applies every time.
- Quiz: 1. The AI's role and the audience. 2. Vocabulary and depth (and tone). 3. Draft, critique against a standard, revise. 4. So the model has specific criteria to check and fix instead of giving vague praise. 5. Splitting a complex task into a sequence of prompts where each output becomes the next prompt's input. 6. Check the output for errors before passing it on. 7. Any of: use each tool's strength (e.g. research in one, writing in another), smaller focused steps, easier to fix. 8. e.g. [CLIENT_NAME], [MEETING_DATE], [WORD_LIMIT]. 9. Fixed text. 10. A reusable template.

### Glossary
| Term | Meaning |
|---|---|
| Persona / role prompting | Telling the AI which role to act as and who the audience is |
| Self-critique | Asking the AI to review its output against a standard and revise it |
| Standard / rubric | A named list of criteria an output must meet |
| Prompt chaining | Feeding one prompt's output into the next prompt |
| Checkpoint | The moment between chain steps where you verify the output |
| Prompt template | A reusable prompt with fixed instructions and placeholders |
| Placeholder | A named slot in brackets, e.g. [CLIENT_NAME], replaced each time |
