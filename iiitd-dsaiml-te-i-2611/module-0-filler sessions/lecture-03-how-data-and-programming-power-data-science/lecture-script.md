# Instructor Reference: Session 2.1 — How Data and Programming Power Data Science

Duration: 85 min teaching + 2 × 5-min breaks + 25 min final block (Common Mistakes 10 + Recap 15) = 120 min
Domain: Conceptual + instructor demo | Tools: Google Colab (instructor only — learners watch, no coding) | Prior: What Is Programming: Basics Without Code (and Tutorial Session 1) | Next: Maths for Data Science | Visual load: High

**Goal:** Join the two ideas from the first week — data and programs — into one picture of what data science is, show a real program turning a dataset into a chart, and walk the full data science pipeline through a food delivery case study.

**Student profile:** A learner who now knows what data is and how a program follows instructions, but has never seen code run on real data and can't yet say what a data scientist does all day.

**Key outcome:** Learners can name the four ingredients of data science and the five pipeline stages, and map each stage onto a real business case.

| Learning Outcome | Segment |
|---|---|
| Describe data science as the combination of data, programming, maths and business understanding | 1 |
| Describe how a program takes data as input and produces a result as output | 2, 4 |
| Explain why programs are used instead of manual work for large datasets | 2 |
| Describe the stages of the data science pipeline | 3 |
| Analyze a business case study to identify where data and programs are used at each stage | 5 |

| Block | Minutes | Running total |
|---|---|---|
| Segment 1 — What data science is: four ingredients | 17 | 17 |
| Segment 2 — Programs vs manual work: scale, speed, repeatability | 17 | 34 |
| Break 1 | 5 | 39 |
| Segment 3 — The data science pipeline | 17 | 56 |
| Segment 4 — Instructor demo: a Colab notebook from data to chart | 17 | 73 |
| Break 2 | 5 | 78 |
| Segment 5 — Case study: delivery-time estimates at a food delivery app | 17 | 95 |
| Segment 6 — Common Mistakes | 10 | 105 |
| Segment 7 — Session Recap and Quiz | 15 | 120 |

Running example: **QuickBite**, an invented food delivery app that shows customers "Arriving in 32 min" the moment they order.

---

## SEGMENT 1 — What Data Science Is: Four Ingredients `(17 min)`

**Hook-in** `(30 sec)`
"Open any food delivery app and order a biryani. Before you've even put your phone down, it says 'Arriving in 32 minutes'. Nobody at the company typed that number for you. Where did it come from?"

**Concept** `(4 min)`
A good dal needs four things: ingredients, a stove, the right measurements and someone who knows how the family likes it. Miss any one and the dal fails. Data science is the same.

**Data science is the use of data, programming, maths and business understanding together to answer questions and make decisions.**

| Ingredient | Role | QuickBite example |
|---|---|---|
| Data | The raw facts | Past orders: distance, time, restaurant, weather |
| Programming | The tool that processes facts at scale | A program that reads 1 lakh orders in seconds |
| Maths | The rules for summarising and predicting | Averages, rates, "minutes per km" |
| Business understanding | Knowing which question matters | "Late deliveries cause refunds and bad ratings" |

Why it matters: people often think data science is "just coding". Without the business question, the code answers nothing useful; without maths, the numbers can mislead.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  D["Data"] --> DS(("Data<br/>Science"))
  P["Programming"] --> DS
  M["Maths"] --> DS
  B["Business<br/>understanding"] --> DS
  DS --> R["Decision:<br/>'Arriving in 32 min'"]
```

> **Say while pointing:** "Four ingredients flow into the middle — remove any one arrow and the decision on the right becomes unreliable."

**Implementation / Demonstration** `(7 min)`
Worked example — for each statement, ask the class which ingredient is missing:

| Situation | Missing ingredient |
|---|---|
| A team has 5 years of sales records but nobody can open the 2 GB file | Programming |
| An analyst builds a perfect chart of app clicks, but the manager wanted to know why customers cancel | Business understanding |
| A shop owner says "sales went up 50% and then down 50%, so we're back to normal" | Maths (it's actually 25% lower) |
| A company wants to predict demand for a brand-new product nobody has sold before | Data |

Expected:
```
4 situations → Programming, Business understanding, Maths, Data.
Check for row 3: 100 → +50% = 150 → −50% = 75, which is 25% below the start, not "back to normal".
```

**Key point**
**Data science = data + programming + maths + business understanding; take away any one and the answer can't be trusted.**

**Room check** `(30 sec)`
> **Ask:** "Which ingredient tells you *which* question is worth answering?"
> **Answer:** Business understanding.

**Student try** `(3 min)`
Think of an app you use daily. In chat, write one example for each of the four ingredients for that app.
Success: You post four short lines, one per ingredient, and the business line names a real goal (more orders, fewer complaints, faster delivery).

---

## SEGMENT 2 — How a Program Uses Data, and Why Not Do It by Hand `(17 min)`

**Hook-in** `(30 sec)`
"Last week you summed a 4-item café bill by hand. QuickBite gets about 1 lakh orders a day in one city. Would you like to add those up by hand?"

**Concept** `(4 min)`
A pressure cooker versus cooking rice in an open pot: both make rice, but one is faster, needs less watching, and gives the same result every time. Programs are the pressure cooker of data work.

**A program used for data reads a dataset as input, applies the same processing steps to every row, and produces a result — a number, a table or a chart — as output.** Programs beat manual work on three things:

| Reason | Meaning | QuickBite example |
|---|---|---|
| Scale | Handles huge amounts of data | 1 lakh orders a day, not 100 |
| Speed | Finishes in seconds, not days | Fresh delivery estimate every minute |
| Repeatability | Same steps, same result, every time | Tomorrow's report built exactly like today's |

Why it matters: manual work is fine for 20 rows, but data science datasets have thousands to millions — and the work must be redone every day.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  IN["INPUT<br/>orders.csv<br/>(1,00,000 rows)"] --> PR["PROGRAM<br/>same steps<br/>for every row"]
  PR --> OUT["OUTPUT<br/>average time,<br/>late count, chart"]
```

> **Say while pointing:** "This is Segment 1 of last session's input–process–output, but now the input is a whole dataset and the process repeats for every row."

**Implementation / Demonstration** `(7 min)`
Worked example — the manual cost of checking 1 lakh orders. Calculate live with the class:

- One person checks one order (open it, read the time, note if late) in about 10 seconds.
- 1,00,000 orders × 10 seconds = 10,00,000 seconds.
- 10,00,000 ÷ 3,600 = about 278 hours.
- At 8 hours a day, that's about 35 working days — for **one day's** orders.

Then: "A program does the same check in under a second, and tomorrow it does it again with zero extra effort."

Expected:
```
1,00,000 × 10 s = 10,00,000 s ≈ 277.8 hours ≈ 34.7 working days (8 h each) ≈ 35 days.
A program: under 1 second, and identical steps every day.
```

**Key point**
**Programs take data in, apply the same steps to every row, and give a result — at a scale, speed and consistency no person can match.**

**Room check** `(30 sec)`
> **Ask:** "Two analysts calculate last month's average delivery time by hand and get different answers. Which of the three reasons for using programs does this show?"
> **Answer:** Repeatability — a program applies identical steps, so it gives the same answer every time.

**Student try** `(3 min)`
Estimate: if a bank must check 50,000 transactions and a person takes 6 seconds each, how many hours is that? Post your working.
Success: 50,000 × 6 = 3,00,000 seconds ÷ 3,600 ≈ 83.3 hours.

---

## Break 1 `(5 min)`

Re-entry hook: "So programs process data fast. But 'process data' hides a lot of work. After the break: the five stages every data science project goes through, from getting the data to telling someone what it means."

---

## SEGMENT 3 — The Data Science Pipeline `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 2 we jumped straight from 'orders.csv' to 'average time'. In real life the file arrives messy and the answer must be explained to a manager. What happens in between?"

**Concept** `(4 min)`
Cooking a meal for guests: buy vegetables (collect), wash and chop (clean), taste and check what you have (explore), cook (model), plate and serve (communicate). Skip the washing and everything after it suffers.

**The data science pipeline is the ordered set of stages a project goes through: collect the data, clean it, explore it, model it, and communicate the result.**

| Stage | What happens | QuickBite example |
|---|---|---|
| Collect | Gather the data from its sources | Order times from the app, GPS from rider phones, weather from a weather service |
| Clean | Fix errors, gaps and duplicates | Remove an order with delivery time −5 min; fill missing distances |
| Explore | Summarise and chart to find patterns | Chart delivery time vs distance; see rain slows deliveries |
| Model | Use maths to predict or explain | Rule learned from past orders: about 14 min + 4.7 min per extra km |
| Communicate | Share results so people can act | "Arriving in 32 min" on screen; weekly report to operations |

Why it matters: most of a data scientist's time goes into collecting and cleaning, not modelling. Knowing the stages tells you where you are and what comes next.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  C["1 Collect"] --> CL["2 Clean"]
  CL --> E["3 Explore"]
  E --> M["4 Model"]
  M --> CO["5 Communicate"]
  CO -. "new questions" .-> C
```

> **Say while pointing:** "Five stages left to right — and the dotted arrow back shows that answers usually raise new questions, so the pipeline starts again."

**Implementation / Demonstration** `(7 min)`
Worked example — sort the jumbled tasks. Show these 6 tasks in a random order and have the class assign each to a stage:

| Task | Stage |
|---|---|
| Download last month's orders from the company database | Collect |
| Notice 120 orders have "delivery time = 0" and remove them | Clean |
| Draw a bar chart of average delivery time by hour of day | Explore |
| Find that orders between 8 pm and 9 pm are slowest | Explore |
| Build a rule that predicts delivery time from distance and hour | Model |
| Present a one-page summary to the operations head | Communicate |

Expected:
```
Collect 1, Clean 1, Explore 2, Model 1, Communicate 1 (6 tasks in total).
Order of work: Collect → Clean → Explore → Model → Communicate.
```

**Key point**
**Every project moves through collect → clean → explore → model → communicate, and often loops back.**

**Room check** `(30 sec)`
> **Ask:** "A team builds a prediction model, then discovers half the dates were typed wrongly. Which stage did they rush?"
> **Answer:** Clean — errors in the data should be fixed before exploring and modelling.

**Student try** `(3 min)`
For the Google Form you built in Session 1.1, write one task you would do at each of the five stages. Post in chat.
Success: Five tasks, one per stage, in pipeline order (e.g. Collect: share the form link; Clean: fix spelling of city names …).

---

## SEGMENT 4 — Instructor Demo: A Colab Notebook from Data to Chart `(17 min)`

**Hook-in** `(30 sec)`
"You've drawn flowcharts and written pseudocode. Now watch a real program do Collect, Explore and a tiny bit of Model — in about 15 lines. You don't need to understand the code; watch what goes in and what comes out."

**Concept** `(3 min)`
Watching a cooking show before you cook: you don't need the recipe memorised, you just see that ingredients go in, steps happen, and a dish comes out.

**Google Colab is a free online notebook where you write and run Python code in your browser, one cell at a time, and see each cell's output directly below it.**

Why it matters: this is where you'll write your own code later in the course. Today you only watch the shape: data in → steps → result out.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  A["Cell 1<br/>load 8 orders"] --> B["Cell 2<br/>summarise"]
  B --> C["Cell 3<br/>draw chart"]
  C --> D["Cell 4<br/>minutes per km"]
```

> **Say while pointing:** "Four cells, run top to bottom — each one's output appears right under it, like a step in our pseudocode."

**Implementation / Demonstration** `(9 min)`
> Instructor note: Learners watch only. Open a new Colab notebook (colab.research.google.com → New notebook) before class, paste the cells, and run them live one at a time. Narrate each output in plain English; do not explain syntax.

Cell 1 — load the data (Collect):
```python
import pandas as pd
import matplotlib.pyplot as plt
orders = pd.DataFrame({
    "distance_km": [1.2, 2.5, 3.1, 4.0, 4.8, 5.5, 6.2, 7.0],
    "delivery_min": [14, 19, 22, 26, 29, 33, 36, 41],
})
print(orders.shape)
print(orders.head(3))
```
Expected:
```
(8, 2)
   distance_km  delivery_min
0          1.2            14
1          2.5            19
2          3.1            22
```
Say: "8 orders, 2 columns — distance and delivery time. Here are the first 3."

Cell 2 — summarise (Explore):
```python
print("average delivery time:", round(orders["delivery_min"].mean(), 1), "minutes")
print(orders[orders["delivery_min"] > 30].shape[0], "orders took more than 30 minutes")
```
Expected:
```
average delivery time: 27.5 minutes
3 orders took more than 30 minutes
```
Say: "One line found the average; one line did a decision-inside-a-loop — 'for each order, if over 30 minutes, count it' — exactly what you wrote in pseudocode last session."

Cell 3 — chart (Explore → Communicate):
```python
orders.plot.scatter(x="distance_km", y="delivery_min", title="Delivery time vs distance")
plt.show()
```
Expected:
```
A scatter chart titled "Delivery time vs distance" with 8 dots rising from bottom-left
(1.2 km, 14 min) to top-right (7.0 km, 41 min).
```
Say: "Further away, longer delivery — the pattern jumps out of the picture faster than out of the table."

Cell 4 — a tiny model:
```python
per_km = (orders["delivery_min"].iloc[-1] - orders["delivery_min"].iloc[0]) / (orders["distance_km"].iloc[-1] - orders["distance_km"].iloc[0])
print("about", round(per_km, 1), "extra minutes per km")
```
Expected:
```
about 4.7 extra minutes per km
```
Say: "From the shortest to the longest order, every extra km added about 4.7 minutes. That's a simple rule learned from data — a first model."

**Key point**
**A program loaded data, summarised it, charted it and found a rule — in four short cells, in seconds, and it would do the same on 1 lakh rows.**

**Room check** `(30 sec)`
> **Ask:** "Which cell did the job of 'for each order, if it took more than 30 minutes, add 1 to a count'?"
> **Answer:** Cell 2 — the second line counted 3 orders over 30 minutes.

**Student try** `(3 min)`
Using the rule from Cell 4, estimate by hand the delivery time for a 5 km order. Hint: start from 14 minutes at 1.2 km. Post your working.
Success: 5 − 1.2 = 3.8 km extra; 3.8 × 4.7 ≈ 17.9; 14 + 17.9 ≈ 32 minutes.

---

## Break 2 `(5 min)`

Re-entry hook: "That 32-minute estimate you just made by hand is exactly the kind of number a food delivery app shows customers. After the break we'll take apart how a real app builds it, stage by stage."

---

## SEGMENT 5 — Case Study: How a Food Delivery App Estimates Delivery Time `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 4 your rule used only distance. Real apps get it within a few minutes most of the time. What else do they know about your order?"

**Concept** `(3 min)`
A doctor diagnosing a fever doesn't look at temperature alone — age, symptoms and history all go in. A delivery estimate works the same way: more relevant facts, better guess.

**A case study is a real or realistic business example analysed stage by stage to see how data and programs create value.** Here, the goal is an accurate "Arriving in X min" for every order.

Why it matters: this is how you'll approach every project in the programme — start from the business goal, then trace data and programs through each pipeline stage.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart TB
  G["Business goal:<br/>accurate 'Arriving in X min'"] --> C["Collect: order, GPS, kitchen, weather"]
  C --> CL["Clean: drop impossible times, fix GPS gaps"]
  CL --> E["Explore: rain + peak hour = slower"]
  E --> M["Model: predict minutes from all factors"]
  M --> CO["Communicate: show estimate, update live"]
```

> **Say while pointing:** "Read it top to bottom — the business goal at the top decides what every stage below has to do."

**Implementation / Demonstration** `(8 min)`
Walk through the case in a table, filling the right two columns with the class:

| Stage | What QuickBite does | Data used | Program's job |
|---|---|---|---|
| Collect | Records every order and rider location | Order time, restaurant, address, rider GPS, weather | Store each event as a row automatically |
| Clean | Removes impossible records | Times of 0 or 300+ min, missing GPS points | Check every row against rules |
| Explore | Looks for what slows deliveries | Charts by distance, hour, rain, restaurant | Group and chart lakhs of orders |
| Model | Learns a rule from past orders | Distance, food-prep time, hour, weather → actual minutes | Find the best-fitting rule, predict new orders |
| Communicate | Shows the estimate and reports accuracy | Predicted minutes | Display "Arriving in 32 min"; weekly report: % of orders on time |

Worked check — compare predicted vs actual for 4 orders:

| Order | Predicted (min) | Actual (min) | Off by |
|---|---|---|---|
| A | 32 | 30 | 2 |
| B | 25 | 31 | 6 |
| C | 40 | 41 | 1 |
| D | 18 | 18 | 0 |

Expected:
```
Average error = (2 + 6 + 1 + 0) ÷ 4 = 9 ÷ 4 = 2.25 minutes.
Order B was most off (6 min) — the team would explore why (rain? busy restaurant?) and loop back.
```

**Key point**
**Start from the business goal, then trace which data and which program steps are used at each pipeline stage.**

**Room check** `(30 sec)`
> **Ask:** "At which stage does the app decide that a delivery time of 0 minutes is an error?"
> **Answer:** Clean.

**Student try** `(4 min)`
In small breakout groups (or individually), pick one: a cab app estimating fares, or a shopping app recommending products. Fill a five-row table: stage, what the company does, data used.
Success: All five stages filled, in order, with at least one specific data item per stage (e.g. "pickup location", "past purchases").

---

## SEGMENT 6 — Common Mistakes `(10 min)`

### Mistake 1: "Data science is just coding"

**Wrong:** Learning only programming and ignoring the business question.
**Right:** Start every task with "What decision will this help someone make?"
**Why it matters:** Perfect code answering the wrong question is wasted work.

### Mistake 2: Skipping the clean stage

**Wrong:** Charting raw data with delivery times of 0 and 999 minutes.
**Right:** Clean first; then explore.
**Why it matters:** Errors distort averages, charts and models.

### Mistake 3: Thinking the pipeline runs once (live room check)

> **Ask:** "QuickBite's model was built last year. Is the project finished?"
> **Answer:** No — new roads, new restaurants and new habits change the data, so the team loops back to collect and re-model.

### Mistake 4: Trusting a rule built on very little data

**Wrong:** Treating the 4.7-minutes-per-km rule from 8 orders as exact.
**Right:** Treat it as a first rough estimate; real models use thousands of orders.
**Why it matters:** Small samples can mislead.

### Mistake 5: Doing large repeated work by hand

**Wrong:** Recalculating the weekly report manually every Monday.
**Right:** Write the steps once as a program and rerun it.
**Why it matters:** Manual repeats are slow and error-prone.

### Mistake 6: Showing numbers without explaining them

**Wrong:** Sending a manager a table of 50 averages.
**Right:** "Rainy evenings add about 8 minutes; we suggest more riders from 8–9 pm."
**Why it matters:** The communicate stage is where data turns into action.

---

## SEGMENT 7 — Session Recap `(15 min)`

| Learning Outcome | What to Remember |
|---|---|
| Describe data science | Data + programming + maths + business understanding. |
| Describe how a program uses data | Dataset in → same steps for every row → result out. |
| Explain why programs beat manual work | Scale, speed, repeatability. |
| Describe the pipeline stages | Collect → clean → explore → model → communicate (and loop). |
| Analyze a case study | Start from the goal; trace data and program steps per stage. |

**10-Question Recap Quiz** (Zoom poll or cold-call; answers in Appendix)

1. Name the four ingredients of data science.
2. Which ingredient decides which question matters?
3. Give the three reasons programs beat manual work.
4. List the five pipeline stages in order.
5. Removing orders with a delivery time of 0 belongs to which stage?
6. Drawing a chart of delivery time by hour belongs to which stage?
7. In the Colab demo, what was the average delivery time?
8. What rule did Cell 4 find?
9. Using that rule, roughly how long would a 5 km order take?
10. Why does the dotted arrow in the pipeline go back to Collect?

**Path forward:**
**Maths for Data Science** — Today's demo used an average, a count and a "minutes per km" rate. Next session builds exactly that maths from scratch: percentages, ratios, rates, averages, powers and reading a straight-line graph — the numbers behind every chart and model you'll make.

---

## SECTION 11: Instructor Companion Appendix

### Instructor Notes
- Learners do **not** code today. If someone wants to try, share the notebook as view-only after class and say coding starts later in the programme.
- Prepare the Colab notebook in advance and run all cells once to warm up the runtime; first runs can take 10–20 seconds.
- In Cell 3, use `plt.show()` in Colab; the chart appears below the cell.
- QuickBite and its numbers are invented for teaching; real apps use far more data and more complex models.
- Common Q: "Will we learn the code in Cell 1?" Yes — loading and summarising data is one of the first coding skills in the programme.

### Materials Checklist
- [ ] Colab notebook with the four cells, tested the same day
- [ ] Slides for the four-ingredient table, pipeline and case-study tables
- [ ] Breakout rooms ready for Segment 5 (optional)
- [ ] Zoom poll for the 10-question quiz

### Timing Contingencies
- If running short: in Segment 5, skip the predicted-vs-actual table and keep the stage walkthrough.
- If ahead: in Segment 4, change one value live (e.g. make the last delivery 60 minutes) and rerun Cell 2 to show the average change — reinforcing repeatability.

### Answer Key
- Room checks: S1 business understanding; S2 repeatability; S3 clean; S4 Cell 2; S5 clean.
- Quiz: 1. Data, programming, maths, business understanding. 2. Business understanding. 3. Scale, speed, repeatability. 4. Collect, clean, explore, model, communicate. 5. Clean. 6. Explore. 7. 27.5 minutes. 8. About 4.7 extra minutes per km. 9. About 32 minutes. 10. Results raise new questions, and data changes over time, so the work repeats.

### Glossary
| Term | Meaning |
|---|---|
| Data science | Using data, programming, maths and business understanding to answer questions |
| Scale / Speed / Repeatability | Handling lots of data / finishing fast / giving the same result every time |
| Pipeline | Collect → clean → explore → model → communicate |
| Clean | Fixing errors, gaps and duplicates |
| Explore | Summarising and charting data to find patterns |
| Model | A maths rule learned from data to predict or explain |
| Communicate | Sharing results so people can act |
| Google Colab | A free online notebook for running Python in the browser |
| Case study | A business example analysed stage by stage |
