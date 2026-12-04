# Instructor Reference: Session 2.1 — Prompting Patterns: Chaining, Critique and Personas

[Duration: 100 min teaching + 2×5-min breaks + 10 min final block | Domain: Mixed (conceptual technique + hands-on with live AI chat tools) | Tools: ChatGPT (Free), Claude (Free), Gemini (Free) | Prior: Your AI Toolkit: What to Use When (1.2) | Next: AI for Documents and Research (2.2) | Visual load: Medium]

> **Note for the Industry Mentor — Tracked Learning Objectives for This Session:**
> This session is formally tracked against the following LO Statements from the curriculum LO bank. Please ensure each one gets substantive, identifiable coverage during delivery — a student should be able to point to the specific moment each was taught:
> - **PROMPT-008:** Apply role prompting to set the vocabulary and depth of an answer
> - **PROMPT-013:** Apply self-correction by asking the model to critique and revise its own output
> - **PROMPT-023:** Apply prompt chaining so one prompt's output becomes the next prompt's input
> - **PROMPT-017:** Build a reusable prompt template with named placeholders for the variable inputs

**Goal:** Turn tool-matching from last session into noticeably better prompting technique — persona, self-critique, chaining, and reusable templates.

**Student profile:** A learner who can now choose the right AI tool for a task but still writes a single, one-shot prompt for everything, without using any technique to improve what comes back.

**Key outcome:** By the end, a student can apply a persona, request a self-critique pass, chain two scoped prompts together, and build a reusable prompt template with named placeholders.

---

## SEGMENT 1 — Role Prompting: Personas Setting Vocabulary and Depth `(18 min)`

**Hook-in** `(30 sec)`
> Instructor note: Last session (1.2) covered picking the right tool and catching hallucinations. Today assumes you've already picked a tool — now we make what you ask it noticeably better.

Ask the exact same question two different ways and you can get two very different levels of explanation. What's the lever that does this?

**Concept** `(3–5 min)`
Asking a JEE coaching instructor to explain projectile motion to a topper preparing for JEE Advanced versus explaining the exact same concept to a Class 9 student just starting physics gets you the same underlying facts, delivered completely differently. **Role prompting means giving an AI tool a specific persona or perspective to adopt before it answers, which directly shapes the vocabulary, depth, and tone of the response.** This matters because persona isn't decorative — it's a real lever on how much background knowledge gets assumed and how much gets explained.

**Visual** `(visual only, no extra time)`
```
NO PERSONA:
"Explain how neural networks work."
-> generic, moderately technical

WITH PERSONA:
"Explain how neural networks work, as a patient tutor
 speaking to a complete beginner with no math background."
-> simpler vocabulary, more analogies, slower pacing
```
> **Say while pointing:** "Same underlying question on both lines — the persona on line 2 is doing all the work of changing the answer's actual depth."

**Implementation / Demonstration** `(5–10 min)`
Live demo: the instructor runs "explain how APIs work" with no persona, then re-runs it with "explain how APIs work, as if I'm a 10-year-old who's never coded," in the same tool, comparing both answers on screen.

Expected:
```
No-persona answer: mentions requests, endpoints, JSON responses
                    directly, assuming some technical background
Persona answer:     uses a Swiggy/Zomato food-ordering analogy, avoids
                    jargon like "endpoint" entirely, shorter sentences
```

**Key point**
**A persona changes vocabulary and depth, not just tone — it's a direct lever on how much the model assumes you already know.**

**Room check** `(30 sec)`
> **Ask:** "You need a very technical, jargon-dense explanation for a senior engineer audience. What persona would you give the prompt?"
> **Answer:** Something like "explain this as one senior engineer briefing another senior engineer" — a persona that signals high assumed background, not a beginner-friendly one.

**Student try** `(2–3 min)`
Write two versions of a prompt asking an AI tool to explain "what a database index is" — one with no persona, one with a persona of your choosing. Predict one specific way the two answers will differ before running either.

Success: Two clearly different prompts are written, with a specific, reasonable prediction (vocabulary, length, or analogy use) made before testing.

---

## SEGMENT 2 — Self-Critique: Asking the Model to Check Its Own Work `(18 min)`

**Hook-in** `(30 sec)`
A model's first answer is rarely its best possible answer. Can you get a second, better draft without writing it yourself?

**Concept** `(3–5 min)`
Getting a second draft usually means doing the work twice yourself — unless you can get the same tool to find its own weak spots first. **Self-critique prompting asks the model to evaluate and revise its own prior output against a stated standard, before you accept the final version.** This matters because a model evaluating its own output against an explicit standard, in a separate pass, genuinely catches issues it didn't flag while generating the first draft.

**Visual** `(visual only, no extra time)`
```
Step 1: "Write a follow-up email to an HR recruiter after
         my campus placement interview."
Step 2: "Now critique that email for length, clarity, and
         whether the call-to-action is specific enough.
         Then rewrite it addressing any issues you found."
```
> **Say while pointing:** "Step 2 names the exact standard to critique against — length, clarity, call-to-action — a vague 'make it better' gets a vaguer critique back."

**Implementation / Demonstration** `(5–10 min)`
Live demo: the instructor generates a short product description, then runs a self-critique prompt against a named standard ("too generic, missing a concrete benefit"), and reads the revised version aloud.

Expected:
```
Original: a generic, adjective-heavy product description with no
          concrete, specific benefit named
Self-critique response: identifies the exact vague phrases, names
          what's missing (a concrete benefit), and produces a
          revised version with one specific, concrete claim added
```

**Key point**
**Naming an explicit standard in the critique prompt ("too generic, missing X") gets a far more useful revision than a vague "make it better."**

**Room check** `(30 sec)`
> **Ask:** "Is asking the same model to critique its own answer pointless, since it's just checking its own work?"
> **Answer:** No — evaluating output against an explicit standard in a separate pass genuinely surfaces issues the model didn't flag while generating the first draft.

**Student try** `(2–3 min)`
Take any short piece of AI-generated text (your own prior work, or generate one now) and write a self-critique prompt that names a specific standard to check it against (not just "make it better").

Success: The self-critique prompt names at least one specific, checkable standard (length, tone, a missing detail, clarity) rather than a vague instruction to improve.

---

## Break 1 `(5 min)`

Re-entry hook: "So far, every technique has worked within a single prompt or a single revision. Next: what happens when one task is too big for any single prompt?"

---

## SEGMENT 3 — Prompt Chaining: One Output Becomes the Next Input `(18 min)`

**Hook-in** `(30 sec)`
Some tasks are genuinely too broad for one prompt to handle well. What do you do instead of cramming everything into a single giant request?

**Concept** `(3–5 min)`
Mumbai's dabbawala system is built on exactly this idea — one person collects the tiffin box from home, hands it to a sorter at the railway station, who hands it to a delivery runner, each one handling a single focused step before passing it forward, rather than one person trying to do the entire delivery alone. **Prompt chaining means carrying one prompt's output forward as the input to a second, differently-scoped prompt, breaking a broad task into a sequence of narrower, more focused steps.** This matters because chaining only helps when each step genuinely narrows the scope — chaining two nearly-identical prompts adds a step without adding value.

**Visual** `(visual only, no extra time)`
```
Prompt 1: "Summarize this 10-page research report in 200 words."
                    |
                    v  (output becomes the next input)
Prompt 2: "Using that 200-word summary, write 3 LinkedIn-ready
           talking points for a non-technical audience."
```
> **Say while pointing:** "Notice prompt 2 couldn't exist without prompt 1's output — just like the dabbawala's delivery runner can't do their step without the sorter's handoff first."

**Implementation / Demonstration** `(5–10 min)`
Live demo: the instructor pastes a long article into a tool, runs prompt 1 ("summarize in 150 words"), then copies that exact output into prompt 2 ("turn this summary into 3 tweet-length talking points") on screen.

Expected:
```
Prompt 1 output: a 150-word summary of the article
Prompt 2 output: 3 short, tweet-length talking points, each
                  clearly traceable back to one part of the
                  150-word summary -- not the original full article
```

**Key point**
**A well-designed chain has each step genuinely depend on the previous step's output — if step 2 would make just as much sense without step 1, it isn't really a chain.**

**Room check** `(30 sec)`
> **Ask:** "A classmate chains 'write a product description' into 'write a product description, but better.' Is this a real chain?"
> **Answer:** Not really — the second prompt doesn't depend on anything specific from the first output; it's just a vague retry, not a narrower, dependent step.

**Student try** `(2–3 min)`
Design a 2-step prompt chain for turning a long meeting transcript into a short WhatsApp group update for teammates who missed the meeting. Write out both prompts.

Success: Two prompts are written where the second prompt explicitly references or depends on the first prompt's expected output (e.g., "using that summary...") rather than standing alone.

---

## SEGMENT 4 — Building a Reusable Prompt Template `(18 min)`

**Hook-in** `(30 sec)`
If you find yourself rewriting a very similar prompt every week, there's a faster way than starting from scratch each time.

**Concept** `(3–5 min)`
The third time you write a near-identical prompt is the moment to stop rewriting and start reusing. **A reusable prompt template uses named placeholders for the parts of a prompt that change each time, so a repeated task can be re-run by filling in just the placeholders rather than rewriting the whole prompt.** This matters because the moment a prompt gets reused for the second time, templating it turns every future use into a 30-second fill-in.

**Visual** `(visual only, no extra time)`
```
TEMPLATE:
"Write a [TONE] follow-up email to [RECIPIENT_ROLE] about
 [TOPIC], mentioning [KEY_DETAIL], in under [WORD_LIMIT] words."

FILLED IN:
"Write a friendly follow-up email to an HR recruiter about
 my campus placement interview on Tuesday, mentioning my
 enthusiasm for the team's recent project, in under 100 words."
```
> **Say while pointing:** "Every bracketed placeholder on the template line becomes one specific, swapped-in value on the filled-in line below it — nothing else in the sentence structure changes."

**Implementation / Demonstration** `(5–10 min)`
Live demo: the instructor builds a template for a weekly status-update prompt live on screen, with named placeholders, then fills it in twice with two different sets of values to show the reuse.

Expected:
```
Template:  "Summarize [PROJECT_NAME]'s progress this week into
            3 bullet points for [AUDIENCE], focusing on [METRIC]."
Fill 1:    PROJECT_NAME="Mobile App Redesign", AUDIENCE="my manager",
            METRIC="user signups"
Fill 2:    PROJECT_NAME="Data Migration", AUDIENCE="the whole team",
            METRIC="tickets closed"
-> Same template, two completely different, correctly-filled prompts,
   each taking seconds instead of a full rewrite
```

**Key point**
**The moment you notice you're writing a similar prompt for the second time, turn it into a template — every future use becomes a fill-in, not a rewrite.**

**Room check** `(30 sec)`
> **Ask:** "You've only ever written a particular kind of prompt once. Is it worth templating yet?"
> **Answer:** Not necessarily — templating pays off once a task is likely to repeat; a true one-off doesn't need the extra structure.

**Student try** `(2–3 min)`
Build a reusable prompt template with at least 3 named placeholders for a task you expect to repeat (e.g., a weekly report, a recurring email type, a study summary format).

Success: A template is written with at least 3 clearly bracketed placeholders, plus one example of the template filled in with real values.

---

## Break 2 `(5 min)`

Re-entry hook: "Last stretch: seeing all three techniques work together on one real task, start to finish."

---

## SEGMENT 5 — Combining All Three in Real Work Scenarios `(18 min)`

**Hook-in** `(30 sec)`
These three techniques aren't mutually exclusive. What does a real work task look like when you use persona, chaining, and self-critique together?

**Concept** `(3–5 min)`
Real work rarely calls for exactly one technique in isolation — it calls for whichever combination actually fits the task. **Combining role prompting, chaining, and self-critique means using each technique at the specific step where it adds value — a persona where tone or depth matters, a chain where the task is genuinely too broad for one prompt, and a self-critique pass before accepting a final draft — then templating the whole sequence if it's likely to repeat.** This matters because real work (email, research, planning) rarely fits neatly into using just one of these techniques alone.

**Visual** `(visual only, no extra time)`
```
Scenario: preparing a weekly team update

1. Chain Step 1: "Summarize this week's 15 WhatsApp group
    messages about project status into 5 bullet points."
2. Chain Step 2 + Persona: "As a concise, no-fluff team lead,
    turn those 5 bullets into a 3-sentence update for my manager."
3. Self-Critique: "Critique that 3-sentence update for vagueness,
    then rewrite anything too vague."
4. Template it for next week, swapping only the WhatsApp messages.
```
> **Say while pointing:** "Notice each numbered step uses exactly one technique at the point where it actually helps — nothing here is used just because it's available."

**Implementation / Demonstration** `(5–10 min)`
Live walkthrough across three everyday scenarios: email (chain a long thread into a reply draft, then self-critique for tone), research (chain a source summary into a persona-driven "explain to a non-expert" pass), and planning (template a recurring weekly-planning prompt with placeholders for the week's specific tasks).

Expected:
```
Email scenario:     chained summary -> persona-toned draft reply
                     -> self-critiqued for overly formal tone
Research scenario:  chained source summary -> "explain to a
                     non-expert" persona pass
Planning scenario:  a templated weekly-planning prompt, re-filled
                     with this week's specific task list
```

**Key point**
**Use each technique only where it genuinely adds value for that specific step — stacking persona, chaining, self-critique, and templating together works best when each one is solving a real problem in the task, not applied by default.**

**Room check** `(30 sec)`
> **Ask:** "For a one-off, simple task with no particular format or audience concern, should you still stack all four techniques?"
> **Answer:** No — stacking techniques that don't solve a real problem for that task just adds unnecessary steps; use only what the specific task actually needs.

**Student try** `(2–3 min)`
Pick one of the three scenarios (email, research, or planning) from your own life and sketch which of the four techniques (persona, self-critique, chaining, templating) you'd actually use, and in what order.

Success: At least two techniques are named in a sensible order for a real, specific scenario, with a one-sentence reason for each choice.

---

## SEGMENT 6 — Common Mistakes `(10 min)`

### Mistake 1: Treating Persona as Cosmetic

**Wrong:**
Adding "please be friendly" to a prompt and assuming that's the same as a real persona.

**Right:**
Give a persona that actually shapes assumed background and depth, like "explain this as a patient tutor to a complete beginner" (Segment 1) — tone alone isn't the same lever as assumed expertise level.

**Why it matters:**
A cosmetic tone tweak doesn't change vocabulary or depth the way a genuine persona does, so the answer's actual usefulness doesn't improve.

---

### Mistake 2: Asking for a Vague Self-Critique

**Wrong:**
"Make this better" with no named standard.

**Right:**
Name a specific standard to critique against — length, clarity, a missing concrete detail (Segment 2) — a vague request gets a vague critique back.

**Why it matters:**
Without a named standard, the model has no clear target to critique against, and the "revision" may just be cosmetic rewording.

---

### Mistake 3: Chaining Two Prompts That Don't Actually Depend on Each Other

**Wrong:**
"Write a product description" followed immediately by "write a product description, but better."

**Right:**
Each chained step should genuinely depend on the previous step's specific output (Segment 3) — if step 2 makes just as much sense without step 1, it isn't a real chain.

**Why it matters:**
A fake chain adds an extra prompt without adding any real value, wasting time without improving the result.

---

### Mistake 4: Templating a True One-Off Task

**Wrong:**
Spending time building a reusable template for a task you're confident you'll never do again.

**Right:**
Template only once a task has repeated at least once already, or is clearly going to repeat (Segment 4) — a true one-off doesn't need the extra structure.

**Why it matters:**
Templating overhead only pays off across multiple uses; applied to a genuine one-off, it's wasted setup time.

---

### Mistake 5: Stacking All Four Techniques by Default

**Wrong:**
Always using persona, chaining, self-critique, and templating on every single prompt, regardless of whether the task needs it.

**Right:**
Apply each technique only at the step where it solves a real problem for that specific task (Segment 5) — a simple, one-off, format-agnostic task may need none of them.

**Why it matters:**
Unnecessary technique-stacking adds complexity and time without necessarily improving a simple task's result.

---

## SEGMENT 7 — Session Recap

| Learning Outcome | What to Remember |
|---|---|
| Apply role prompting to set vocabulary and depth | A persona is a real lever on assumed background and explanation depth, not just tone |
| Apply self-correction via critique and revision | Name a specific standard to critique against — a vague "make it better" gets a vague revision |
| Apply prompt chaining so one output feeds the next input | A real chain has each step genuinely depend on the previous step's specific output |
| Build a reusable prompt template with named placeholders | Template once a task has repeated, or is clearly going to — turn the next use into a 30-second fill-in |

**Path forward:**
Next session is **AI for Documents and Research (2.2)** — it applies today's chaining technique directly: uploading a document as one step, then chaining a second, narrower prompt that's grounded only in what that document actually says, plus checking for the knowledge-cutoff and fact-checking issues that come with it.
