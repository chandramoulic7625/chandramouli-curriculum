# Instructor Reference: Session 1.2 — What Is Programming: Basics Without Code

Duration: 85 min teaching + 2 × 5-min breaks + 25 min final block (Common Mistakes 10 + Recap 15) = 120 min
Domain: Conceptual (no code) | Tools: Pen and paper, or a free online flowchart tool (draw.io / diagrams.net) | Prior: Foundations of Data and Data Collection | Next: Tutorial Session 1, then How Data and Programming Power Data Science | Visual load: High

**Goal:** Show complete beginners how a computer "thinks" — by following exact instructions step by step — and have them express everyday tasks as flowcharts and plain-English pseudocode, with no programming language involved.

**Student profile:** A learner who has never written code, may find the word "programming" intimidating, and has just learned what data is in the previous session.

**Key outcome:** Each learner writes pseudocode and draws a flowchart for an everyday task that includes one decision and one repetition.

| Learning Outcome | Segment |
|---|---|
| Describe a program as a set of instructions a computer executes in order | 1 |
| Identify the input, process and output of a described task | 1 |
| Decompose a problem into an ordered sequence of steps | 2 |
| Explain variables, decisions and repetition using everyday examples | 3 |
| Build a flowchart with process and decision steps for a stated task | 4 |
| Write plain-English pseudocode for a task that involves a decision and a repetition | 5 |

| Block | Minutes | Running total |
|---|---|---|
| Segment 1 — What a program is: input, process, output | 17 | 17 |
| Segment 2 — Algorithms: step-by-step problem solving | 17 | 34 |
| Break 1 | 5 | 39 |
| Segment 3 — Variables, decisions and repetition in plain language | 17 | 56 |
| Segment 4 — Flowcharts | 17 | 73 |
| Break 2 | 5 | 78 |
| Segment 5 — Pseudocode (hands-on) | 17 | 95 |
| Segment 6 — Common Mistakes | 10 | 105 |
| Segment 7 — Session Recap and Quiz | 15 | 120 |

Running example: **Chai Point Corner** (from last session) — its billing counter and an ATM next door.

---

## SEGMENT 1 — What a Program Is: Input, Process, Output `(17 min)`

**Hook-in** `(30 sec)`
"Last session, the café owner organised her bills by hand in a sheet. Her billing machine does a version of that in a second, thousands of times a day, and never gets tired. What is it actually doing in there?"

**Concept** `(4 min)`
A recipe card for masala chai: boil water, add tea leaves, add milk, add sugar, strain. The cook follows the steps exactly, in order. Skip a step or swap two, and the tea is wrong. A computer is that cook — except it does *only* what is written, nothing more.

**A program is a set of instructions that a computer executes exactly, one after another, in order.** Every program takes **input** (what goes in), carries out a **process** (what is done to it) and produces **output** (what comes out).

Why it matters: in data science, the input is usually data, the process is your analysis, and the output is a number, a table or a chart. Spotting these three parts is the first step of every task.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  I["INPUT<br/>items ordered + prices"] --> P["PROCESS<br/>multiply, add up, add tax"]
  P --> O["OUTPUT<br/>printed bill: ₹105"]
```

> **Say while pointing:** "Everything a computer does fits this shape — something goes in on the left, the steps in the middle change it, and a result comes out on the right."

**Implementation / Demonstration** `(7 min)`
Worked example — identify input, process and output for four tasks. Show one row at a time and have the class call out each part:

| Task | Input | Process | Output |
|---|---|---|---|
| Café billing machine | Items and prices: chai ₹30, samosa ₹20, chai ₹30, vada pav ₹25 | Add the prices | Bill total |
| ATM withdrawal | Card, PIN, amount requested | Check PIN, check balance, subtract | Cash + new balance |
| Google Maps | Start point, destination | Compare routes, pick the fastest | Route + travel time |
| Exam result portal | Roll number | Look up marks, compare with pass mark | "Pass" or "Fail" |

Expected:
```
Billing machine: 30 + 20 + 30 + 25 = 105 → output "Total: ₹105".
For every task the class names one input, at least one process step, and one output.
```

**Key point**
**A program is a list of exact instructions; every one takes an input, processes it and gives an output.**

**Room check** `(30 sec)`
> **Ask:** "A step counter on your phone shows '6,240 steps today'. What is the input and what is the output?"
> **Answer:** Input: the phone's motion sensor readings. Output: the step count shown on screen. (Process: counting each detected step.)

**Student try** `(3 min)`
Choose one app you used today. In chat, write its input, process and output in one line each.
Success: You post three lines, and the output is something the app shows or produces (not something you type in).

---

## SEGMENT 2 — Algorithms: Step-by-Step Problem Solving `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 1 we said 'process' as if it were one box. Inside that box is a list of tiny steps. Getting those steps right — and in the right order — is most of what programming is."

**Concept** `(4 min)`
Giving directions to a friend visiting your home: "Exit the metro at Gate 2. Turn left. Walk 200 metres. Take the second right. Third building, second floor." Vague directions ("Go towards the market, you'll find it") get people lost. Exact, ordered directions get them home.

**An algorithm is a finite, ordered list of clear steps that solves a problem.** Each step must be unambiguous, the order must be correct, and it must finish.

Why it matters: a computer cannot "figure out what you meant". Before any code, a data scientist decomposes the problem — breaks it into small ordered steps — so that each step is simple enough to instruct.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart TB
  BIG["Big problem:<br/>Make a cup of masala chai"] --> S1["1. Boil 1 cup water"]
  S1 --> S2["2. Add tea leaves and spices"]
  S2 --> S3["3. Add ½ cup milk"]
  S3 --> S4["4. Add sugar, boil 2 min"]
  S4 --> S5["5. Strain into cup"]
```

> **Say while pointing:** "One big job at the top, broken into five small jobs below — each small enough that nobody could misunderstand it."

**Implementation / Demonstration** `(7 min)`
Worked example — the "robot instruction" game. Tell the class: "I'm a robot that does exactly what you type. Give me steps to make a cup of chai." Act out their instructions literally:
- If someone says "Put the tea in water" before "Boil water", ask: "Cold water? It's done."
- If someone says "Add some sugar", ask: "How much is 'some'? I'm adding the whole jar."
- If someone says "Pour water", ask: "Into what?"

Then show the fixed algorithm for the ATM withdrawal:

```
1. Insert card
2. Enter PIN
3. Check the PIN is correct
4. Enter the amount
5. Check the balance is enough
6. Give the cash
7. Subtract the amount from the balance
8. Print the receipt
```

Expected:
```
With balance ₹5,000 and a request for ₹2,000: cash ₹2,000 given, new balance ₹3,000.
Swapping steps 6 and 5 would give cash before checking the balance — the order matters.
```

**Key point**
**An algorithm breaks a problem into small, clear, ordered steps; if a step is vague or out of order, the result is wrong.**

**Room check** `(30 sec)`
> **Ask:** "What's wrong with this step: 'Add enough salt'?"
> **Answer:** It's ambiguous — a computer needs an exact amount or an exact rule, like "Add 1 teaspoon of salt" or "Add salt until the taste test passes".

**Student try** `(3 min)`
Write a 5-to-7-step algorithm for "Booking a movie ticket on an app". Post it in chat.
Success: Every step is a single clear action, and the steps are in an order that would actually work (for example, choosing seats comes before paying).

---

## Break 1 `(5 min)`

Re-entry hook: "Your algorithms so far run straight down, one step after another. Real tasks need to remember things, make choices and repeat themselves. After the break: three ideas that power almost every program ever written."

---

## SEGMENT 3 — Variables, Decisions and Repetition in Plain Language `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 2, the ATM had to 'check the balance'. Where does it keep the balance? And what if it's not enough? And how does a café bill add up 20 items without writing 20 steps?"

**Concept** `(5 min)`
Three everyday ideas:

1. **Variable — a labelled box.** A labelled jar on a kitchen shelf ("Sugar") holds something now; you can check it, use it, or refill it. **A variable is a named box that holds a value, which can change while the program runs.** Examples: `balance = 5000`, `total = 0`.
2. **Decision — if this, then that.** "If it's raining, take an umbrella; otherwise, wear sunglasses." **A decision checks a condition and chooses which step to do next.**
3. **Repetition — do this for each item.** A teacher marking 40 answer sheets does the same steps for each sheet. **Repetition (a loop) repeats the same steps for every item in a list, or until a condition is met.**

Why it matters: almost every data task combines all three — "for each order (repetition), if the delivery took more than 30 minutes (decision), add 1 to the late count (variable)".

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  V["VARIABLE<br/>total = 0<br/>(a labelled box)"] --- D["DECISION<br/>IF balance ≥ amount<br/>THEN give cash"]
  D --- R["REPETITION<br/>FOR EACH item on the bill<br/>add its price to total"]
```

> **Say while pointing:** "Box on the left remembers, diamond-thinking in the middle chooses, loop on the right repeats — the three moves behind almost every program."

**Implementation / Demonstration** `(6 min)`
Worked example — trace the café bill by hand. Draw a "box" for `total` on screen and update it live:

| Step | Item | Price | `total` after this step |
|---|---|---|---|
| Start | — | — | 0 |
| 1 | Masala chai | 30 | 30 |
| 2 | Samosa | 20 | 50 |
| 3 | Masala chai | 30 | 80 |
| 4 | Vada pav | 25 | 105 |

Then add a decision inside the repetition: "For each item, **if** the price is more than ₹25, add 1 to `costly_count`."

Expected:
```
total ends at 105.
costly_count ends at 2 (the two masala chai at ₹30; samosa ₹20 and vada pav ₹25 are not more than ₹25).
ATM decision: balance 5000, amount 2000 → "Dispense 2000; new balance 3000".
              balance 1500, amount 2000 → "Insufficient balance".
```

**Key point**
**Variables remember values, decisions choose a path, and repetition does the same steps for every item.**

**Room check** `(30 sec)`
> **Ask:** "A vada pav costs exactly ₹25. Does the rule 'price more than ₹25' count it?"
> **Answer:** No — "more than 25" means 26 or above. "₹25 or more" would count it. Exact wording changes the result.

**Student try** `(3 min)`
In chat, write one sentence that uses all three ideas for this task: "Find how many students in a class of 40 scored 40 or more marks."
Success: Your sentence has a box (e.g. `pass_count`), a decision (`if marks ≥ 40`) and a repetition (`for each student`).

---

## SEGMENT 4 — Flowcharts: Drawing an Algorithm `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 3 our algorithms started branching and looping — that's hard to follow as a list. A picture fixes that."

**Concept** `(3 min)`
A metro map: you don't read a paragraph to find your route; you follow lines and change at junctions. A flowchart is a metro map for an algorithm.

**A flowchart is a diagram of an algorithm that uses standard shapes connected by arrows: an oval for Start/End, a rectangle for a process step, a diamond for a decision (with Yes/No exits), and a parallelogram for input or output.**

Why it matters: flowcharts let you check the logic — every path, every Yes and No — before anyone writes code, and they're easy to share with non-technical teammates.

| Shape | Meaning | Example |
|---|---|---|
| Oval | Start / End | Start |
| Parallelogram | Input / Output | Enter amount |
| Rectangle | Process step | Subtract amount from balance |
| Diamond | Decision (Yes/No) | Is balance ≥ amount? |

**Visual** `(visual only, no extra time)`

```mermaid
flowchart TB
  A(["Start"]) --> B[/"Enter amount"/]
  B --> C{"Is balance ≥ amount?"}
  C -- Yes --> D["Give cash"]
  D --> E["balance = balance − amount"]
  E --> F[/"Print receipt"/]
  C -- No --> G[/"Show 'Insufficient balance'"/]
  F --> H(["End"])
  G --> H
```

> **Say while pointing:** "Follow the arrows from Start; at the diamond the path splits — Yes goes left to the cash, No goes right to the message — and both paths meet again at End."

**Implementation / Demonstration** `(7 min)`
Live build — draw a flowchart with a **loop** for "Total the café bill" in draw.io (or on paper held to the camera):

1. Start (oval).
2. Set `total = 0` (rectangle).
3. Decision: "Any items left on the bill?" (diamond).
4. Yes → "Add the next item's price to total" (rectangle) → arrow **back up** to the diamond.
5. No → "Print total" (parallelogram) → End (oval).

Trace it aloud with the 4 items from Segment 3.

Expected:
```
The arrow from "Add next price" loops back to "Any items left?" four times.
On the fifth check the answer is No, and the flowchart prints "Total: 105".
```

**Key point**
**Ovals start and end, rectangles do, diamonds decide, parallelograms take in or show — and an arrow pointing back up is a loop.**

**Room check** `(30 sec)`
> **Ask:** "What happens if a diamond has a Yes arrow but no No arrow?"
> **Answer:** The flowchart is incomplete — the computer won't know what to do when the answer is No. Every diamond needs both exits.

**Student try** `(4 min)`
Draw a flowchart (paper or draw.io) for: "If the exam mark is 40 or more, show Pass; otherwise show Fail." Post a photo or screenshot.
Success: You use an oval for Start and End, a parallelogram for entering the mark, one diamond with both Yes and No arrows, and an output for each path. Check: marks 82, 45, 67 → Pass; 30 → Fail.

---

## Break 2 `(5 min)`

Re-entry hook: "Flowcharts are great for seeing logic, but slow to draw for big tasks. After the break: a way to write the same logic in plain English, which looks almost exactly like the code you'll write later."

---

## SEGMENT 5 — Pseudocode: Writing Logic in Plain English `(17 min)`

**Hook-in** `(30 sec)`
"Your Segment 4 flowchart took a few minutes to draw. Here's the same logic in five lines of English — and those five lines will turn into real code in a few weeks."

**Concept** `(3 min)`
A rough draft of a speech before you polish the wording: you write the ideas in order, clearly, without worrying about grammar. Pseudocode is the rough draft of a program.

**Pseudocode is a plain-English description of an algorithm that uses a few consistent keywords — SET, INPUT, IF / ELSE, FOR EACH, REPEAT UNTIL, OUTPUT — and indentation to show which steps belong inside a decision or a loop.** It has no strict rules and no computer runs it.

Why it matters: writing pseudocode first separates "what are the steps?" from "how do I type it in Python?", which makes real coding far easier.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  T["Task in words"] --> PC["Pseudocode<br/>(plain English + keywords)"]
  PC --> FC["Flowchart<br/>(same logic, as a picture)"]
  PC --> CODE["Real code<br/>(later in the course)"]
```

> **Say while pointing:** "Pseudocode sits in the middle — the same logic can be drawn as a flowchart above or typed as real code on the right later."

**Implementation / Demonstration** `(8 min)`
Worked example 1 — pseudocode for the café bill (repetition + variable):

```
SET total TO 0
FOR EACH item ON the bill
    ADD item's price TO total
OUTPUT "Total: ₹" + total
```

Worked example 2 — the hands-on task: watering balcony plants (decision inside repetition):

```
SET plants TO [Tulsi, Money plant, Rose, Aloe]
FOR EACH plant IN plants
    CHECK the soil of plant
    IF the soil is dry THEN
        WATER the plant
    ELSE
        SKIP this plant
OUTPUT "Done watering"
```

Trace both with the class. For the plants, use today's soil: Tulsi dry, Money plant wet, Rose dry, Aloe wet.

Expected:
```
Café bill: total goes 0 → 30 → 50 → 80 → 105; output "Total: ₹105".
Plants: watered = Tulsi, Rose (2 plants); skipped = Money plant, Aloe; output "Done watering".
```

**Key point**
**Pseudocode writes the steps in plain English with a few keywords, and indentation shows what sits inside each IF and FOR EACH.**

**Room check** `(30 sec)`
> **Ask:** "In the plants pseudocode, why is 'WATER the plant' indented further than 'IF the soil is dry'?"
> **Answer:** Because it only happens inside the IF — when the soil is dry. Indentation shows which steps belong to which decision or loop.

**Student try** `(4 min)`
Pick an everyday task (packing your school bag, checking emails each morning, sorting laundry). Write pseudocode with at least one FOR EACH and one IF / ELSE, then sketch its flowchart. Post both.
Success: Your pseudocode uses SET or INPUT, a FOR EACH, an indented IF / ELSE, and an OUTPUT; your flowchart has a diamond with both exits and a loop arrow back.

---

## SEGMENT 6 — Common Mistakes `(10 min)`

### Mistake 1: Vague steps

**Wrong:** "Add some sugar." / "Check the marks."
**Right:** "Add 2 teaspoons of sugar." / "IF marks ≥ 40 THEN …"
**Why it matters:** A computer can't guess what "some" or "check" means.

### Mistake 2: Steps in the wrong order

**Wrong:** "Give the cash" before "Check the balance is enough".
**Right:** Check first, then act.
**Why it matters:** The output can be wrong — or harmful — even when every step is correct on its own.

### Mistake 3: A decision with only one exit (live room check)

> **Ask:** "A learner's flowchart says 'Is it raining?' → Yes → 'Take umbrella' → End. What's missing?"
> **Answer:** The No path. Every diamond needs both a Yes and a No arrow.

### Mistake 4: A loop that never ends

**Wrong:** "REPEAT: add water to the bucket" with no stopping rule.
**Right:** "REPEAT UNTIL the bucket is full: add 1 mug of water".
**Why it matters:** Without a stopping condition, the program runs forever.

### Mistake 5: Forgetting to start the variable

**Wrong:** "FOR EACH item: ADD price TO total" with no starting value for total.
**Right:** "SET total TO 0" before the loop.
**Why it matters:** The box must exist and start at the right value before you add to it.

### Mistake 6: Mixing up "more than" and "at least"

**Wrong:** "IF marks > 40 THEN Pass" when the pass mark is 40.
**Right:** "IF marks ≥ 40 THEN Pass".
**Why it matters:** A student scoring exactly 40 would be marked Fail by mistake.

---

## SEGMENT 7 — Session Recap `(15 min)`

| Learning Outcome | What to Remember |
|---|---|
| Describe a program | A list of exact instructions a computer executes in order. |
| Identify input, process and output | What goes in → what is done → what comes out. |
| Decompose a problem into ordered steps | An algorithm: finite, clear, ordered steps. |
| Explain variables, decisions and repetition | Labelled box; IF / ELSE; FOR EACH or REPEAT UNTIL. |
| Build a flowchart | Oval start/end, rectangle process, diamond decision (two exits), parallelogram input/output. |
| Write pseudocode | Plain English + keywords + indentation. |

**10-Question Recap Quiz** (Zoom poll or cold-call; answers in Appendix)

1. In one sentence, what is a program?
2. Name the three parts every program has.
3. What makes a list of steps an algorithm?
4. What is a variable, in everyday words?
5. Which flowchart shape is used for a decision?
6. How many exits must a decision diamond have?
7. In a flowchart, what does an arrow pointing back up to an earlier step show?
8. Which pseudocode keyword repeats steps for every item in a list?
9. In pseudocode, what does indentation show?
10. A loop says "REPEAT: ring the bell". What's wrong with it?

**Path forward:**
**Tutorial Session 1**, then **How Data and Programming Power Data Science** — You now know what data is (Session 1.1) and how a program follows instructions (today). Next, we put them together: watch a real program read a dataset, process it and draw a chart, and see the full data science pipeline from collecting data to communicating results.

---

## SECTION 11: Instructor Companion Appendix

### Instructor Notes
- Keep everything language-free. If someone asks "Is this Python?", say: "It's the thinking behind Python — we'll type it for real soon."
- The robot game in Segment 2 is the energy peak; let learners shout instructions and act them out literally.
- If draw.io feels heavy, pen-and-paper photos are fine for every Student try.
- Common Q: "Do I have to memorise the shapes?" Only the four in the table.
- Common Q: "Is there one correct pseudocode?" No — any version is fine if it's clear, ordered and complete.

### Materials Checklist
- [ ] draw.io (diagrams.net) open in a browser tab
- [ ] Café bill (4 items) and ATM flowchart on slides
- [ ] Zoom poll for the 10-question quiz

### Timing Contingencies
- If running short: skip the loop flowchart build in Segment 4 and show the finished diagram instead.
- If ahead: add a REPEAT UNTIL example — "Keep asking for the PIN until it's correct, or 3 tries are used" — and draw it.

### Answer Key
- Segment 1 room check: input sensor readings; output step count. Segment 2: "enough" is ambiguous. Segment 3: No. Segment 4: incomplete — missing No path. Segment 5: it runs only inside the IF.
- Quiz: 1. A set of instructions a computer executes exactly, in order. 2. Input, process, output. 3. Finite, clear, ordered steps that solve a problem. 4. A labelled box holding a value that can change. 5. Diamond. 6. Two (Yes and No). 7. A loop (repetition). 8. FOR EACH. 9. Which steps sit inside a decision or loop. 10. It never stops — it needs a stopping condition.

### Glossary
| Term | Meaning |
|---|---|
| Program | Instructions a computer executes exactly, in order |
| Input / Process / Output | What goes in / what is done / what comes out |
| Algorithm | A finite, ordered list of clear steps that solves a problem |
| Decompose | Break a big problem into small steps |
| Variable | A named box holding a value that can change |
| Decision | A check that chooses the next step (IF / ELSE) |
| Repetition (loop) | Repeating steps for each item or until a condition is met |
| Flowchart | A diagram of an algorithm using standard shapes and arrows |
| Pseudocode | An algorithm written in plain English with a few keywords |
