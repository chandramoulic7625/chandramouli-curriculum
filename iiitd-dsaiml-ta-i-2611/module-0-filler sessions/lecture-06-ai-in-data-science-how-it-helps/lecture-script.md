# Instructor Reference: Session 3.2 — AI in Data Science: How It Helps

Duration: 85 min teaching + 2 × 5-min breaks + 25 min final block (Common Mistakes 10 + Recap 15) = 120 min
Domain: Conceptual + instructor demo | Tools: An AI chatbot (ChatGPT, Gemini or Claude — instructor only), Google Sheets | Prior: How a Data Scientist Approaches a Problem Statement | Next: Tutorial Session 3, then How AI and LLMs Work with Prompts (Module 1) | Visual load: Medium

**Goal:** Show beginners where AI fits into the data science pipeline, explain machine learning as learning patterns from past data, walk through three real business uses, and build the habit that a human always checks AI output — demonstrated live with a chatbot on a small dataset.

**Student profile:** A learner who has used a chatbot casually, may believe AI is either magic or dangerous, and has just learned the pipeline and how to plan a problem.

**Key outcome:** Learners can say what AI can help with at each pipeline stage, what machine learning does, and three concrete reasons to verify AI output.

| Learning Outcome | Segment |
|---|---|
| Describe where AI assists at each stage of the pipeline | 1 |
| Explain machine learning as learning patterns from past data to make predictions | 2 |
| Identify data science tasks an AI assistant can help with | 3, 5 |
| Describe how AI is used in fraud detection, forecasting and customer segmentation | 4 |
| Identify the risks of relying on AI output without checking it | 5 |

| Block | Minutes | Running total |
|---|---|---|
| Segment 1 — Where AI fits in the data science pipeline | 17 | 17 |
| Segment 2 — Machine learning: learning patterns from past data | 17 | 34 |
| Break 1 | 5 | 39 |
| Segment 3 — AI assistants for data work | 17 | 56 |
| Segment 4 — Real examples: fraud, forecasting, segmentation | 17 | 73 |
| Break 2 | 5 | 78 |
| Segment 5 — Limits of AI and the live chatbot demo | 17 | 95 |
| Segment 6 — Common Mistakes | 10 | 105 |
| Segment 7 — Session Recap and Quiz | 15 | 120 |

Running example: **Sharma General Store** (from Session 2.2) and its owner, who has just started asking an AI chatbot about her sales.

Demo dataset (used in Segments 3 and 5) — Sharma General Store, one week of sales:

| Day | Sales (₹) |
|---|---|
| Mon | 9,200 |
| Tue | 8,700 |
| Wed | 9,100 |
| Thu | 9,600 |
| Fri | 12,400 |
| Sat | 15,800 |
| Sun | 14,300 |

---

## SEGMENT 1 — Where AI Fits in the Data Science Pipeline `(17 min)`

**Hook-in** `(30 sec)`
"Last session you planned FreshCart's project yourself — goal, questions, data, plan. Could an AI chatbot have done it for you? Some of it, yes. All of it? Let's find out where it helps and where it doesn't."

**Concept** `(4 min)`
A smart kitchen assistant can chop, suggest recipes and set timers — but the cook still decides the menu, tastes the food and serves it. AI is that assistant in data science.

**Artificial intelligence (AI) here means computer systems that perform tasks that normally need human judgement — understanding text, spotting patterns, making predictions or writing content. In data science, AI assists at every pipeline stage, but a human still sets the goal and checks the result.**

| Pipeline stage | How AI can assist | Sharma Store example |
|---|---|---|
| Collect | Suggest data sources; draft survey questions | "Draft 5 questions for a customer feedback form" |
| Clean | Spot odd values; suggest fixes | "Sunday shows ₹1,43,000 — likely an extra zero?" |
| Explore | Summarise data; suggest charts and questions | "Weekend sales are much higher than weekdays" |
| Model | Find patterns; predict (machine learning) | Predict next Saturday's sales |
| Communicate | Draft summaries and slides | "Write a 3-line summary for the owner" |

Why it matters: AI can make each stage faster, but the decisions — what to ask, what to trust, what to do — stay with you.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  C["Collect"] --> CL["Clean"] --> E["Explore"] --> M["Model"] --> CO["Communicate"]
  AI["AI assistant"] -.-> C
  AI -.-> CL
  AI -.-> E
  AI -.-> M
  AI -.-> CO
  H["Human:<br/>sets goal, checks output"] ==> CO
```

> **Say while pointing:** "Dotted arrows show AI helping at every stage; the thick arrow shows the human, who owns the goal and signs off the final result."

**Implementation / Demonstration** `(7 min)`
Worked example — sort 6 tasks into "AI can help a lot" vs "Human must own it":

| Task | AI can help a lot | Human must own it |
|---|---|---|
| Draft feedback-form questions | ✓ | |
| Decide the business goal for the project | | ✓ |
| Suggest which columns have missing values | ✓ | |
| Decide whether a ₹1,43,000 Sunday is an error or a real festival sale | | ✓ (needs context) |
| Write a first draft of a summary | ✓ | |
| Approve the final recommendation to the owner | | ✓ |

Expected:
```
3 tasks where AI helps a lot (drafting questions, spotting missing values, drafting a summary);
3 the human must own (the goal, judging a suspicious value with context, final approval).
```

**Key point**
**AI can assist at every stage of the pipeline, but the human sets the goal, supplies the context and approves the result.**

**Room check** `(30 sec)`
> **Ask:** "Which pipeline stage is it when an AI drafts a 3-line summary for the shop owner?"
> **Answer:** Communicate.

**Student try** `(3 min)`
Take your ShopKart breakdown from last session. Name one step where an AI assistant could help, and one where it shouldn't decide on its own. Post both.
Success: Two clear lines, the second explaining why a human is needed (e.g. "needs business context").

---

## SEGMENT 2 — Machine Learning: Learning Patterns from Past Data `(17 min)`

**Hook-in** `(30 sec)`
"In Session 2.1, the demo found 'about 4.7 extra minutes per km' from 8 orders. That was a tiny version of machine learning. Let's name what happened."

**Concept** `(5 min)`
A new shop assistant who has watched the shop for a few months starts to guess: "It's Saturday and a festival week — we'll need double the milk." Nobody gave them a rule; they learned it from what they'd seen.

**Machine learning (ML) is a way for a program to learn patterns from past data — examples with known answers — and use those patterns to make predictions on new data.** It has two phases:
- **Learning (training):** the program studies many past examples (e.g. past Saturdays and their sales).
- **Predicting:** it applies the learned pattern to a new case (next Saturday).

Concept only today — no code, no maths beyond averages.

Why it matters: most "AI" in business — fraud alerts, demand forecasts, recommendations — is machine learning underneath.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  P["Past data<br/>(examples + known answers)"] --> L["LEARN<br/>find the pattern"]
  L --> PT["Pattern<br/>('Saturdays ≈ ₹15,500')"]
  N["New case<br/>(next Saturday)"] --> PR["PREDICT"]
  PT --> PR
  PR --> O["Prediction<br/>≈ ₹15,500"]
```

> **Say while pointing:** "Top row is learning from the past; bottom row is using that pattern on something new — the pattern in the middle connects them."

**Implementation / Demonstration** `(6 min)`
Worked example — "learn" by hand like a very simple ML model:

1. Past data: Sharma Store's last 4 Saturdays: ₹14,900, ₹15,200, ₹15,800, ₹16,100.
2. Learn a pattern: the average Saturday.
3. Predict next Saturday.
4. Spot a second pattern: weekday average vs weekend, from the demo week.

Expected:
```
Average of last 4 Saturdays = (14,900 + 15,200 + 15,800 + 16,100) ÷ 4 = 62,000 ÷ 4 = ₹15,500 → prediction for next Saturday.
Demo week: weekday (Mon–Fri) average = 49,000 ÷ 5 = ₹9,800; Sat ₹15,800 and Sun ₹14,300.
Pattern: weekends sell clearly more than weekdays.
Note: Saturdays are also rising each week — a smarter model could capture that trend too.
```

**Key point**
**Machine learning learns a pattern from past examples and uses it to predict new cases — the better and more relevant the past data, the better the prediction.**

**Room check** `(30 sec)`
> **Ask:** "If a festival falls next Saturday but none of the last 4 Saturdays had one, will our simple 'average Saturday' model predict well?"
> **Answer:** Probably not — it only learned from normal Saturdays; it has never seen a festival, so it will likely under-predict.

**Student try** `(3 min)`
A food stall sold 120, 135, 150 and 145 plates on the last 4 Sundays. Use the average as a simple model to predict next Sunday. Post your answer and one thing the model ignores.
Success: (120 + 135 + 150 + 145) ÷ 4 = 137.5, about 138 plates; e.g. "It ignores weather / festivals / price changes."

---

## Break 1 `(5 min)`

Re-entry hook: "That was machine learning — patterns for prediction. After the break: a different kind of AI you can use today — chatbot assistants — and the data jobs they're surprisingly good at."

---

## SEGMENT 3 — AI Assistants for Data Work `(17 min)`

**Hook-in** `(30 sec)`
"The store owner pastes her week of sales into a chatbot and types 'What do you see?'. What can it realistically do for her?"

**Concept** `(4 min)`
A knowledgeable friend on the phone: you read out your numbers, they explain what they notice, suggest what to check, and help you write it up. They can't see your shop, and they sometimes mishear.

**An AI assistant (chatbot) is a tool you talk to in plain language that can explain data, suggest cleaning steps, write and explain code, and summarise findings — based on what you give it and patterns it learned from large amounts of text.**

| Task | Example prompt |
|---|---|
| Explain data | "Here's my weekly sales table. What patterns do you notice?" |
| Suggest cleaning steps | "Which values look like errors, and what should I check?" |
| Write code | "Write Google Sheets formulas for the weekly total and average." |
| Explain code | "Explain this formula in simple words: =AVERAGE(B2:B8)" |
| Summarise findings | "Write a 3-line summary of these sales for a shop owner." |

Why it matters: these tasks used to need an expert; now a beginner can get a useful first draft in seconds — if they check it.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  Y["You:<br/>data + clear question"] --> A["AI assistant"]
  A --> D["Draft answer"]
  D --> C{"You check it"}
  C -- "Correct" --> U["Use it"]
  C -- "Wrong / unsure" --> F["Fix or ask again"]
```

> **Say while pointing:** "The AI gives you a draft in the middle, but nothing gets used until it passes your check at the diamond."

**Implementation / Demonstration** `(7 min)`
Worked example — write prompts with the class and predict what a correct answer must contain (the live run happens in Segment 5). Compute the true facts by hand first, so we can check the AI later:

| Fact | Hand calculation |
|---|---|
| Week total | 9,200 + 8,700 + 9,100 + 9,600 + 12,400 + 15,800 + 14,300 |
| Daily average | Total ÷ 7 |
| Best and worst day | Largest and smallest values |
| Weekend share of total | (15,800 + 14,300) ÷ total × 100 |
| Saturday vs Monday | (15,800 − 9,200) ÷ 9,200 × 100 |

Expected:
```
Total = ₹79,100; daily average = 79,100 ÷ 7 = ₹11,300.
Best day Saturday (₹15,800); worst day Tuesday (₹8,700).
Weekend share = 30,100 ÷ 79,100 × 100 ≈ 38.1%.
Saturday is (15,800 − 9,200) ÷ 9,200 × 100 ≈ 71.7% higher than Monday.
In Sheets: =SUM(B2:B8) → 79100; =AVERAGE(B2:B8) → 11300.
```

**Key point**
**AI assistants can explain data, suggest cleaning steps, write and explain code and summarise findings — work out the key facts yourself so you can check them.**

**Room check** `(30 sec)`
> **Ask:** "Which prompt is better: 'Analyse this' or 'Here are 7 days of sales in rupees. Which days are highest, and what might explain it?'"
> **Answer:** The second — it gives context (units, period) and a clear question.

**Student try** `(3 min)`
Write one clear prompt you would give an AI assistant to help with your ShopKart complaints problem. Post it.
Success: Your prompt states the data or context, and asks one specific question (e.g. "Here are monthly complaint counts by category; which category grew most?").

---

## SEGMENT 4 — Real Examples: Fraud Detection, Forecasting and Customer Segmentation `(17 min)`

**Hook-in** `(30 sec)`
"Every one of you has met these three AI systems this month — probably without noticing. Let's unmask them."

**Concept** `(4 min)`
A watchful bank manager who knows every customer's habits would notice an odd transaction, plan cash for paydays, and group customers by how they bank. AI does those three jobs at the scale of crores of customers.

| Use | What AI does | Data it learns from | Business result |
|---|---|---|---|
| **Fraud detection** | Flags transactions that don't match a customer's usual pattern | Past transactions, labelled fraud or genuine | Blocks or verifies suspicious payments |
| **Sales forecasting** | Predicts future sales | Past sales, dates, festivals, prices, weather | Right stock, fewer shortages and less waste |
| **Customer segmentation** | Groups customers with similar behaviour | Purchase amount, frequency, recency, categories | Targeted offers for each group |

**Fraud detection spots unusual transactions; forecasting predicts future values; segmentation groups similar customers — all by learning patterns from past data.**

Why it matters: these three appear in almost every industry, and you'll meet each again later in the programme.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart TB
  PD["Past data"] --> F["Fraud detection<br/>'Is this unusual?'"]
  PD --> FC["Forecasting<br/>'What comes next?'"]
  PD --> S["Segmentation<br/>'Who is similar?'"]
```

> **Say while pointing:** "Same starting point at the top — past data — but three different questions below, and each question is a different AI job."

**Implementation / Demonstration** `(7 min)`
Worked example — one mini-case per use:

1. **Fraud:** Ananya's last 6 card payments were ₹450, ₹1,200, ₹800, ₹650, ₹1,500 and ₹900, all in Pune. A new payment of ₹38,000 appears at 2:40 am in another country.
2. **Forecasting:** Sharma Store's average Saturday is ₹15,500 (Segment 2). Diwali week is next — a forecasting model adds festival history and predicts much higher sales, so the owner stocks more.
3. **Segmentation:** a supermarket's customers fall into groups like "weekly big-basket families", "daily small top-ups" and "festival-only shoppers"; each gets a different offer.

Expected:
```
Fraud: usual average = (450 + 1,200 + 800 + 650 + 1,500 + 900) ÷ 6 = 5,500 ÷ 6 ≈ ₹917.
₹38,000 ÷ 917 ≈ 41 times her usual payment, at an odd hour, in a new country → flagged for verification.
Forecasting: base ₹15,500 per Saturday, adjusted upward for the festival.
Segmentation: 3 named groups → 3 different offers.
```

**Key point**
**Fraud detection asks "is this unusual?", forecasting asks "what comes next?", segmentation asks "who is similar?" — each learns from past data.**

**Room check** `(30 sec)`
> **Ask:** "A streaming app shows 'Because you watched…' suggestions to people with similar viewing habits. Which of the three uses is closest?"
> **Answer:** Segmentation (grouping similar customers) — recommendations build on the same idea.

**Student try** `(3 min)`
For each use — fraud, forecasting, segmentation — name one company or app in India you think uses it, and how. Post three lines.
Success: Three plausible examples, e.g. "Bank SMS asking to confirm a payment — fraud"; "Grocery app stocking extra before Diwali — forecasting"; "Fashion app sending different offers to different shoppers — segmentation".

---

## Break 2 `(5 min)`

Re-entry hook: "Everything so far makes AI sound brilliant. After the break we put a chatbot to work live on the store's data — and catch where it can go wrong."

---

## SEGMENT 5 — Limits of AI, and the Live Chatbot Demo `(17 min)`

**Hook-in** `(30 sec)`
"An AI flagged Ananya's ₹38,000 payment. What if it had flagged a genuine payment of yours — your college fee, say — and blocked it on deadline day? AI is helpful, not infallible."

**Concept** `(4 min)`
A GPS that confidently says "Turn right" into a road that's closed. It's usually right, so people stop checking — and that's exactly when it causes trouble.

**AI has three main limits:**
- **Wrong answers:** chatbots can state incorrect facts or numbers confidently (often called "hallucinations").
- **Bias:** if past data is unfair or unbalanced, the AI learns and repeats that unfairness.
- **Data privacy:** anything pasted into a public chatbot may be stored or used by the provider; customer names, phone numbers or account details should never be pasted.

**Therefore, a human must check AI output** — numbers against hand calculations, claims against the data, and decisions against business context.

Why it matters: when an AI-assisted analysis is wrong, it's the human who signed it off who answers for it.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  AI["AI output"] --> R1["Wrong answers?<br/>check numbers"]
  AI --> R2["Bias?<br/>check who it affects"]
  AI --> R3["Privacy?<br/>check what was shared"]
  R1 --> OK["Human approves"]
  R2 --> OK
  R3 --> OK
```

> **Say while pointing:** "Every AI output passes three checks in the middle before a human approves it on the right."

**Implementation / Demonstration** `(8 min)`
> Instructor note: Live demo with any chatbot (ChatGPT, Gemini or Claude). Learners watch. Use only the invented store data — never real customer data. Chatbot answers vary each time, so check them live against the hand-calculated facts from Segment 3.

Paste the 7-day sales table and run these prompts one at a time:

1. "Here is one week of sales for a small grocery store, in rupees. Explain what you see in simple words."
2. "Suggest 3 questions I should explore next."
3. "What is the total for the week and the daily average?"
4. "Write a 3-line summary for the shop owner."

After each answer, check it with the class against the Segment 3 facts. If the chatbot's numbers are all correct, ask a follow-up that invites an error, e.g. "What percentage of the week's sales came on Friday, Saturday and Sunday together?" — then verify by hand.

Expected:
```
Prompt 1 should mention: weekend (Sat/Sun) sales clearly higher; Friday rising; weekdays around ₹9,000–9,600.
Prompt 2 should suggest questions like: why weekends are higher, which products drive weekend sales, how this compares with other weeks.
Prompt 3 must match: total ₹79,100; daily average ₹11,300 — mark any mismatch as an AI error.
Follow-up check: (12,400 + 15,800 + 14,300) ÷ 79,100 × 100 = 42,500 ÷ 79,100 × 100 ≈ 53.7%.
Prompt 4: a readable draft; the instructor edits at least one line before it would be "sent".
```

**Key point**
**AI can be wrong, biased and leak private data — always check its numbers, its fairness and what you shared before you use its output.**

**Room check** `(30 sec)`
> **Ask:** "The store owner wants to paste her customers' names and phone numbers into a free chatbot to 'find her best customers'. What do you advise?"
> **Answer:** Don't — that's private data. Remove names and numbers (use customer IDs) or use an approved, private tool.

**Student try** `(3 min)`
A chatbot tells you: "Your store's weekly total is ₹81,100, with an average of ₹11,586 a day." Using the table, check both numbers and post your verdict.
Success: "Wrong — the total is ₹79,100 and the average ₹11,300. The AI's ₹81,100 is ₹2,000 too high (and 81,100 ÷ 7 ≈ 11,586, so it averaged its own wrong total)."

---

## SEGMENT 6 — Common Mistakes `(10 min)`

### Mistake 1: Trusting AI numbers without checking

**Wrong:** Copying a chatbot's total straight into a report.
**Right:** Recalculate key numbers by hand or with `=SUM()` in Sheets.
**Why it matters:** Chatbots can make arithmetic errors confidently.

### Mistake 2: Pasting private data into a public chatbot

**Wrong:** Uploading a customer list with names and phone numbers.
**Right:** Remove personal details first, or use an approved tool.
**Why it matters:** It can break privacy rules and customer trust.

### Mistake 3: Thinking AI understands the business (live room check)

> **Ask:** "A chatbot says 'Sunday ₹1,43,000 is an outlier — delete it.' It was actually Diwali. What went wrong?"
> **Answer:** The AI lacked business context; the human should have checked before deleting a real festival sale.

### Mistake 4: Ignoring bias

**Wrong:** Using a loan-approval model trained mostly on one city's applicants for the whole country.
**Right:** Check whether past data fairly represents everyone the model will affect.
**Why it matters:** The model repeats the unfairness in its training data.

### Mistake 5: Vague prompts

**Wrong:** "Analyse this."
**Right:** "Here are 7 days of sales in rupees; which days are highest, and what might explain it?"
**Why it matters:** Clear context and a clear question give far better answers.

### Mistake 6: Thinking ML predictions are certain

**Wrong:** "The model says ₹15,500, so we'll sell exactly ₹15,500."
**Right:** "About ₹15,500 — and it can't foresee events it has never seen."
**Why it matters:** Predictions are estimates based on the past.

---

## SEGMENT 7 — Session Recap `(15 min)`

| Learning Outcome | What to Remember |
|---|---|
| Describe where AI assists in the pipeline | Every stage — but humans set goals and approve results. |
| Explain machine learning | Learn patterns from past examples → predict new cases. |
| Identify AI assistant tasks | Explain data, suggest cleaning, write/explain code, summarise. |
| Describe fraud, forecasting, segmentation | Unusual? What next? Who is similar? |
| Identify risks of unchecked AI | Wrong answers, bias, privacy — a human always checks. |

**10-Question Recap Quiz** (Zoom poll or cold-call; answers in Appendix)

1. Name one way AI can help at the clean stage.
2. Who should set the business goal — AI or the human?
3. Define machine learning in one sentence.
4. What are the two phases of machine learning?
5. The average of the last 4 Saturdays was ₹15,500. What does a simple model predict for next Saturday?
6. Which AI use answers "Is this transaction unusual?"
7. Which AI use groups customers with similar behaviour?
8. Name the three main limits of AI covered today.
9. What should you remove before pasting data into a public chatbot?
10. The week's true total is ₹79,100. A chatbot says ₹81,100. What do you do?

**Path forward:**
**Tutorial Session 3**, then **How AI and LLMs Work with Prompts** (Module 1, Academic Session 1) — Today you saw what AI can do for data work and why it must be checked. The first session of the main programme goes inside the chatbot itself: how large language models work, and how to write prompts that get reliable, useful answers.

---

## SECTION 11: Instructor Companion Appendix

### Instructor Notes
- Use only the invented store data in the live demo; say aloud why you aren't using real customer data.
- Chatbot answers vary between runs and tools. The Expected block lists what to *check for*, not exact wording. If the chatbot is fully correct, use the follow-up prompt to show checking anyway.
- Stay balanced: neither "AI will replace you" nor "AI is useless". The message is "AI is a fast assistant you supervise."
- Common Q: "Which chatbot is best?" Any mainstream one works for this; the checking habit matters more than the tool.
- Common Q: "Will AI do data science for me?" It speeds up parts of every stage; understanding the problem, judging the data and owning the decision stay with you.

### Materials Checklist
- [ ] Chatbot open and signed in (instructor account), with the 7-day table ready to paste
- [ ] Google Sheet with the same table and `=SUM(B2:B8)` and `=AVERAGE(B2:B8)` ready
- [ ] Slides for the pipeline table and the three use cases
- [ ] Zoom poll for the 10-question quiz

### Timing Contingencies
- If running short: in Segment 5, run prompts 1 and 3 only.
- If ahead: ask the chatbot to write the Sheets formulas for total and average, paste them into Sheets, and confirm they give 79,100 and 11,300.

### Answer Key
- Room checks: S1 communicate; S2 probably not — never seen a festival; S3 the specific prompt; S4 segmentation; S5 don't paste private data.
- Quiz: 1. Spot odd values / suggest fixes. 2. The human. 3. A program learning patterns from past data to predict new cases. 4. Learning (training) and predicting. 5. ₹15,500. 6. Fraud detection. 7. Customer segmentation. 8. Wrong answers, bias, data privacy. 9. Personal details such as names, phone numbers and account numbers. 10. Recalculate, reject the wrong figure and use ₹79,100.

### Glossary
| Term | Meaning |
|---|---|
| Artificial intelligence (AI) | Systems that do tasks normally needing human judgement |
| Machine learning (ML) | Learning patterns from past data to predict new cases |
| Training | The learning phase of ML, using past examples |
| Prediction | ML's estimate for a new case |
| AI assistant / chatbot | A tool you talk to in plain language for explanations, code and summaries |
| Prompt | The instruction or question you give an AI assistant |
| Hallucination | A confident but wrong AI answer |
| Bias | Unfair patterns learned from unbalanced past data |
| Fraud detection | Flagging transactions that don't match usual patterns |
| Forecasting | Predicting future values such as sales |
| Customer segmentation | Grouping customers with similar behaviour |
