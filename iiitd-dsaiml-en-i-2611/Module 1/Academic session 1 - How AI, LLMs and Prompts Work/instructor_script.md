# Instructor Reference: Session 1.1 — How AI, LLMs and Prompts Work

Duration: 90 min teaching + 2 × 5-min breaks + 20 min final block (120 min total)
Domain: Conceptual | Tools: ChatGPT (Free plan), Claude (Free plan), Gemini (Free plan) | Prior: None — first session of the program | Next: Your AI Toolkit: What to Use When | Visual load: Medium

**Goal:** Give every student the working vocabulary — AI vs ML vs GenAI, next-token prediction, tokens, context windows, temperature, hallucination, and the four elements of a prompt — that every later session in this program assumes.

**Student profile:** First live session of the program; comfortable using a chatbot casually, but has never had the mechanics behind it named or structured.

**Key outcome:** By the end of the session, every student can place a given AI system into the right circle (AI/ML/GenAI), explain in one sentence why a chatbot can be confidently wrong, and write a prompt that deliberately hits all four prompt elements instead of one.

---

## SEGMENT 1 — AI vs ML vs GenAI: Three Nested Ideas `(18 min)`

> Instructor note: This is Session 1.1 — the very first academic session of the program. No prior session to reference; open with a welcome and a shared, familiar hook instead.

**Hook-in** `(30 sec)`
"Before we touch a single definition — everyone's used Swiggy or Zomato's 'frequently ordered' suggestion, everyone's seen a bank SMS get flagged as fraud, and most of you have asked ChatGPT to write something. Today we find out which of those three is actually 'AI,' and whether they're even the same kind of thing."

**Concept** `(3–5 min)`
Think of a selection committee for the Indian cricket team: the chairman represents the broadest category — "people involved in picking the team" — the batting committee is a smaller group inside that, and the specific three selectors who watch a single Ranji Trophy match are an even smaller group inside *that*. **Artificial Intelligence is the broadest category — any system performing a task that normally needs human intelligence; Machine Learning is the subset of AI that learns its own rules from data instead of being hand-coded; Generative AI is the subset of ML that produces new content — text, images, audio — rather than just a label or a number.** Why it matters: once you can place a system in the right circle, you know what to actually expect from it — a label-predicting ML model will never "write you a poem," and a rule-based system will never "learn" from new data on its own.

**Visual** `(visual only, no extra time)`
```
AI
 └── ML  (learns rules from data)
       └── GenAI  (generates new content)

A railway PNR status predictor trained on years of past bookings   -> ML, not GenAI
A chatbot drafting your IRCTC refund complaint email               -> GenAI (and therefore ML, and therefore AI)
A hand-coded IVR menu ("press 1 for Hindi, press 2 for English")   -> AI, but NOT ML (no learning involved)
```
> **Say while pointing:** "Notice the IVR menu sits in the outer circle only — it's AI by the broad definition, but it never learned anything from data, so it never qualifies as ML."

**Implementation / Demonstration** `(5–10 min)`
Walk through three real systems side by side, worked out loud as a class:

```
System 1: Swiggy's "frequently reordered" list
  - Built on a counted rule: "show dishes this user ordered 3+ times"
  - No open-ended content generated -> AI, debatable ML (depends on whether weights are learned)

System 2: A UPI fraud-detection model
  - Trained on millions of past flagged/unflagged transactions
  - Outputs a label: "flag" or "don't flag" -> this is ML, not generative

System 3: Asking ChatGPT to write a two-line Diwali WhatsApp greeting
  - Produces new text that didn't exist before, word by word -> this is GenAI
```

Expected (class discussion outcome):
```
System 1 -> AI (ML only if the "frequently ordered" rule was itself learned, not hand-set)
System 2 -> ML (a trained classifier, not generative)
System 3 -> GenAI (and therefore also ML, and therefore also AI)
```

**Key point**
**"AI" in a headline could mean any of the three circles — always ask which one before reacting to the claim.**

**Room check** `(30 sec)`
> **Ask:** "A traffic-signal timer that always gives BMTC buses 10 extra seconds, with the rule hand-coded by an engineer and never updated from real traffic data — is this ML?"
> **Answer:** No — it's AI (performs a task needing judgment) but not ML, because the rule was hand-set, not learned from data.

**Student try** `(2–3 min)`
Pick one app you personally used today (UPI, a food-delivery app, a music app's recommendations, a chatbot) and place it in the narrowest circle it belongs to — AI, ML, or GenAI — with one sentence of justification.
Success: You can name the app and defend the circle you chose using the "does it generate new content" and "does it learn from data" tests.

---

## SEGMENT 2 — Next-Token Prediction and Tokens `(18 min)`

> Instructor note: Segment 1 placed GenAI inside ML inside AI. Now open up what's actually happening the moment a GenAI tool "writes" something.

**Hook-in** `(30 sec)`
"When ChatGPT answers your question, does it plan out the whole sentence first, the way you might before speaking? Or is something else going on?"

**Concept** `(3–5 min)`
Think of Gboard or SwiftKey's auto-suggest bar above your phone keyboard — type "Mumbai local" and it suggests "train" next, based purely on what usually follows. An LLM does the exact same trick, just vastly more powerful and applied one step at a time across an entire reply. **Next-token prediction is the mechanism that produces an LLM response: the model repeatedly predicts the single most probable next piece of text, appends it, and feeds the longer text back in to predict the next piece after that — there is no separate planning step.** Why it matters: the model isn't "deciding" what to say in advance; the whole answer emerges one predicted piece at a time, each piece conditioned on everything written so far.

**Visual** `(visual only, no extra time)`
```
Prompt: "The capital of India is"

Step 1: probabilities estimated for the next token
          New Delhi : 0.86   Delhi : 0.09   Mumbai : 0.01  ...
Step 2: picks "New"
Step 3: re-runs on "The capital of India is New" -> predicts "Delhi"
Step 4: repeats, one token at a time, until it decides to stop
```
> **Say while pointing:** "Every single word you see appear in a chatbot's reply, even mid-sentence, was a fresh prediction run on everything that came before it — including its own words so far."

**Implementation / Demonstration** `(5–10 min)`
```
Tokenising three real Indian words/terms:

  "doing"    -> ["doing"]                 (1 token — common whole word)
  "Swachh"   -> ["Sw", "achh"]            (2 tokens — less common, so it splits)
  "IRCTC"    -> ["IR", "CTC"]             (2 tokens — an abbreviation, split into familiar chunks)
```

Expected (what to notice as a class):
```
Everyday English words -> usually 1 token
Indian brand names / Hindi-origin words written in English -> often 2+ tokens
A sentence mixing Hindi and English words can use MORE tokens than the
same meaning expressed in plain, common English — every fragment counts.
```

**Key point**
**A token is the model's real unit of prediction — often a whole word, but just as often a smaller fragment — and less-common or non-English-origin terms tend to split into more tokens, not fewer.**

**Room check** `(30 sec)`
> **Ask:** "If a model predicts word-by-word, why can it sometimes complete a sentence in a way that surprises even an expert — why isn't it predictable?"
> **Answer:** Because it isn't always picking the single highest-probability token — depending on its settings (temperature, covered next), it sometimes deliberately picks a lower-probability one, and that choice compounds over many tokens.

**Student try** `(2–3 min)`
Take the phrase "Ganesh Chaturthi celebrations" and guess, before checking, which of the three words you'd expect to split into the most tokens, and why.
Success: You can name "Chaturthi" as the likely candidate (less common in everyday English training text) and justify it using the "common vs. rare" rule from this segment.

---

## Break 1 `(5 min)`

Stretch, grab chai. When we're back: why the same prompt doesn't always get you the same answer.

---

## SEGMENT 3 — Context Windows and Temperature `(18 min)`

> Instructor note: Segment 2 established tokens as the unit of prediction. Context windows and temperature are both measured and controlled in exactly that unit.

**Hook-in** `(30 sec)`
"Has a chatbot ever 'forgotten' something you told it earlier in a long conversation — a budget limit, a name, a constraint — even though you definitely typed it? Today explains exactly why, with no mystery left."

**Concept** `(3–5 min)`
Think of scrolling back through a long WhatsApp family group chat — at some point, older messages fall off the screen you can realistically keep track of, even though they technically still exist further up. **A context window is the maximum number of tokens a model can hold "in view" at once — your entire conversation, including the model's own earlier replies, counts against it, and once that limit is reached, the oldest tokens are the first to drop off.** Why it matters: a long chat about, say, planning a wedding budget can have the model lose track of a number you mentioned 40 messages back — not because it's careless, but because that token is genuinely no longer in view.

**Visual** `(visual only, no extra time)`
```
Context window (fixed size, measured in tokens):

 [======= earlier messages =======][== most recent message ==]
  ^ once the conversation grows past the window, OLDEST tokens drop first
```
> **Say while pointing:** "Picture this whole bar as one long WhatsApp thread — the window is the part still visible on your screen; everything to the left has scrolled out of view."

Temperature is a separate dial entirely — not about memory, but about how adventurous each individual prediction is:

```
Prompt: "Write one line about Diwali."

Temperature 0.1 (low)  -> "Diwali is the festival of lights, celebrated with diyas and sweets."
                           (ask again -> nearly the same line both times)

Temperature 0.9 (high) -> "Diwali turns every street into a small galaxy of diyas and laughter."
                           (ask again -> a noticeably different line each time)
```

**Implementation / Demonstration** `(5–10 min)`
```
Matching the setting to the task:

  Task: extract a phone number from a messy forwarded message
    -> want the SAME correct answer every time -> LOW temperature

  Task: brainstorm five taglines for a new chaat stall's Instagram page
    -> want DIFFERENT creative options each time -> HIGH temperature
```

Expected (class discussion outcome):
```
Phone-number extraction -> low temperature (consistency matters, creativity doesn't)
Tagline brainstorming   -> high temperature (variety is the actual goal)
```

**Key point**
**Context window controls how much the model can remember right now; temperature controls how much it's willing to deviate from its single top guess — they solve two completely different problems.**

**Room check** `(30 sec)`
> **Ask:** "Does raising temperature make a model's answers more accurate?"
> **Answer:** No — temperature only changes how much the model deviates from its top-probability guess. A high-temperature answer can be more creative and more wrong at the same time; it says nothing about correctness.

**Student try** `(2–3 min)`
Name one task from your own life (college work, a side hustle, family admin) where you'd deliberately want LOW temperature, and one where you'd want HIGH temperature. Justify each in one line.
Success: You can name two genuinely different tasks and correctly match consistency-needs to low temperature and variety-needs to high temperature.

---

## SEGMENT 4 — Hallucination: Fluent, Confident, and Sometimes Just Wrong `(18 min)`

> Instructor note: Segment 3 showed temperature changes variability, not accuracy. This segment makes that gap concrete — and sometimes costly.

**Hook-in** `(30 sec)`
"If a chatbot doesn't actually know something, why doesn't it just say 'I don't know'? Why does it so often sound completely sure of a wrong answer instead?"

**Concept** `(3–5 min)`
Picture a confident classmate who didn't read the chapter but still answers the professor's question fluently and in full sentences, because they're good at sounding like they know — not because they checked. **A model can produce fluent, well-structured, confident-sounding text that is factually wrong — called hallucination — because it optimizes only for "what word plausibly comes next," not for verified truth, and it has no built-in mechanism to flag its own uncertainty.** Why it matters: fluency and correctness are two separate things the model is not actually balancing — it can nail one and fail the other with identical confidence.

**Visual** `(visual only, no extra time)`
```
Prompt: "What documents are needed for the Vidya Lakshmi education loan
         scheme's express approval tier?"

Model's answer (confident, detailed, fluent):
  "You'll need your Aadhaar card, latest marksheet, a co-applicant's
   income proof, and the Express Approval Form EA-7, submittable only
   through the scheme's Tier-2 portal."

Reality: there is no "Express Approval Form EA-7" or "Tier-2 portal" —
         invented because it fits the PATTERN of how loan schemes are
         usually described, not because it's true.
```
> **Say while pointing:** "Notice the answer isn't vague or hedged — it's specific, with a form number and everything. That specificity is exactly what makes a hallucination dangerous to spot."

**Implementation / Demonstration** `(5–10 min)`
```
Where hallucination is MORE likely (thin or absent training data):
  - A lesser-known state government scheme's exact sub-clause
  - Very recent news (after the model's knowledge cutoff)
  - A specific local shop's current return policy
  - Anything invented to just sound official (a fake form number, a fake portal name)

Where hallucination is LESS likely:
  - Well-documented, widely-written-about facts (major historical dates,
    common definitions, widely published statistics)
```

Expected (class discussion outcome):
```
Students correctly flag the "Express Approval Form EA-7" as a fabricated-sounding
detail BEFORE being told it's fake, once they apply the "is this oddly specific
and about something obscure" test.
```

**Key point**
**Hallucination isn't the model "lying" — it has no concept of lying. The same mechanism that writes a correct answer writes a wrong one, with identical confidence either way.**

**Room check** `(30 sec)`
> **Ask:** "An AI tool gives you a confident answer with a specific-sounding reference — a form number, a clause, a portal name — about a topic you've never heard of before. What's the one thing you should do before acting on it?"
> **Answer:** Verify it against a trusted primary source (the scheme's actual official page or document) before treating the specific detail as real — specificity is not the same as accuracy.

**Student try** `(2–3 min)`
Think of one real "confidently wrong" answer you've personally gotten from a chatbot (or heard about), and in one sentence, explain why its confidence didn't mean it was correct.
Success: You can describe a concrete example and connect it back to "fluency isn't the same optimization as correctness."

---

## Break 2 `(5 min)`

Quick stretch. Next: turning everything so far into your own first deliberately-built prompt.

---

## SEGMENT 5 — The Four Elements of a Well-Formed Prompt `(18 min)`

> Instructor note: Every concept so far — tokens, context, temperature, hallucination — is something a well-built prompt can work around. This segment hands you the actual lever.

**Hook-in** `(30 sec)`
"Most people's prompts are one sentence. Today's last idea is that a genuinely useful prompt is secretly made of four separate ingredients — and a disappointing AI answer is usually a missing ingredient, not a 'bad' AI."

**Concept** `(3–5 min)`
Think of placing a tailoring order for a kurta: if you only say "stitch me a kurta," you'll get *something*, but if you specify what (task), for what occasion and your measurements (context), how you want it packaged (format), and your budget and deadline (constraints), you get something you can actually use. **A well-formed prompt states its task, the context the model needs, the format the output should take, and any constraints to respect — and a vague one-line prompt is usually missing two or three of these without the person realizing it.** Why it matters: you don't always need all four spelled out for a quick, low-stakes question, but the more complex or important the task, the more each missing element costs you in rework.

**Visual** `(visual only, no extra time)`
```
Four elements of a well-formed prompt:

  TASK        -> what you actually want done
  CONTEXT     -> background the model needs to do it well
  FORMAT      -> what shape the output should take
  CONSTRAINTS -> limits: length, tone, what to avoid

Vague:  "write about my shop's festive sale"

Well-formed:
  TASK:        Write a WhatsApp broadcast message
  CONTEXT:     for my saree shop's Diwali sale, 20% off, valid this weekend only
  FORMAT:      3 short lines, with one emoji, ready to forward
  CONSTRAINTS: no more than 40 words, friendly tone, no hashtags
```
> **Say while pointing:** "Everything on the right of each arrow is information the vague version on top never gave the model at all."

**Implementation / Demonstration** `(5–10 min)`
```
Rewrite exercise, done live as a class:

Vague prompt:   "Help me write an email to my landlord."

Well-formed version, built element by element:
  TASK:        Draft a polite email to my landlord
  CONTEXT:     requesting the geyser be repaired; it's been leaking for 5 days;
               I've already called twice with no response
  FORMAT:      a short email, 4-5 sentences, with a clear subject line
  CONSTRAINTS: firm but polite tone, mention I'll escalate to the society
               secretary if not fixed within a week
```

Expected (class discussion outcome):
```
Students can point to exactly which of the four elements turned a generic,
unusable draft into something they'd actually be willing to send.
```

**Key point**
**Nine times out of ten, a disappointing AI answer is a missing prompt element, not a "bad" AI — check task, context, format and constraints before blaming the tool.**

**Room check** `(30 sec)`
> **Ask:** "A student's prompt is: 'Write me a study plan.' Which of the four elements are present, and which are missing?"
> **Answer:** Only TASK is present. CONTEXT (which subject, how many days, current level), FORMAT (a table? a day-by-day list?), and CONSTRAINTS (hours per day, exam date) are all missing.

**Student try** `(2–3 min)`
Take the vague prompt "write me a resume summary" and rewrite it with all four elements filled in, using your own (or an imagined) background.
Success: Your rewritten prompt has a clearly labeled or clearly implied task, context, format, and constraint, and reads as something you'd actually be willing to send to an AI tool.

---

## SEGMENT 6 — Common Mistakes `(10 min)`

### Mistake 1: Treating "AI" as One Single Thing

**Wrong:**
"This app uses AI, so it must be able to write me a report."

**Right:**
Check which circle it's actually in first — a rule-based or purely classifying ("ML-only") system was never going to generate open-ended text, no matter how "AI" its marketing sounds.

**Why it matters:** Assuming every "AI-powered" label means generative capability leads to disappointment with tools that were never meant to generate content in the first place.

### Mistake 2: Trusting a Specific-Sounding Detail Without Checking It

**Wrong:**
Taking a chatbot's confidently stated form number, clause, or portal name (like the invented "Express Approval Form EA-7") at face value because it sounds official.

**Right:**
Treat any specific, checkable claim about a scheme, policy, or recent event as a lead to verify against the actual source — not as a fact on its own.

**Why it matters:** The more specific and fluent a hallucinated detail is, the more convincing — and the more costly — it is to act on without checking.

### Mistake 3: Assuming Higher Temperature Means a "Better" Answer

**Wrong:**
Cranking temperature up on every task because "creative" sounds like an upgrade.

**Right:**
Match temperature to the task — low for anything needing a consistent, extractable, or factual answer; high only for brainstorming or creative variety.

**Why it matters:** High temperature on a factual-extraction task (like pulling a date or number out of text) just adds inconsistency with zero benefit.

### Mistake 4: Writing One-Sentence Prompts for Important Tasks

**Wrong:**
"Write me an email to my landlord" — and accepting whatever generic draft comes back.

**Right:**
Deliberately supply task, context, format, and constraints — especially as the task gets more important or more specific.

**Why it matters:** A generic draft from a one-line prompt usually needs a full rewrite anyway — the four elements save that rework time, not add to it.

### Mistake 5: Not Noticing When a Long Chat Has Outgrown the Context Window

**Wrong:**
Continuing a very long conversation and assuming the model still remembers a constraint stated dozens of messages ago.

**Right:**
Re-state an important constraint (a budget, a name, a rule) if the conversation has grown very long, rather than assuming it's still "in view."

**Why it matters:** The model isn't being careless when it "forgets" something early in a long chat — the token is genuinely no longer inside its context window.

---

## SEGMENT 7 — Session Recap

| Learning Outcome | What to Remember |
|---|---|
| Compare AI, machine learning and generative AI by what each term covers | Three nested circles: AI is broadest, ML learns from data, GenAI generates new content — place a system by what it actually does, not by its marketing label. |
| Describe next-token prediction as the mechanism that produces an LLM response | The model predicts one token at a time, feeding its own growing output back in — there's no separate planning step before it starts "writing." |
| Describe how a tokenizer splits text into subword tokens | Common words usually stay whole; rarer or non-English-origin words and brand terms often split into more token fragments. |
| Explain what a context window limits and what counts against it | The context window is the maximum tokens the model can hold in view, including its own replies — oldest tokens drop first once the limit is hit. |
| Predict how raising temperature changes the variability of an output | Higher temperature makes the model deviate more from its top-probability guess, increasing variety — and does not by itself improve accuracy. |
| Explain why a model can produce fluent text that is factually wrong | Next-token prediction optimizes for plausible wording, not verified truth, so fluency and correctness can diverge with identical confidence either way. |
| State the four elements of a well-formed prompt: task, context, format and constraints | Task, context, format, constraints — a disappointing answer is usually a missing element, not a "bad" AI. |

**Path forward:**
Next session is **Your AI Toolkit: What to Use When** — today's vocabulary (tokens, context, temperature, hallucination risk) becomes the basis for choosing between ChatGPT, Claude, Gemini and Perplexity for a given real task, and for recognizing when a tool's confident answer is worth double-checking.
