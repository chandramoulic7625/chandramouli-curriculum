# Instructor Reference: Session 3.1 — How a Data Scientist Approaches a Problem Statement

Duration: 85 min teaching + 2 × 5-min breaks + 25 min final block (Common Mistakes 10 + Recap 15) = 120 min
Domain: Conceptual + hands-on (no code) | Tools: Google Docs or a shared slide for the planning template | Prior: Maths for Data Science (and Tutorial Session 2) | Next: AI in Data Science: How It Helps | Visual load: Medium

**Goal:** Teach beginners the thinking a data scientist does *before* touching any data — read a vague business problem, ask clarifying questions, define success, list the data needed, state assumptions and constraints, and write a step-by-step plan — then have them break down a real problem themselves.

**Student profile:** A learner who now knows what data, programs, the pipeline and basic maths are, but instinctively jumps to "let's analyse the data" without first asking what the business actually wants.

**Key outcome:** Each learner fills a one-page problem breakdown (goal, questions, success measure, data, assumptions and constraints, plan) for an e-commerce complaints problem.

| Learning Outcome | Segment |
|---|---|
| Identify the business goal behind a stated problem statement | 1 |
| Write clarifying questions that remove ambiguity | 2 |
| Describe how success would be judged | 2 |
| Identify the data needed and where it could come from | 3 |
| List the assumptions and constraints | 4 |
| Construct a step-by-step plan | 4, 5 |

| Block | Minutes | Running total |
|---|---|---|
| Segment 1 — Reading a problem statement: what the business really wants | 17 | 17 |
| Segment 2 — Clarifying questions and defining success | 17 | 34 |
| Break 1 | 5 | 39 |
| Segment 3 — Identifying the data needed and where to get it | 17 | 56 |
| Segment 4 — Assumptions, constraints and the step-by-step plan | 17 | 73 |
| Break 2 | 5 | 78 |
| Segment 5 — Hands-on: break down the e-commerce complaints problem | 17 | 95 |
| Segment 6 — Common Mistakes | 10 | 105 |
| Segment 7 — Session Recap and Quiz | 15 | 120 |

Running example: **FreshCart**, an invented grocery-delivery app whose manager says: *"Customers aren't coming back. Use data to fix it."* Hands-on: **ShopKart**, an invented e-commerce company with rising complaints.

---

## SEGMENT 1 — Reading a Problem Statement: What the Business Really Wants `(17 min)`

**Hook-in** `(30 sec)`
"Your manager messages: 'Customers aren't coming back. Use data to fix it.' You have access to every table in the company. Where do you start? Most beginners open the data. That's the mistake we fix today."

**Concept** `(4 min)`
A patient tells a doctor, "I feel weak." A good doctor doesn't prescribe immediately — they first work out what's really wrong and what "better" would look like. The complaint is the symptom; the goal is the cure.

**A problem statement is the business's description of an issue, often vague; the business goal is the specific, measurable outcome the business actually wants.** A data scientist's first job is to translate one into the other.

A useful check — the goal should answer: **What** should change? **For whom?** **By how much?** **By when?**

Why it matters: the same data can answer a hundred questions. Without a clear goal, you'll answer the wrong one, perfectly.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  PS["Problem statement<br/>'Customers aren't coming back'"] --> Q["Ask: what, who,<br/>how much, by when?"]
  Q --> G["Business goal<br/>'Raise repeat-purchase rate<br/>from 30% to 35% in 3 months'"]
```

> **Say while pointing:** "The vague complaint on the left becomes a precise target on the right — the four questions in the middle do the translating."

**Implementation / Demonstration** `(7 min)`
Worked example — translate three problem statements into business goals with the class:

| Problem statement | Business goal (what, who, how much, by when) |
|---|---|
| FreshCart: "Customers aren't coming back." | Raise the 30-day repeat-purchase rate of new customers from 30% to 35% within 3 months |
| A gym: "We're losing money on memberships." | Cut the share of members who don't renew from 45% to 35% by next quarter |
| A bus operator: "Buses are always late." | Raise the share of trips arriving within 5 minutes of schedule from 60% to 80% on the 5 busiest routes in 6 months |

Add context for FreshCart: last year the repeat-purchase rate was 40%; now it's 30%.

Expected:
```
3 goals, each naming what changes, for whom, by how much and by when.
FreshCart context: (30 − 40) ÷ 40 × 100 = −25% — the repeat rate has fallen by a quarter.
```

**Key point**
**Translate every vague problem statement into a goal that says what changes, for whom, by how much and by when.**

**Room check** `(30 sec)`
> **Ask:** "Is 'Improve customer happiness' a business goal?"
> **Answer:** Not yet — it has no measure, no target and no deadline. Example fix: "Raise the average app rating from 3.8 to 4.2 by June."

**Student try** `(3 min)`
Translate this into a business goal: "Our college canteen wastes too much food." Post it in chat.
Success: Your goal names what (e.g. kg of food thrown away), who or where, a target number and a deadline.

---

## SEGMENT 2 — Clarifying Questions and Defining Success `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 1, *you* decided FreshCart's target was 35%. But did the manager mean that? You don't know until you ask."

**Concept** `(5 min)`
A tailor taking an order for a shirt doesn't just hear "make me a shirt" — they ask size, fabric, colour, occasion and delivery date. Each question removes a way the shirt could disappoint.

**A clarifying question is a question to the business that removes ambiguity about the problem, the scope or the expected result.** Good ones are specific and can be answered.

**A success measure (metric) is the number that will show whether the goal was met**, plus the target value and the date it's checked.

Question types that cover most problems:

| Type | Example for FreshCart |
|---|---|
| Definition | "What counts as 'coming back' — another order within 30 days? 60?" |
| Scope | "All cities, or only Delhi and Bengaluru?" |
| Time | "Since when has this been happening?" |
| Cause hints | "Did anything change recently — prices, delivery fees, app update?" |
| Decision | "What will you do with the answer — discounts, better delivery, app changes?" |

Why it matters: one clarifying question asked on day 1 can save weeks of analysing the wrong thing.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  V["Vague request"] --> CQ["Clarifying questions<br/>definition · scope · time · causes · decision"]
  CQ --> S["Success measure<br/>metric + target + date"]
```

> **Say while pointing:** "Questions in the middle turn the vague request on the left into a number you can check on a date — on the right."

**Implementation / Demonstration** `(6 min)`
Role-play — the instructor plays the FreshCart manager. Volunteers ask clarifying questions in chat; the instructor answers in character:
- "Coming back" = another order within 30 days of the first.
- Scope: all 4 cities.
- Started about 4 months ago, after the delivery fee went from ₹0 to ₹30 on orders under ₹299.
- Decision: the team can change fees, offers or delivery slots.

Then write the success measure together.

Expected:
```
Success measure: "30-day repeat-purchase rate of new customers, across all 4 cities,
rises from 30% to at least 35% by the end of month 3."
Strong lead from questions: the drop started when the ₹30 fee was introduced on small orders.
```

**Key point**
**Ask definition, scope, time, cause and decision questions; then write success as a metric, a target and a date.**

**Room check** `(30 sec)`
> **Ask:** "Which is the better clarifying question: 'Can you tell me more?' or 'Does coming back mean ordering again within 30 days?'"
> **Answer:** The second — it's specific and has a clear answer.

**Student try** `(3 min)`
For the canteen goal you wrote in Segment 1, post two clarifying questions and one success measure (metric + target + date).
Success: Both questions are specific; the measure has all three parts.

---

## Break 1 `(5 min)`

Re-entry hook: "We now know exactly what FreshCart wants and how we'll judge success. After the break: what data would prove or disprove our guesses — and where on earth would we find it?"

---

## SEGMENT 3 — Identifying the Data Needed and Where to Get It `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 2 the manager mentioned a new ₹30 fee. That's a hunch. Which data would show whether the fee really drove customers away?"

**Concept** `(4 min)`
Planning a home renovation: before buying anything you list what you need — paint, tiles, fittings — and which shop sells each. You don't walk into a hardware store and grab everything.

**Identifying data means listing the specific facts (columns) needed to answer each question, and naming the source each will come from** — the sources from Session 1.1: transactions, apps, forms, sensors, surveys, plus public or exported data.

Why it matters: data that doesn't exist must be collected, which takes time; knowing this early shapes the whole plan.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  Q1["Question:<br/>Did the fee cause it?"] --> D1["Data: order value, fee paid,<br/>order date, customer ID"]
  D1 --> S1["Source: orders database<br/>(transactions)"]
  Q2["Question:<br/>Why do customers say they left?"] --> D2["Data: reasons in their words"]
  D2 --> S2["Source: survey / form<br/>(must be collected)"]
```

> **Say while pointing:** "Each question on the left points to specific data in the middle, and each piece of data points to where we'll get it on the right — the bottom one doesn't exist yet."

**Implementation / Demonstration** `(7 min)`
Fill the data table for FreshCart with the class:

| Question | Data needed | Source | Exists already? |
|---|---|---|---|
| Did repeat rate fall after the fee? | Customer ID, order date, order value, delivery fee | Orders database (transactions) | Yes |
| Do small-basket customers leave more? | First-order value, whether they ordered again in 30 days | Orders database | Yes |
| Did delivery quality also drop? | Promised vs actual delivery time, cancellations | App logs | Yes |
| Are competitors cheaper? | Competitor fees and offers | Public websites (collected by hand) | Partly |
| Why do customers say they left? | Reasons in their own words | Short survey / Google Form | No — must collect |

Expected:
```
5 questions → 4 sources (orders database, app logs, public websites, survey).
3 fully exist, 1 partly, 1 must be collected — the survey needs extra time in the plan.
```

**Key point**
**For each question, list the exact data needed and its source — and flag what doesn't exist yet.**

**Room check** `(30 sec)`
> **Ask:** "To check whether bad weather slowed FreshCart deliveries, what data and source would you add?"
> **Answer:** Daily rainfall or weather per city, from a public weather data portal (or a weather API), joined with delivery times.

**Student try** `(3 min)`
For your canteen problem, post two rows of the data table: question, data needed, source, exists already?
Success: Both rows are filled, with a named source for each.

---

## SEGMENT 4 — Assumptions, Constraints and the Step-by-Step Plan `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 3 our survey doesn't exist yet. What if the manager wants answers in two weeks and has no budget for surveys? Real projects run inside limits."

**Concept** `(5 min)`
Planning a family trip: you assume the trains will run on time (assumption), but you only have 5 days and ₹40,000 (constraints). Your day-by-day plan has to fit both.

**An assumption is something you treat as true without having checked it yet; a constraint is a fixed limit — usually time, data or cost — that the plan must work within. A plan is an ordered list of steps from understanding the problem to communicating results, shaped by both.**

Why it matters: unstated assumptions are the most common reason a project's conclusion turns out wrong; ignoring constraints gives plans that can't be delivered.

| | FreshCart example |
|---|---|
| Assumption | Order data is complete for all 4 cities |
| Assumption | Customers who didn't reorder within 30 days haven't silently switched to the app's web version |
| Constraint — time | Results needed in 3 weeks |
| Constraint — data | Only 12 months of order history is kept |
| Constraint — cost | No budget for paid surveys; free Google Form only |

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  A["1 Confirm goal<br/>& success measure"] --> B["2 Get & check<br/>order data"]
  B --> C["3 Compare repeat rate<br/>before vs after fee"]
  C --> D["4 Survey a sample<br/>of lapsed customers"]
  D --> E["5 Recommend<br/>& share results"]
```

> **Say while pointing:** "Five steps left to right — notice they follow the pipeline you learned in Session 2.1: collect, clean, explore, then communicate."

**Implementation / Demonstration** `(6 min)`
Build FreshCart's plan with time estimates that fit the 3-week (15 working days) constraint:

| Step | What | Pipeline stage | Days |
|---|---|---|---|
| 1 | Confirm goal, success measure and assumptions with the manager | — | 1 |
| 2 | Export 12 months of orders; check for gaps and errors | Collect + clean | 3 |
| 3 | Compare 30-day repeat rate before vs after the fee, split by basket size | Explore | 4 |
| 4 | Send a free Google Form survey to lapsed customers; summarise reasons | Collect + explore | 5 |
| 5 | Recommend actions; present a one-page summary | Communicate | 2 |

Expected:
```
Total = 1 + 3 + 4 + 5 + 2 = 15 working days = 3 weeks → fits the time constraint.
Uses only free tools → fits the cost constraint.
Step 2 checks the assumption that order data is complete.
```

**Key point**
**Write down assumptions and constraints, then build an ordered plan — with days per step — that fits inside them.**

**Room check** `(30 sec)`
> **Ask:** "'We only keep 12 months of order history' — assumption or constraint?"
> **Answer:** Constraint — it's a fixed limit on the data.

**Student try** `(3 min)`
For your canteen problem, post one assumption, one constraint and a 4-step plan.
Success: The assumption is something unchecked; the constraint is a real limit (time, data or cost); the plan's steps are in a workable order.

---

## Break 2 `(5 min)`

Re-entry hook: "You've seen every piece on FreshCart. After the break, it's your turn — the whole breakdown, start to finish, on a fresh problem."

---

## SEGMENT 5 — Hands-on: Break Down the E-commerce Complaints Problem `(17 min)`

**Hook-in** `(30 sec)`
"Here's a real-style brief from an e-commerce company. You'll do what a data scientist does on day 1 — no data, just thinking."

**Concept** `(2 min)`
A checklist pilots run before take-off: same items, same order, every flight. The six-part breakdown is your take-off checklist for any data problem.

**A problem breakdown is a one-page plan with six parts: business goal, clarifying questions, success measure, data needed and sources, assumptions and constraints, and a step-by-step plan.**

Why it matters: this one page is what you'll show a manager before starting any analysis, and what keeps you on track later.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  G["1 Goal"] --> Q["2 Questions"] --> S["3 Success"] --> D["4 Data"] --> A["5 Assumptions<br/>& constraints"] --> P["6 Plan"]
```

> **Say while pointing:** "Six boxes, always in this order — each one uses what the box before it decided."

**Implementation / Demonstration** `(6 min)`
Share the brief:

> **ShopKart brief:** "Customer complaints have gone up a lot in the last two months. Management wants them down. Figure out what's going on."
> Facts available on request: complaints rose from 1,200 a month to 1,800 a month; ShopKart ships about 60,000 orders a month.

Model the first two parts live, then hand over:
1. **Goal:** "Reduce monthly complaints from 1,800 back to 1,200 or fewer within 3 months."
2. **Clarifying questions:** "What counts as a complaint — calls, emails, app tickets, all?" "Which product categories or cities?" "Did anything change two months ago — new courier, new warehouse, sale event?"

Expected:
```
Complaint rate now: 1,800 ÷ 60,000 × 100 = 3%; earlier: 1,200 ÷ 60,000 × 100 = 2%.
Rise: (1,800 − 1,200) ÷ 1,200 × 100 = +50%.
A success measure can use the rate (3% → 2%) so it stays fair if order volume changes.
```

**Key point**
**Use the six-part breakdown on every new problem — goal, questions, success, data, assumptions and constraints, plan.**

**Room check** `(30 sec)`
> **Ask:** "Why might 'complaints per 100 orders' be a better success measure than 'number of complaints'?"
> **Answer:** If orders grow during a sale, complaints can rise even when service is unchanged; a rate stays fair as volume changes.

**Student try** `(8 min)`
Complete parts 3–6 for ShopKart in a Google Doc (or the shared template): success measure, a data table with at least 3 rows, two assumptions and two constraints, and a 5-step plan with days. Share the link or a screenshot in chat; the instructor reviews two live.
Success: All six parts are filled; the success measure has metric, target and date; each data row names a source; the plan steps are ordered and follow the pipeline.

---

## SEGMENT 6 — Common Mistakes `(10 min)`

### Mistake 1: Jumping into the data first

**Wrong:** Opening every table on day 1 and "seeing what's interesting".
**Right:** Define the goal and success measure first.
**Why it matters:** You'll find interesting things that don't answer the question.

### Mistake 2: A goal with no number or deadline

**Wrong:** "Reduce complaints."
**Right:** "Reduce complaints from 3% to 2% of orders within 3 months."
**Why it matters:** Without a target and date, nobody can say if you succeeded.

### Mistake 3: Vague clarifying questions (live room check)

> **Ask:** "A learner asks the manager, 'What do you want?' What's a sharper version?"
> **Answer:** e.g. "Should we focus on delivery complaints, product-quality complaints or both?"

### Mistake 4: Treating assumptions as facts

**Wrong:** Concluding "the fee caused the drop" without checking that nothing else changed.
**Right:** List it as an assumption and test it (e.g. compare small and large baskets).
**Why it matters:** Unchecked assumptions lead to wrong recommendations.

### Mistake 5: Ignoring constraints

**Wrong:** A plan with a 6-week survey when results are due in 3 weeks.
**Right:** Fit every step's days inside the deadline and budget.
**Why it matters:** A plan that can't be delivered isn't a plan.

### Mistake 6: Using raw counts when volume changes

**Wrong:** "Complaints rose 50%, service got worse" — during a month orders doubled.
**Right:** Compare rates (complaints per 100 orders).
**Why it matters:** Counts mix up "more business" with "worse service".

---

## SEGMENT 7 — Session Recap `(15 min)`

| Learning Outcome | What to Remember |
|---|---|
| Identify the business goal | What, for whom, how much, by when. |
| Write clarifying questions | Definition, scope, time, causes, decision — specific and answerable. |
| Describe how success is judged | Metric + target + date. |
| Identify data and sources | Exact columns per question; name the source; flag what must be collected. |
| List assumptions and constraints | Unchecked beliefs; limits of time, data and cost. |
| Construct a plan | Ordered steps with days, following the pipeline, fitting the constraints. |

**10-Question Recap Quiz** (Zoom poll or cold-call; answers in Appendix)

1. What's the difference between a problem statement and a business goal?
2. Name the four parts a good business goal answers.
3. Give one example of a "definition" clarifying question.
4. What three parts make a success measure?
5. Data that doesn't exist yet must be ____.
6. Is "only 12 months of history is kept" an assumption or a constraint?
7. Name the three common types of constraint.
8. Complaints went from 1,200 to 1,800. Percent increase?
9. Why can a rate be a better success measure than a count?
10. Name the six parts of a problem breakdown in order.

**Path forward:**
**AI in Data Science: How It Helps** — Today you planned a project with your own thinking. Next session looks at where AI tools fit into that pipeline — explaining data, suggesting cleaning steps, writing code — and, just as important, where they go wrong and why you must always check their work.

---

## SECTION 11: Instructor Companion Appendix

### Instructor Notes
- Stay in character as the FreshCart manager during the Segment 2 role-play; only answer what's asked, so learners feel the value of good questions.
- FreshCart and ShopKart are invented; numbers are realistic but illustrative.
- In Segment 5, review two learner breakdowns on screen and praise specific, measurable goals.
- Common Q: "What if the manager won't answer clarifying questions?" Write down your assumption explicitly and share it — that makes it visible and checkable.
- Common Q: "Is there one correct plan?" No — any plan is fine if it's ordered, fits the constraints and leads to the success measure.

### Materials Checklist
- [ ] Shared Google Doc template with the six-part breakdown headings
- [ ] Slides for FreshCart tables and the ShopKart brief
- [ ] Zoom poll for the 10-question quiz

### Timing Contingencies
- If running short: in Segment 5, ask learners to complete only parts 3, 4 and 6 and finish the rest after class.
- If ahead: give a second brief — "A hospital's appointment no-shows are rising" — and have learners write just the goal and three clarifying questions.

### Answer Key
- Room checks: S1 not yet a goal; S2 the specific question; S3 rainfall per city from a public portal or API; S4 constraint; S5 rate stays fair when order volume changes.
- Quiz: 1. A problem statement describes the issue (often vague); a goal is the specific, measurable outcome wanted. 2. What, for whom, how much, by when. 3. e.g. "What counts as coming back?" 4. Metric, target, date. 5. Collected. 6. Constraint. 7. Time, data, cost. 8. +50%. 9. It stays fair when volume changes. 10. Goal, questions, success, data, assumptions and constraints, plan.

### Glossary
| Term | Meaning |
|---|---|
| Problem statement | The business's description of an issue, often vague |
| Business goal | The specific, measurable outcome the business wants |
| Clarifying question | A specific question that removes ambiguity |
| Success measure | Metric + target + date that shows whether the goal was met |
| Assumption | Something treated as true without having been checked |
| Constraint | A fixed limit on time, data or cost |
| Plan | Ordered steps from understanding to communicating results |
| Problem breakdown | One-page plan: goal, questions, success, data, assumptions and constraints, plan |
| Repeat-purchase rate | Share of customers who order again within a set period |
