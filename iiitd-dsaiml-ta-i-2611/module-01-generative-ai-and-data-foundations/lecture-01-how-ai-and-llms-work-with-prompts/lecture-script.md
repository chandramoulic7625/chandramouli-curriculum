# Instructor Reference: Session 1.1 — How AI and LLMs Work with Prompts

Duration: 85 min teaching + 2 × 5-min breaks + 25 min final block (Common Mistakes 10 + Recap 15) = 120 min
Domain: Conceptual | Tools: ChatGPT (Free plan), Claude (Free plan), Gemini (Free plan) | Prior: Virtual Inaugural (first academic session) | Next: Your AI Toolkit: What to Use When | Visual load: Medium

**Goal:** Give learners a working mental model of how an LLM turns a prompt into an answer, so they can predict when it will vary, when it will be wrong, and how to write a prompt that gets a useful result.

**Student profile:** A beginner who has typed a few questions into ChatGPT or Gemini but has never been told what happens between pressing Enter and seeing the reply.

**Key outcome:** Each learner can rewrite a vague one-line request into a prompt with all four elements (task, context, format, constraints) and explain why the same prompt can give different answers.

| LO_ID | Learning Outcome | Segment |
|---|---|---|
| MLFOUND-001 | Compare AI, machine learning and generative AI by what each term covers | 1 |
| LLM-001 | Describe next-token prediction as the mechanism that produces an LLM response | 2 |
| LLM-003 | Describe how a tokenizer splits text into subword tokens | 3 |
| LLM-006 | Explain what a context window limits and what counts against it | 3 |
| LLM-011 | Predict how raising temperature changes the variability of an output | 2 |
| LLM-029 | Explain why a model can produce fluent text that is factually wrong | 4 |
| PROMPT-001 | State the four elements of a well-formed prompt: task, context, format and constraints | 5 |

| Block | Minutes | Running total |
|---|---|---|
| Segment 1 — AI vs ML vs GenAI | 17 | 17 |
| Segment 2 — Next-token prediction and temperature | 17 | 34 |
| Break 1 | 5 | 39 |
| Segment 3 — Tokens and the context window | 17 | 56 |
| Segment 4 — Hallucination | 17 | 73 |
| Break 2 | 5 | 78 |
| Segment 5 — The four elements of a prompt | 17 | 95 |
| Segment 6 — Common Mistakes | 10 | 105 |
| Segment 7 — Session Recap and Quiz | 15 | 120 |

---

## SEGMENT 1 — AI vs Machine Learning vs Generative AI `(17 min)`

> Instructor note: This is the first academic session after the Virtual Inaugural. Open with a 1-minute welcome; no prior content to reference.

**Hook-in** `(30 sec)`
"Show of hands in the chat: who has used ChatGPT, Claude or Gemini at least once this month? Keep your hand up if you could explain to your manager what kind of AI it actually is. That gap is what the next two hours close."

**Concept** `(4 min)`
Think of a set of nested boxes in a kitchen drawer. The biggest box is "kitchen tools", inside it is a smaller box "tools that learn your recipes by watching you cook", and inside that is the smallest box "tools that cook a brand-new dish for you". Every new-dish tool is a recipe-learning tool, and every recipe-learning tool is a kitchen tool — but not the other way round.

**Artificial Intelligence (AI) is any system that performs a task we would normally say needs human intelligence; Machine Learning (ML) is the subset of AI that learns patterns from data instead of following hand-written rules; Generative AI (GenAI) is the subset of ML that produces new content — text, images, audio or code — from those learned patterns.**

Why it matters: when a vendor says "AI-powered", knowing which box it sits in tells you whether it follows fixed rules, makes predictions, or writes new content — and therefore how it can fail.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart TB
  subgraph AI["Artificial Intelligence — any 'smart' behaviour"]
    R["Rule-based systems<br/>e.g. a chess engine with fixed rules, a tax calculator"]
    subgraph ML["Machine Learning — learns patterns from data"]
      P["Predictive ML<br/>e.g. spam filter, loan-default score"]
      subgraph GEN["Generative AI — creates new content"]
        G["LLMs (ChatGPT, Claude, Gemini)<br/>image generators"]
      end
    end
  end
```

> **Say while pointing:** "Start at the outer box and walk inward — the spam filter on the middle ring *labels* email, while ChatGPT in the centre *writes* new text."

**Implementation / Demonstration** `(6 min)`
Worked example — classify five everyday systems live. Share screen with this table blank in the right column, ask for answers in chat, then reveal.

| System | What it does | Innermost box it belongs to |
|---|---|---|
| A calculator app adding 245 + 378 | Follows fixed arithmetic rules | AI (rule-based) — no learning from data |
| Gmail moving a message to Spam | Learned from millions of labelled emails which ones are spam | Machine Learning (predicts a label) |
| Netflix "Because you watched…" row | Learned from viewing history which titles you are likely to watch | Machine Learning (predicts a ranking) |
| ChatGPT drafting a leave-request email | Produces a new paragraph that did not exist before | Generative AI |
| Gemini creating an image of "a chai stall on Mars" | Produces a new image | Generative AI |

Then run one live contrast in ChatGPT (Free plan):

Prompt typed live:
```
Write one sentence a 10-year-old would understand that explains the difference between a spam filter and ChatGPT.
```

Expected:
```
A single sentence along the lines of: "A spam filter only decides whether an email is junk or not, but ChatGPT can write a brand-new message for you." (Exact wording will differ.)
```

**Key point**
**All GenAI is ML and all ML is AI — the question to ask is "does this system label, predict, or create?"**

**Room check** `(30 sec)`
> **Ask:** "A bank app flags a card transaction as 'possibly fraud' based on your past spending. Which innermost box — AI, ML or GenAI?"
> **Answer:** Machine Learning. It learned from past data and predicts a label; it does not create new content.

**Student try** `(3 min)`
In the chat, classify these three into AI (rule-based), ML, or GenAI: (a) Google Maps estimating your arrival time from traffic history, (b) a microwave that stops after 60 seconds, (c) Claude writing a birthday poem.
Success: (a) ML, (b) AI (rule-based), (c) GenAI — all three correct.

---

## SEGMENT 2 — Next-Token Prediction and Temperature `(17 min)`

**Hook-in** `(30 sec)`
"We just put ChatGPT in the innermost box — 'creates new content'. But *how* does it create a sentence? It does not look the answer up. It plays a guessing game, one small piece at a time."

**Concept** `(4 min)`
Think of your phone keyboard's suggestion bar. You type "Running late, will be there in" and it offers "10", "5", "a". Tap one, and it suggests the next word, and so on. An LLM is that suggestion bar trained on a huge slice of the internet and books, choosing the next piece hundreds of times in a row until the answer is complete.

**Next-token prediction is the process where a large language model (LLM) repeatedly calculates the probability of every possible next token given all the text so far, picks one, appends it, and repeats until it stops.**

Why it matters: because every answer is built from probabilities, not retrieved from a database, the same prompt can give different answers and a fluent answer is not automatically a correct one.

**Temperature** is the setting that controls how adventurous that pick is. **Low temperature makes the model almost always pick the most likely token (consistent, predictable); high temperature spreads the probability out so less likely tokens get picked more often (varied, creative, riskier).**

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  A["Prompt:<br/>'The capital of France is'"] --> B["Model scores every<br/>possible next token"]
  B --> C["Paris 93.6%<br/>Lyon 4.7%<br/>a 1.7%"]
  C --> D["Pick one token<br/>(temperature decides how)"]
  D --> E["Append and repeat<br/>until done"]
  E --> B
```

> **Say while pointing:** "Follow the loop on the right — after every single token the model goes back to the scoring box, which is why long answers are hundreds of tiny decisions."

**Implementation / Demonstration** `(7 min)`
Worked example with real numbers. Suppose, for the prompt "The capital of France is", the model's raw scores (logits) for three candidate tokens are Paris = 5.0, Lyon = 2.0, "a" = 1.0. Probabilities come from dividing each score by the temperature T and normalising:

Probability of token = e^(score ÷ T) ÷ sum of e^(score ÷ T) over all tokens

| Token | T = 0.5 (low) | T = 1.0 (default) | T = 2.0 (high) |
|---|---|---|---|
| Paris | 99.7% | 93.6% | 73.6% |
| Lyon | 0.25% | 4.7% | 16.4% |
| a | 0.03% | 1.7% | 10.0% |

Walk through it: at T = 2.0, "Paris" is still most likely, but roughly 1 time in 4 the model would start with something else. That is what "more creative" really means — the less likely options get picked more often.

Live demo in ChatGPT (Free plan) — the free chat apps do not show a temperature slider, so we observe variability with **Regenerate**:

Prompt typed live:
```
Give me a tagline for a neighbourhood chai stall. One line only.
```
Click the regenerate (↻) icon twice.

Expected:
```
Three different taglines, e.g. "Every cup, a little conversation." / "Brewed fresh, served with a smile." / "Your daily dose of adda." — wording differs each time because each run samples tokens.
```

Then contrast with a factual prompt and regenerate once:
```
What is 12 × 15? Reply with just the number.
```

Expected:
```
180 — the same both times, because one token is overwhelmingly likely.
```

**Key point**
**An LLM writes by predicting the next token over and over; temperature decides whether it plays safe or takes chances on each pick.**

**Room check** `(30 sec)`
> **Ask:** "You need the same product description generated identically for 500 catalogue items. Should the developer set temperature low or high?"
> **Answer:** Low. Low temperature makes the model pick the most likely token almost every time, so outputs stay consistent.

**Student try** `(3 min)`
In ChatGPT, Claude or Gemini, type: "Suggest a name for a study group on AI. One name only." Regenerate (or re-send) twice and paste all three names in the Zoom chat.
Success: You post three names and can say in one sentence why they differ (the model samples a different next token each run).

Also worth knowing: developers using the API (not the free chat apps) can set temperature directly, usually between 0 and 1 or 0 and 2 depending on the provider.

---

## Break 1 `(5 min)`

Re-entry hook: "Before the break, the model was choosing the next *token*. I've been saying 'token' instead of 'word' on purpose — when we come back, you'll see why 'unbelievable' is not one word to an LLM."

---

## SEGMENT 3 — Tokens and the Context Window `(17 min)`

**Hook-in** `(30 sec)`
"In the temperature table, 'Paris' was one token. But what about a long word like 'unbelievable', or your name, or a Hindi sentence? The model does not see letters or words — it sees tokens."

**Concept** `(4 min)`
Imagine a Lego set. Instead of a separate mould for every possible toy, the factory makes a fixed set of common bricks, and every model is built by snapping those bricks together. A tokenizer is the LLM's brick set: common words are one brick, rarer words are snapped together from smaller pieces.

**A tokenizer splits text into tokens — whole words, pieces of words (subwords), punctuation or spaces — drawn from a fixed vocabulary, and the model reads and writes only in those tokens.**

**The context window is the maximum number of tokens the model can consider at once; it includes your current prompt, the earlier conversation it is shown, any uploaded file text, any hidden system instructions, and the reply it is writing.**

Why it matters: tokens are the unit of the model's memory and of its cost. Once a conversation outgrows the context window, the earliest parts are dropped or summarised, and the model "forgets" them.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  subgraph CW["Context window — one fixed token budget"]
    S["System instructions<br/>(hidden)"] --> H["Earlier chat turns"] --> F["Uploaded file text"] --> P["Your new prompt"] --> R["Reply being written"]
  end
```

> **Say while pointing:** "Everything inside this one box shares the same budget — a long pasted file on the left leaves less room for the reply on the far right."

**Implementation / Demonstration** `(7 min)`
Worked example 1 — subword split (illustrative; exact splits differ between tokenizers):

| Text | Possible token split | Tokens |
|---|---|---|
| `cat` | `cat` | 1 |
| `unbelievable` | `un` · `believ` · `able` | 3 |
| `Tokenization rocks!` | `Token` · `ization` · ` rocks` · `!` | 4 |

Point out: the leading space is often part of the token (" rocks"), and punctuation is its own token.

Worked example 2 — budgeting a context window. A common rule of thumb for English is about 4 characters ≈ 1 token, or about 100 tokens ≈ 75 words.

| Item in the conversation | Words | Approx. tokens (words × 1.33) |
|---|---|---|
| A 6-page policy PDF pasted in | 3,000 | 4,000 |
| Ten earlier chat turns | 1,500 | 2,000 |
| Your new question | 30 | 40 |
| The reply you want | 600 | 800 |
| **Total that must fit in the window** | **5,130** | **6,840** |

Live demo in Claude (Free plan) — show forgetting in a long chat:
1. Message 1: `My project code name is BLUE HERON. Just reply "Noted."`
2. Paste a long article (or say: "imagine 50 more long messages here").
3. Ask: `What was my project code name?`

Expected:
```
In a short chat: "Your project code name is BLUE HERON." In a very long chat that exceeds the window, the model may say it doesn't know or guess wrongly — the first message has fallen out of its context.
```

**Key point**
**The model sees tokens, not words, and everything — your prompt, the chat history, files and its own reply — must fit inside one context window.**

**Room check** `(30 sec)`
> **Ask:** "You paste a 40-page report and ask for a 2-page summary. Name two things that count against the context window besides the report itself."
> **Answer:** Any two of: your question/prompt, the earlier conversation, hidden system instructions, and the summary the model writes.

**Student try** `(3 min)`
Estimate the tokens for: a 750-word email you paste in plus a 75-word reply. Post the number in chat.
Success: About 1,100 tokens (750 + 75 = 825 words × 1.33 ≈ 1,100). Anything between 1,000 and 1,200 is correct.

---

## SEGMENT 4 — Hallucination: Fluent but Wrong `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 2 the model picked 'Paris' because it was the most *likely* next token — not because it checked an atlas. Hold on to that word 'likely'. Likely and true are not the same thing."

**Concept** `(4 min)`
Picture a confident new employee who has read thousands of company emails but never seen the actual sales numbers. Ask them "What were last quarter's sales?" and instead of saying "I don't know", they produce a polished, believable figure in the right format — because that is what an answer to that question usually looks like.

**A hallucination is output from a generative model that is fluent and confident but factually incorrect, unsupported, or made up — such as invented statistics, fake citations, or non-existent people.**

Why it matters: the model optimises for text that *sounds* right given the patterns it learned, not for verified truth, so a polished tone is no evidence of accuracy — you must check facts, numbers, names and sources before using them.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  Q["Question about a rare<br/>or unknown fact"] --> M["Model predicts the most<br/>plausible-sounding tokens"]
  M --> A1["Matches the real world<br/>→ correct answer"]
  M --> A2["Plausible pattern, no real fact behind it<br/>→ hallucination"]
```

> **Say while pointing:** "Both arrows leave the same middle box — the model uses the identical process whether the answer turns out right or wrong, which is why you can't tell from the tone."

**Implementation / Demonstration** `(7 min)`
Live demo in Gemini (Free plan) or ChatGPT (Free plan). Use a request that invites invented detail:

Prompt typed live:
```
List 3 peer-reviewed research papers, with authors, year and journal, about the effect of masala chai on exam performance in Indian college students.
```

Expected:
```
Either (a) three neatly formatted citations with author names, years and journal titles — which, when you search for them, do not exist or do not match; or (b) a newer model may say it cannot find such papers and suggest related real research. Either outcome is the teaching moment.
```

Verify live: copy one title into a normal Google search (or Google Scholar) and show that it returns no matching paper.

Then show the fix — give the model permission to say "I don't know":
```
Same question, but only list papers you are confident exist. If you are not sure any exist, say "I could not find verified papers" instead of guessing.
```

Expected:
```
A response that hedges or states it cannot verify such papers, often suggesting search terms or related real topics instead.
```

Three common hallucination triggers to name aloud: very specific facts on niche topics, citations and URLs, and recent events after the model's training data.

**Key point**
**A confident, well-formatted answer is not evidence it is true — always verify facts, numbers, names and sources from the model.**

**Room check** `(30 sec)`
> **Ask:** "Why can an LLM produce a fake citation that looks perfectly formatted?"
> **Answer:** Because it predicts likely-looking tokens from patterns it has seen (author, year, journal format) — it is not looking the citation up in a database, so it can produce the pattern without a real paper behind it.

**Student try** `(3 min)`
Ask any of the three tools: "Who won the Best Chai Stall award in Pune in 2019?" Paste the first line of its answer in chat and label it VERIFIED, HEDGED or LIKELY HALLUCINATED.
Success: You label it correctly — a specific named winner with no source is LIKELY HALLUCINATED; "I don't have information on that" is HEDGED.

---

## Break 2 `(5 min)`

Re-entry hook: "We now know the model guesses token by token, has a limited window, and can be confidently wrong. The single biggest lever *you* control is what you type. After the break: the four ingredients of a prompt that gets a useful answer."

---

## SEGMENT 5 — The Four Elements of a Well-Formed Prompt `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 4, adding one sentence — 'if you're not sure, say so' — changed the answer. That sentence was a *constraint*. Today's last idea: every strong prompt has four parts, and constraints are just one of them."

**Concept** `(4 min)`
Think of briefing a new intern on their first day. "Write something about our product" gets you a random essay. "Write a 100-word LinkedIn post (task) announcing our new budget plan for small shops in Pune (context) as three short paragraphs with one emoji (format), and don't mention competitors or prices (constraints)" gets you something you can actually post.

**A well-formed prompt states four elements: the Task (what to do), the Context (background, audience and purpose), the Format (the shape of the output) and the Constraints (limits and rules the answer must respect).**

Why it matters: the model only knows what is inside its context window — every missing element is a gap it fills with a generic guess.

| Element | Question it answers | Example phrase |
|---|---|---|
| Task | What should the model do? | "Write an email…" |
| Context | Who, why, what background? | "…to my team of 6 analysts who missed Friday's review…" |
| Format | What shape should the output take? | "…as 3 bullet points plus a one-line subject…" |
| Constraints | What limits apply? | "…under 120 words, polite tone, no blame." |

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  T["Task"] --> P["Well-formed prompt"]
  C["Context"] --> P
  F["Format"] --> P
  K["Constraints"] --> P
  P --> O["Focused, usable output"]
```

> **Say while pointing:** "Four arrows feed the middle box — cover one of them with your hand and that's the part the model will fill in with a guess."

**Implementation / Demonstration** `(7 min)`
Side-by-side live demo in Claude (Free plan).

Vague prompt:
```
Write about healthy eating.
```

Expected:
```
A generic multi-paragraph essay on balanced diets, fruits and vegetables, hydration — usable by nobody in particular.
```

Four-element prompt:
```
Task: Write a WhatsApp message encouraging healthier lunches.
Context: It's for my office team of 15 people in Bengaluru who mostly order fried food on weekdays. I'm the team lead, and I want it to feel friendly, not preachy.
Format: 4 short lines, then one question to start a discussion.
Constraints: Under 60 words. No medical claims. No more than one emoji.
```

Expected:
```
A short, friendly 4-line WhatsApp message referencing the team's weekday ordering habit, ending with a question such as "Who's up for a Wednesday dal-and-salad lunch?" — under 60 words with at most one emoji. (Exact wording varies.)
```

Ask learners: "Which element changed the output most?" (Usually context — the model now knows the audience.)

**Key point**
**Task, Context, Format, Constraints — if any one is missing, the model fills the gap with a generic guess.**

**Room check** `(30 sec)`
> **Ask:** "In the prompt 'Summarise this report in 5 bullet points under 100 words', which element is missing?"
> **Answer:** Context — there is no information about who the summary is for or why (e.g. "for our CFO deciding on next year's budget").

**Student try** `(3 min)`
Rewrite "Help me plan a trip" into a four-element prompt, run it in any tool, and paste your prompt (not the output) in chat with each element labelled.
Success: Your prompt has a labelled Task, Context (e.g. who is travelling, budget, dates), Format (e.g. day-by-day table) and Constraint (e.g. under ₹20,000), and the tool's output follows the format you asked for.

---

## SEGMENT 6 — Common Mistakes `(10 min)`

### Mistake 1: Treating "AI", "ML" and "GenAI" as the same thing

**Wrong:** "Our spam filter is generative AI."
**Right:** "Our spam filter is machine learning — it predicts a label. ChatGPT is generative AI — it creates new content."
**Why it matters:** Mislabelling a tool leads to wrong expectations about what it can do and how it fails.

### Mistake 2: Assuming the model "looks up" its answer

**Wrong:** "ChatGPT gave me this statistic, so it must be from a reliable database."
**Right:** "ChatGPT predicted plausible tokens; I need to check this statistic against a trusted source."
**Why it matters:** Treating predictions as lookups is how fake statistics end up in reports.

### Mistake 3: Expecting identical answers every time (live room check)

> **Ask:** "A colleague complains: 'I sent the exact same prompt twice and got different answers — the tool is broken.' What do you tell them?"
> **Answer:** It's not broken. The model samples each next token with some randomness (temperature), so wording varies between runs. For consistency, give more specific format and constraints, or (via API) lower the temperature.

### Mistake 4: Forgetting the context window in long chats

**Wrong:** Giving key instructions in message 1 of a 60-message chat and expecting them to still be followed.
**Right:** Restate key instructions in the current prompt, or start a fresh chat with a summary of what matters.
**Why it matters:** Early instructions can drop out of the context window, so the model stops following them.

### Mistake 5: Trusting a confident tone

**Wrong:** "It gave three citations with page numbers, so they're real."
**Right:** "I searched each citation; one doesn't exist, so I removed it."
**Why it matters:** Hallucinations are fluent by nature — tone tells you nothing about accuracy.

### Mistake 6: One-line prompts with only a task

**Wrong:** `Write a report.`
**Right:** `Write a 1-page report (task) for our regional manager reviewing Q3 delivery delays in Chennai (context), with a summary, 3 causes and 3 actions as headings (format), under 400 words and without naming individual staff (constraints).`
**Why it matters:** Missing elements get filled by generic guesses, producing output you have to rewrite.

---

## SEGMENT 7 — Session Recap `(15 min)`

| Learning Outcome | What to Remember |
|---|---|
| Compare AI, machine learning and generative AI by what each term covers | AI is the outer box, ML learns from data and predicts, GenAI is the part of ML that creates new content. |
| Describe next-token prediction as the mechanism that produces an LLM response | An LLM builds every answer by scoring possible next tokens, picking one, appending it, and repeating. |
| Describe how a tokenizer splits text into subword tokens | Common words are single tokens; rarer words are split into smaller subword pieces from a fixed vocabulary. |
| Explain what a context window limits and what counts against it | It caps the tokens the model can consider at once — prompt, chat history, files, hidden instructions and the reply all count. |
| Predict how raising temperature changes the variability of an output | Higher temperature spreads probability to less likely tokens, so outputs become more varied and less predictable. |
| Explain why a model can produce fluent text that is factually wrong | It predicts plausible text from patterns, not verified facts, so it can sound right while being wrong. |
| State the four elements of a well-formed prompt | Task, Context, Format, Constraints. |

**10-Question Recap Quiz** (run as a Zoom poll or rapid cold-call; answers in the Appendix Answer Key)

1. A navigation app predicts your arrival time from past traffic. AI (rule-based), ML or GenAI?
2. What does an LLM produce at each step of generating a reply?
3. True or false: a higher temperature makes the most likely token even more likely.
4. You need the same answer every time for an automated report. Low or high temperature?
5. Roughly how many tokens is a 300-word English paragraph?
6. Name three things that count against the context window.
7. Why might a chatbot "forget" an instruction from the start of a very long chat?
8. Give one type of content that is especially prone to hallucination.
9. Name the four elements of a well-formed prompt.
10. "Make a table of 5 Indian startups" — which two elements are most clearly missing?

**Path forward:**
**Your AI Toolkit: What to Use When** — Today you learned how every LLM works underneath. Next session we put ChatGPT, Claude and Gemini side by side on the same task, sort AI tools by job type, and learn to catch hallucinations by checking answers against trusted sources — plus what you should never paste into a public chatbot.

---

## SECTION 11: Instructor Companion Appendix

### Instructor Notes
- Keep the session tool-agnostic: rotate demos across ChatGPT, Claude and Gemini so learners see that the concepts apply to all three.
- Live outputs will not match the "Expected" text word for word. Narrate the *pattern* (variation, hedging, format followed), not the exact wording.
- If a hallucination demo "fails" because the model correctly refuses, celebrate it: show the hedge, then explain that older or smaller models, and more obscure topics, still produce fabricated citations.
- Common Q: "Does the model learn from my chats?" Answer: the model's knowledge is fixed at training time; some providers may use conversations to improve future models depending on your settings — this is covered in Session 1.2 under what never to share.
- Common Q: "Is a token a word?" Answer: sometimes; roughly 100 tokens ≈ 75 English words, and other languages often use more tokens per word.

### Materials Checklist
- [ ] Logged-in free accounts on ChatGPT, Claude and Gemini in three browser tabs
- [ ] AI/ML/GenAI classification table prepared with the answer column hidden
- [ ] Temperature probability table on a slide
- [ ] A long article ready to paste for the context-window demo
- [ ] Zoom polls set up for the 10-question quiz

### Timing Contingencies
- If running short: cut the second (factual) regenerate demo in Segment 2 and the token-budget table in Segment 3 (keep the subword example).
- If ahead: in Segment 5, have two volunteers share screen and improve their trip prompt live with class suggestions.

### Answer Key
- Segment 1 student try: (a) ML, (b) AI rule-based, (c) GenAI.
- Segment 3 student try: ≈1,100 tokens.
- Quiz: 1. ML. 2. One next token (chosen from a probability distribution). 3. False — higher temperature spreads probability out, making the top token *less* dominant. 4. Low. 5. About 400 tokens (300 × 1.33). 6. Any three of: prompt, earlier chat turns, uploaded file text, hidden system instructions, the reply. 7. The early message has fallen outside the context window. 8. Any of: citations/URLs, niche specific facts, statistics, recent events. 9. Task, Context, Format, Constraints. 10. Context (what the table is for / which kind of startups) and Constraints (e.g. founded after 2015, only fintech); format is partly given ("table").

### Glossary
| Term | Meaning |
|---|---|
| Artificial Intelligence (AI) | Any system that performs a task normally thought to need human intelligence |
| Machine Learning (ML) | AI that learns patterns from data instead of hand-written rules |
| Generative AI (GenAI) | ML that creates new content such as text, images or code |
| Large Language Model (LLM) | A generative model trained on huge amounts of text to predict the next token |
| Token | The unit of text a model reads and writes — a word, part of a word, or punctuation |
| Tokenizer | The component that splits text into tokens from a fixed vocabulary |
| Context window | The maximum number of tokens a model can consider at once |
| Temperature | A setting controlling how random the next-token choice is |
| Hallucination | Fluent, confident output that is incorrect or made up |
| Prompt | The instruction and information you give the model |
