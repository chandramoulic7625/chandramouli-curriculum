# Instructor Reference: Session 1.2 — Your AI Toolkit: What to Use When

[Duration: 100 min teaching + 2×5-min breaks + 10 min final block | Domain: Mixed (conceptual tool comparison + hands-on with live AI chat tools) | Tools: ChatGPT (Free), Claude (Free), Gemini (Free), Perplexity (Free) | Prior: How AI, LLMs and Prompts Work (1.1) | Next: Prompting Patterns: Chaining, Critique and Personas (2.1) | Visual load: Medium]

> **Note for the Industry Mentor — Tracked Learning Objectives for This Session:**
> This session is formally tracked against the following LO Statements from the curriculum LO bank. Please ensure each one gets substantive, identifiable coverage during delivery — a student should be able to point to the specific moment each was taught:
> - **PROMPT-040:** Classify a work task into the AI tool category that suits it: writing, research, images, presentations or productivity
> - **PROMPT-041:** Compare the output of one task run through three AI tools and name the trade-off of each
> - **AIBIZ-018:** Classify an AI vendor's claim as backed by verifiable evidence or as an unverifiable superlative
> - **PROMPT-003:** Compare zero-shot and few-shot prompting by the task types each suits
> - **LLMEVAL-015:** Analyze a generated answer to identify hallucinated entities and citations
> - **ETHICS-040:** Identify information unsafe to paste into a public AI chatbot

**Goal:** Turn yesterday's understanding of how LLMs work into a practical daily habit — matching a real task to the right tool and verifying what comes back.

**Student profile:** A learner who now understands tokens, hallucination, and prompt structure conceptually, but hasn't yet practiced choosing between tools or catching a fabricated answer in the wild.

**Key outcome:** By the end, a student can sort any task into its AI category, justify a tool choice by trade-off, spot a likely-fabricated citation, and name what never belongs in a free chatbot.

---

## SEGMENT 1 — Five Task Categories and Matching Tools `(18 min)`

**Hook-in** `(30 sec)`
> Instructor note: Yesterday's session (1.1) covered tokens, context, and why answers vary. Today we turn that mechanical understanding into a daily decision — which tool do I even open?

Before opening any AI tool, you make a decision you might not even notice you're making. What is it?

**Concept** `(3–5 min)`
A kitchen with a sil-batta for grinding masala, a tawa for rotis, and a pressure cooker for dal — each one "cooks," but picking the wrong one makes every job slower and messier. **Work tasks for AI assistance generally fall into five categories — writing, research, images, presentations, and productivity — and the first useful question is "which category is this task in?", not "which tool is best?"** This matters because jumping straight to a favorite tool, skipping the category question, is exactly how people end up using the wrong tool out of habit.

**Visual** `(visual only, no extra time)`
```
TASK                                       CATEGORY
"Draft a follow-up WhatsApp message
 to a client"                          ->  Writing
"Find pricing for 5 competing
 edtech apps in India"                 ->  Research
"Generate a logo concept for a
 college fest's Instagram page"        ->  Images
"Turn these notes into a 6-slide
 placement-prep pitch deck"            ->  Presentations
"Summarize my timetable for the week"  ->  Productivity
```
> **Say while pointing:** "Notice none of these five rows mention a specific tool yet — category comes first, tool comes second."

**Implementation / Demonstration** `(5–10 min)`
Live classification exercise: the instructor reads out 5 real work requests one at a time (e.g., "write a follow-up message to a recruiter after a campus interview," "find this quarter's industry benchmark report for Indian edtech startups," "mock up a product icon for a hostel mess app," "condense this group-project WhatsApp thread into action items," "build a 6-slide pitch outline for a fest sponsorship"), and the room calls out the category for each before the instructor confirms.

Expected:
```
Request 1 (recruiter follow-up)       -> Writing
Request 2 (benchmark report)          -> Research
Request 3 (product icon)              -> Images
Request 4 (WhatsApp thread)           -> Productivity
Request 5 (pitch outline)             -> Presentations
```

**Key point**
**Category comes before tool choice, every time — skipping straight to "which AI should I open" is how people end up fighting the wrong tool.**

**Room check** `(30 sec)`
> **Ask:** "A classmate wants an AI tool to 'organize my inbox into priority levels.' Which category is that?"
> **Answer:** Productivity — it's organizing existing information, not generating new writing, images, or a presentation.

**Student try** `(2–3 min)`
Write down one real task from your own week so far (school, work, or personal) and classify it into one of the five categories.

Success: A specific task is written down and correctly matched to exactly one of the five categories, with a one-sentence reason why.

---

## SEGMENT 2 — One Task, Three Tools: Comparing Trade-offs `(18 min)`

**Hook-in** `(30 sec)`
Segment 1 sorted tasks into categories. But even within one category, does it matter which specific tool you open?

**Concept** `(3–5 min)`
Different AI tools are built with different priorities, and that shows up directly in their answers. **Running the same task through multiple AI tools (ChatGPT, Claude, Gemini, Perplexity) and comparing their outputs reveals each tool's specific trade-off — one might be faster but shallower, another more thorough but slower, another better at citing live sources.** This matters because "the best AI tool" isn't a fixed, universal answer independent of the task.

**Visual** `(visual only, no extra time)`
```
Task: "Summarize this IRCTC ticket-refund policy page into 5 bullet points"

ChatGPT    -> fast, conversational, sometimes over-compresses
Claude     -> careful, preserves nuance, occasionally runs long
Gemini     -> strong if the doc already lives in Google Workspace
Perplexity -> adds live citations alongside the summary
```
> **Say while pointing:** "None of these four rows says one tool is simply 'better' — each row names a specific trade-off."

**Implementation / Demonstration** `(5–10 min)`
Live demo: the instructor pastes the identical short prompt ("Summarize the key risks of working night shifts for a BPO employee, in 3 bullet points") into two different free AI chat tools on screen and reads both outputs aloud side by side.

Expected:
```
Tool A's output: 3 bullets, terse, delivered in seconds
Tool B's output: 3 bullets, slightly longer phrasing, includes one
                 nuance Tool A's version compressed away entirely
-> Same task, same prompt, genuinely different results -- neither
   output is "wrong," but they trade off brevity against nuance.
```

**Key point**
**The same prompt, run through different tools, can produce genuinely different — not just differently worded — results, because each tool makes different trade-offs.**

**Room check** `(30 sec)`
> **Ask:** "If speed matters more than nuance for a quick internal WhatsApp group summary, which trade-off would you prioritize?"
> **Answer:** The faster, more compressed option — for a low-stakes internal summary, speed can outweigh preserving every nuance.

**Student try** `(2–3 min)`
Open any two free AI chat tools you have access to and run the same one-sentence prompt ("Give me 3 tips for staying focused while studying") through both. Note one concrete difference between the two outputs.

Success: Two outputs are produced from the same prompt, and at least one specific, describable difference between them (tone, length, specificity) is written down.

---

## Break 1 `(5 min)`

Re-entry hook: "So far we've picked tools. Next: how much should you trust what any of them tell you about themselves?"

---

## SEGMENT 3 — Reading Vendor Claims Critically `(18 min)`

**Hook-in** `(30 sec)`
Every AI company markets its product aggressively. How do you tell a real claim from a marketing line dressed up as one?

**Concept** `(3–5 min)`
A claim can sound impressively technical and still be empty. **A vendor's claim is backed by verifiable evidence when it points to a specific, checkable benchmark, dataset, or reproducible test; it's an unverifiable superlative when it uses sweeping language with no specific, checkable backing offered at all.** This matters because choosing a tool based on marketing language alone, rather than a checkable claim, is an easy and common mistake.

**Visual** `(visual only, no extra time)`
```
VERIFIABLE EVIDENCE                     UNVERIFIABLE SUPERLATIVE
"Scored 92% on the MMLU benchmark"   -> "The smartest AI ever built"
"Documented 1M-token context window" -> "Unmatched understanding
                                          of human language"
```
> **Say while pointing:** "The left column always names something you could, in principle, go check yourself. The right column names nothing checkable at all."

**Implementation / Demonstration** `(5–10 min)`
Live exercise: the instructor reads 5 real or realistic marketing lines pulled from AI product pages, and the room calls out "verifiable" or "superlative" for each.

Expected:
```
"Achieved state-of-the-art results on 3 independent benchmarks"
   -> Verifiable (benchmarks are named, checkable)
"Revolutionary AI that changes everything"
   -> Superlative (no specific, checkable claim at all)
"Reduced hallucination rate by 44% versus our previous model
 on an internal evaluation set"
   -> Partially verifiable -- check whether the evaluation
      methodology itself is disclosed anywhere
```

**Key point**
**Ask "checkable against what, exactly?" before accepting any AI vendor's claim — if there's no answer, it's a superlative, not evidence.**

**Room check** `(30 sec)`
> **Ask:** "A tool's homepage says 'trusted by millions.' Is this verifiable evidence or an unverifiable superlative?"
> **Answer:** An unverifiable superlative — "trusted by millions" names no specific, checkable benchmark or test.

**Student try** `(2–3 min)`
Find one real marketing claim from any AI tool's actual website or app and classify it as verifiable evidence or an unverifiable superlative, explaining your reasoning in one sentence.

Success: A real, specific claim (not invented) is quoted, correctly classified, and justified with a concrete reason tied to what is or isn't checkable.

---

## SEGMENT 4 — Zero-Shot vs. Few-Shot Prompting `(18 min)`

**Hook-in** `(30 sec)`
You've picked a tool and you're skeptical of its marketing — now, how you ask the question still matters enormously.

**Concept** `(3–5 min)`
Asking a newly-joined call-center executive to draft a customer email with no sample to reference is one approach; handing them the company's actual approved email templates first and saying "match this format" is another, usually far more effective one. **Zero-shot prompting asks with no worked example attached, relying entirely on the model's training; few-shot prompting includes one or more worked examples in the prompt itself, showing the exact pattern or format wanted.** This matters because defaulting to zero-shot on a task with a specific required format wastes rounds of back-and-forth correction.

**Visual** `(visual only, no extra time)`
```
ZERO-SHOT:
"Write a professional out-of-office reply for Diwali leave."

FEW-SHOT:
"Here's our team's out-of-office style: [example].
 Now write one for a 1-week Diwali break, same style."
```
> **Say while pointing:** "The few-shot version on the right hands the model your exact target format before it ever starts writing — that's the whole difference."

**Implementation / Demonstration** `(5–10 min)`
Live demo: the instructor runs a zero-shot prompt ("write a product tagline for a reusable water bottle") and then a few-shot version (providing 2 example taglines from other products first) in the same tool, comparing outputs on screen.

Expected:
```
Zero-shot output: a generic, reasonably good tagline, but in a
                   style the instructor didn't specify
Few-shot output:  a tagline noticeably closer in tone/length/style
                   to the 2 examples provided -- matching a
                   specific target the zero-shot version couldn't know about
```

**Key point**
**When a task has a specific style, format, or tone you care about, default to few-shot — one good example usually saves several rounds of correction.**

**Room check** `(30 sec)`
> **Ask:** "You need a generic one-off answer to 'what's the capital of France' with no particular format required. Zero-shot or few-shot?"
> **Answer:** Zero-shot — there's no specific format or style to match, so an example would add nothing useful.

**Student try** `(2–3 min)`
Write out a zero-shot version and a few-shot version of a prompt asking an AI tool to write a birthday message for a coworker, using one example birthday message of your own choosing for the few-shot version.

Success: Both prompt versions are written out clearly, with the few-shot version visibly including a concrete worked example the zero-shot version lacks.

---

## Break 2 `(5 min)`

Re-entry hook: "Last stretch: how do you catch an AI tool when it's confidently wrong, and what should you never hand it in the first place?"

---

## SEGMENT 5 — Catching Hallucinations and What Never to Share `(18 min)`

**Hook-in** `(30 sec)`
A confident-sounding answer and a correct answer are not the same thing, and a free chatbot's convenience is exactly why it's tempting to paste things you shouldn't. Today's last two ideas: catching the first, avoiding the second.

**Concept** `(3–5 min)`
A hallucinated citation sits in an answer with the exact same confident tone as everything true around it — nothing about its phrasing gives it away. **Analyzing a generated answer for hallucination means checking every named entity (a person, a statistic, a source) against something verifiable, since a model states a fabricated detail with the same confidence as a real one; separately, information unsafe to paste into a public AI chatbot includes anything confidential, personally identifying, or proprietary, because a free tool's terms rarely guarantee that input stays private.** Both ideas matter together: you can't trust an AI tool's output blindly, and you can't trust it with your sensitive input blindly either.

**Visual** `(visual only, no extra time)`
```
HALLUCINATION CHECK                     SHARING SAFETY CHECK
"2023 study by Dr. Ramesh Iyer      ->  "Would I be OK if this text
 in the Indian Journal of                were posted publicly
 Behavioural Economics, 73%..."          tomorrow?"
       |                                        |
       v  Does this person/journal/%            v  If no -> don't paste it
          actually exist? If not --
          hallucinated citation.
```
> **Say while pointing:** "Both checklists ask you to pause before trusting — one before trusting the OUTPUT, one before trusting the TOOL with your INPUT."

**Implementation / Demonstration** `(5–10 min)`
Live demo: the instructor prompts an AI tool for "a statistic about remote work productivity with a citation" and the room checks the named study/author/journal together in real time.

Expected:
```
Generated answer: cites a specific-sounding study, author and
                   percentage
Live check result: no matching study/author found by that exact
                    name -- very likely a hallucinated citation,
                    despite the confident tone of the original answer
```

**Key point**
**A confident tone is not evidence of accuracy — every specific named entity in an AI answer deserves an independent check before you use it; and before pasting anything into a free chatbot, ask whether you'd be comfortable seeing it made public tomorrow.**

**Room check** `(30 sec)`
> **Ask:** "An AI tool's answer cites 'internal company data' with no further detail as its source for a statistic. Is this a red flag?"
> **Answer:** Yes — "internal company data" with no specifics is exactly as unverifiable as a fabricated citation; there's nothing to actually check.

**Student try** `(2–3 min)`
List 3 types of information from your own work or studies that you would never paste into a free public AI chatbot, and explain in one sentence why each one fails the "comfortable if public tomorrow" test.

Success: Three specific, plausible categories are named (not vague placeholders), each with a concrete one-sentence reason tied to confidentiality or personal identifiability.

---

## SEGMENT 6 — Common Mistakes `(10 min)`

### Mistake 1: Picking a Tool Out of Habit Instead of by Category

**Wrong:**
Using the same single AI tool for writing, image generation, and research alike, regardless of task.

**Right:**
Classify the task's category first (Segment 1), then pick the tool known to handle that category well.

**Why it matters:**
A habit-based tool choice quietly accepts worse results on every task outside that tool's actual strength.

---

### Mistake 2: Treating "The Best AI Tool" as a Fixed Answer

**Wrong:**
"Tool X is just better than Tool Y, full stop" — based on one good experience with Tool X on one task.

**Right:**
Compare tools per-task, per-trade-off, as demonstrated in Segment 2 — one tool's strength on one task says nothing about its performance on a different one.

**Why it matters:**
Settling on one "favorite" tool for everything means missing real trade-offs that matter for a specific job.

---

### Mistake 3: Accepting a Vendor Claim Because It Sounds Technical

**Wrong:**
Accepting "state-of-the-art performance" as meaningful because it uses technical-sounding language.

**Right:**
Ask "checkable against what, exactly?" (Segment 3) — a claim with no named benchmark is a superlative no matter how technical it sounds.

**Why it matters:**
Technical-sounding marketing language is specifically designed to feel more credible than an unverifiable superlative actually is.

---

### Mistake 4: Defaulting to Zero-Shot on a Format-Sensitive Task

**Wrong:**
Asking "write a status update" with no example, for a task that has a very specific required format.

**Right:**
Provide a worked example (few-shot, Segment 4) whenever a specific format, tone, or style genuinely matters.

**Why it matters:**
Zero-shot on a format-sensitive task usually means several frustrating rounds of "no, more like this" correction that a single upfront example would have avoided.

---

### Mistake 5: Trusting a Citation Because It Sounds Specific

**Wrong:**
Accepting "a 2023 study by Dr. Ramesh Iyer in the Indian Journal of Behavioural Economics" as real simply because it includes a specific name, year, and journal.

**Right:**
Specificity is not the same as verifiability — always independently check a named study, author, or statistic before using it (Segment 5).

**Why it matters:**
Hallucinated citations are specifically convincing because they include exactly the kind of specific detail that normally signals credibility.

---

## SEGMENT 7 — Session Recap

| Learning Outcome | What to Remember |
|---|---|
| Classify a work task into its AI tool category | Ask "which category?" before "which tool?" — writing, research, images, presentations, productivity |
| Compare one task's output across three tools, naming each trade-off | Different tools make different trade-offs on the exact same task — there's no single "best" independent of the task |
| Classify a vendor claim as verifiable evidence or an unverifiable superlative | Ask "checkable against what, exactly?" — a sweeping claim with no named benchmark is a superlative |
| Compare zero-shot and few-shot prompting by task type | Default to few-shot whenever a specific format, tone, or style genuinely matters |
| Analyze a generated answer to identify hallucinated entities and citations | A confident tone proves nothing — independently check every specific named entity |
| Identify information unsafe to paste into a public AI chatbot | Ask "would I be OK if this were posted publicly tomorrow?" — if no, don't paste it |

**Path forward:**
Next session is **Prompting Patterns: Chaining, Critique and Personas (2.1)** — it takes today's tool-matching foundation and adds specific techniques (giving a tool a persona, asking it to self-critique, chaining one tool's output into a second prompt) for getting more out of whichever tool you picked.

