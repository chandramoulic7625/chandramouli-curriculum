# Instructor Reference: Session 4.1 — Functions, Reusable Code and Reading Classes

Duration: 85 min teaching + 2 × 5-min breaks + 25 min final block (Common Mistakes 10 + Recap 15) = 120 min
Domain: Coding | Tools: Google Colab (Python 3) | Prior: Loops and Tracing What Runs | Next: Lists and String Handling | Visual load: Medium

**Goal:** Turn the quiz-grading loops from last session into named, reusable functions, call them flexibly, and read a simple class well enough to tell the blueprint from the objects made from it.

**Student profile:** A beginner who can write variables, if/else and for/while loops in Colab, but still copies and pastes the same block of code every time they need it again.

**Key outcome:** Each learner writes a `result()` function with a default pass mark, calls it with positional and keyword arguments, and correctly explains why a variable created inside a function can't be printed outside it.

| LO_ID | Learning Outcome | Segment |
|---|---|---|
| PY-019 | Write a function that takes arguments and returns a computed value | 1 |
| PY-020 | Call a function using positional and keyword arguments | 2 |
| PY-021 | Write a function with default parameter values | 3 |
| PY-022 | Explain why a variable defined inside a function is not visible outside it | 4 |
| PYOOP-002 | Explain the difference between a class definition and an instance created from it | 5 |

| Block | Minutes | Running total |
|---|---|---|
| Segment 1 — `def` and `return` | 17 | 17 |
| Segment 2 — Positional and keyword arguments | 17 | 34 |
| Break 1 | 5 | 39 |
| Segment 3 — Default values | 17 | 56 |
| Segment 4 — Variable scope | 17 | 73 |
| Break 2 | 5 | 78 |
| Segment 5 — Reading a class: class vs instance | 17 | 95 |
| Segment 6 — Common Mistakes | 10 | 105 |
| Segment 7 — Session Recap and Quiz | 15 | 120 |

Running example: **QuizWhiz**, the course's invented ed-tech practice company from "Loops and Tracing What Runs". Last session we graded quiz strings with loops; today we package that work into functions.

All code runs top to bottom in **one Colab notebook**. Each block can be pasted into its own cell; later blocks reuse functions defined earlier in the same notebook.

---

## SEGMENT 1 — Functions with `def` and `return` `(17 min)`

> Instructor note: Learners wrote a for loop that compared a quiz answer string to a key, character by character, in "Loops and Tracing What Runs". Reference it; don't reteach loops.

**Hook-in** `(30 sec)`
"Last session's grading loop worked — for one student. QuizWhiz has 400 learners. Are we going to paste that loop 400 times? Today we give it a name and call it whenever we need it."

**Concept** `(4 min)`
Think of the masala-chai recipe card at a tea stall. The recipe is written once. Every time a customer orders, the chaiwala follows the same card with that order's milk and sugar, and hands back one cup. Nobody rewrites the recipe per customer.

**A function is a named, reusable block of code defined with `def`, which takes inputs called parameters and sends a result back to the caller with `return`.**

Why it matters: write the logic once, test it once, and reuse it everywhere — if the grading rule changes, you fix one function instead of 400 copies.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  I["Inputs<br/>correct = 7, total = 10"] --> F["def percentage(correct, total):<br/>result = correct / total * 100"]
  F --> R["return round(result, 1)"]
  R --> O["Caller receives 70.0<br/>score = 70.0"]
```

> **Say while pointing:** "Values go in on the left, the body does the work in the middle, and only what's on the `return` line comes back out on the right."

**Implementation / Demonstration** `(7 min)`

Example 1 — the simplest useful function:

```python
def percentage(correct, total):
    result = correct / total * 100
    return round(result, 1)

score = percentage(7, 10)
print(score)
print(percentage(18, 25))
```

Expected:
```
70.0
72.0
```

Walk through: `def` names the function, `(correct, total)` are parameters, the body is indented, and `return` hands the value back so `score` can store it.

Example 2 — wrap last session's grading loop in a function:

```python
def grade_quiz(answers, key):
    correct = 0
    for given, expected in zip(answers, key):
        if given == expected:
            correct = correct + 1
    return correct

key = "BCADA"
print(grade_quiz("BCADB", key))
print(grade_quiz("ACADA", key), "of", len(key))
```

Expected:
```
4
4 of 5
```

Point out: `zip` pairs each given answer with its key letter so the loop compares them side by side — same if/else logic as last session, now reusable for any learner.

**Key point**
**`def` names the work, parameters receive the inputs, and `return` sends one result back to whoever called it.**

**Room check** `(30 sec)`
> **Ask:** "What does `percentage(9, 12)` return?"
> **Answer:** `75.0` — 9 ÷ 12 × 100 = 75, rounded to 1 decimal place.

**Student try** `(3 min)`
Write a function `average(a, b, c)` that returns the mean of three scores rounded to 1 decimal place. Call it with 70, 85 and 90 and print the result.
Success: Your cell prints `81.7`.

---

## SEGMENT 2 — Positional and Keyword Arguments `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 1 we called `percentage(7, 10)`. Python knew 7 was `correct` and 10 was `total` only because of their *order*. What happens when a function takes three or four inputs and you mix up the order?"

**Concept** `(4 min)`
Filling a courier form: in the printed boxes, you must write sender, receiver and weight in exactly that order — swap two and the parcel goes to the wrong person. If you instead label each value ("Receiver: Riya"), order no longer matters.

**A positional argument is matched to a parameter by its position in the call; a keyword argument is matched by name, written as `parameter=value`, so its order doesn't matter.**

Why it matters: keyword arguments make calls readable and protect you from silent mix-ups when a function has several inputs of similar type.

Rule: positional arguments must come **before** keyword arguments in a call.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  C1["report('Riya', 8, 10)<br/>matched by position"] --> P["name, correct, total"]
  C2["report(correct=8, total=10, name='Riya')<br/>matched by name"] --> P
  P --> O["'Riya: 8/10'"]
```

> **Say while pointing:** "Two different calls on the left land on the same three slots in the middle — one by order, one by label — and produce the identical result on the right."

**Implementation / Demonstration** `(7 min)`

```python
def report(name, correct, total):
    return f"{name}: {correct}/{total}"

print(report("Riya", 8, 10))
print(report(correct=8, total=10, name="Riya"))
print(report("Arjun", total=10, correct=6))
print(report(10, 8, "Riya"))
```

Expected:
```
Riya: 8/10
Riya: 8/10
Arjun: 6/10
10: 8/Riya
```

Narrate each line:
- Line 1 call — all positional, in the right order.
- Line 2 call — all keyword, any order, same result.
- Line 3 call — mixed: `"Arjun"` by position first, then two keywords.
- Line 4 call — positional in the wrong order: no error, but the output is nonsense. That's the silent bug keyword arguments prevent.

**Key point**
**Positional arguments rely on order; keyword arguments rely on names — use keywords when a mix-up would be silent.**

**Room check** `(30 sec)`
> **Ask:** "Is `report(name="Riya", 8, 10)` valid?"
> **Answer:** No — it raises `SyntaxError: positional argument follows keyword argument`. Positional arguments must come first.

**Student try** `(3 min)`
Call `report` with only keyword arguments, in the order `total`, `name`, `correct`, for Kabir who got 9 out of 10.
Success: Your cell prints `Kabir: 9/10`.

---

## Break 1 `(5 min)`

Re-entry hook: "Nearly every QuizWhiz quiz uses the same 60% pass mark. Do we really want to type 60 in every single call? After the break: default values."

---

## SEGMENT 3 — Default Parameter Values `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 2 every call had to supply every argument. But the pass mark is 60% for almost every quiz — only the final exam uses 75%. Let's make 60 the automatic choice."

**Concept** `(4 min)`
Ordering chai: unless you say otherwise, it comes with sugar. Say "no sugar" and they change it. The sugar is a default — used when you don't specify, overridden when you do.

**A default parameter value is a value assigned in the function definition (`pass_mark=60`) that Python uses whenever the caller doesn't pass that argument.**

Why it matters: defaults keep common calls short while still allowing special cases, and parameters with defaults must come after parameters without them.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  A["result(5, 10)"] --> D["pass_mark not given<br/>→ uses default 60"]
  B["result(5, 10, pass_mark=50)"] --> E["pass_mark given<br/>→ uses 50"]
  D --> R1["'FAIL' (50% < 60)"]
  E --> R2["'PASS' (50% ≥ 50)"]
```

> **Say while pointing:** "Same 5 out of 10 on both rows — only the pass mark changes, and that alone flips FAIL to PASS."

**Implementation / Demonstration** `(7 min)`

```python
def result(correct, total, pass_mark=60):
    pct = correct / total * 100
    if pct >= pass_mark:
        return "PASS"
    return "FAIL"

print(result(5, 10))
print(result(5, 10, pass_mark=50))
print(result(7, 10, 75))
```

Expected:
```
FAIL
PASS
FAIL
```

Walk through:
- `result(5, 10)` → 50% against the default 60 → `FAIL`.
- `result(5, 10, pass_mark=50)` → overrides the default with a keyword → `PASS`.
- `result(7, 10, 75)` → overrides positionally (final-exam rule) → 70% < 75 → `FAIL`.

Show the ordering rule live — type this and run it:

```python
def bad(pass_mark=60, correct):
    return correct
```

Expected:
```
SyntaxError: parameter without a default follows parameter with a default
```

**Key point**
**Defaults handle the common case automatically; pass the argument only when this call is the exception.**

**Room check** `(30 sec)`
> **Ask:** "What does `result(6, 10)` return, and why?"
> **Answer:** `"PASS"` — 6 ÷ 10 × 100 = 60%, and 60 ≥ the default pass mark of 60.

**Student try** `(3 min)`
Write `greet(name, course="DSAIML")` that returns `"Welcome <name> to <course>"`. Call it once with only a name (`"Meera"`) and once with `course="Python Basics"`.
Success: Your two prints show `Welcome Meera to DSAIML` and `Welcome Meera to Python Basics`.

---

## SEGMENT 4 — Variable Scope: Why Inside Stays Inside `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 3, `result()` created a variable called `pct`. Try `print(pct)` in a new cell. Go on — I'll wait. Why does Python claim it doesn't exist?"

**Concept** `(4 min)`
An exam hall's rough sheet: you can scribble anything on it during the exam, but it's collected and shredded when you leave. Nobody outside the hall ever sees it. You hand in only your answer sheet.

**Scope is the region of code where a variable can be seen; a variable created inside a function is local — it exists only while that function runs and disappears when it returns — while a variable created at the top level of the notebook is global and can be read inside functions.**

Why it matters: local scope stops functions from accidentally overwriting each other's variables, and it explains the `NameError` beginners hit when they try to use a function's internal variable outside — the only way out is `return`.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart TB
  subgraph G["Global (notebook level): total_questions = 10"]
    subgraph L["Inside bonus_score(): bonus = 2"]
      R["return correct + bonus"]
    end
  end
  R --> OUT["Only the returned value leaves"]
```

> **Say while pointing:** "The inner box can see out to the outer box, but nothing in the inner box is visible from outside — except the value that leaves through `return` at the bottom."

**Implementation / Demonstration** `(7 min)`

Local variables stay inside:

```python
def bonus_score(correct):
    bonus = 2
    return correct + bonus

print(bonus_score(7))
print(bonus)
```

Expected:
```
9
NameError: name 'bonus' is not defined
```

Global variables can be read inside a function:

```python
total_questions = 10

def pct_of_total(correct):
    return correct / total_questions * 100

print(pct_of_total(9))
```

Expected:
```
90.0
```

Tie it together: `bonus` lived only inside `bonus_score()`; `total_questions` lives at notebook level, so every function can read it. To use a function's result outside, capture its `return` value: `final = bonus_score(7)`.

**Key point**
**What happens in a function stays in the function — only the `return` value comes out.**

**Room check** `(30 sec)`
> **Ask:** "After running `percentage(7, 10)` from Segment 1, can you `print(result)`?"
> **Answer:** No — `result` was local to `percentage()`, so Python raises `NameError`. Store the returned value instead: `score = percentage(7, 10)`.

**Student try** `(3 min)`
Predict the two printed lines before running:
```python
count = 5

def add_one():
    count = 1
    return count

print(add_one())
print(count)
```
Success: You predicted `1` then `5`, and can explain that the `count` inside the function is a separate local variable.

---

## Break 2 `(5 min)`

Re-entry hook: "So far our functions forget everything once they return. But a learner at QuizWhiz has a name, a batch, and a growing list of scores that must be remembered. After the break: reading a class — the blueprint for objects that remember."

---

## SEGMENT 5 — Reading a Class: Class Definition vs Instance `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 4, local variables vanished after each call. What if we need data that stays attached to *one learner* — Riya's scores, separate from Arjun's? Python's answer is a class. Today you only need to *read* one."

**Concept** `(4 min)`
An admission form template is printed once; each student fills in their own copy. The template defines the fields — name, batch — but has no student's data. Every filled-in copy is a separate form with its own values.

**A class is a blueprint defined with `class` that describes what data (attributes) and actions (methods) its objects will have; an instance is one specific object created from that class, holding its own values.**

Why it matters: libraries you'll use soon (like pandas DataFrames) are classes — reading a class tells you what data an object carries and what you can ask it to do.

How to read a class, line by line:
- `class Learner:` — the blueprint's name.
- `def __init__(self, name, batch):` — the setup that runs when an instance is created.
- `self.name = name` — stores data on *this particular* instance.
- `def add_score(self, score):` — a method: an action each instance can do.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart TB
  C["class Learner<br/>(blueprint: name, batch, scores, add_score)"] --> R["riya = Learner('Riya', ...)<br/>scores = [70, 85]"]
  C --> A["arjun = Learner('Arjun', ...)<br/>scores = []"]
```

> **Say while pointing:** "One blueprint at the top, two separate instances below — Riya's scores changed, Arjun's list stayed empty because each instance keeps its own data."

**Implementation / Demonstration** `(7 min)`

```python
class Learner:
    def __init__(self, name, batch):
        self.name = name
        self.batch = batch
        self.scores = []

    def add_score(self, score):
        self.scores.append(score)

riya = Learner("Riya", "DSAIML-EN")
arjun = Learner("Arjun", "DSAIML-EN")
riya.add_score(70)
riya.add_score(85)
print(riya.name, riya.scores)
print(arjun.name, arjun.scores)
print(type(riya))
```

Expected:
```
Riya [70, 85]
Arjun []
<class '__main__.Learner'>
```

Then connect to what they already use:

```python
text = "quizwhiz"
print(type(text))
print(text.upper())
```

Expected:
```
<class 'str'>
QUIZWHIZ
```

Point out: every string is an instance of the built-in `str` class, and `.upper()` is one of its methods — exactly the same pattern as `riya.add_score()`.

**Key point**
**The class is the blueprint; each instance is one object built from it, with its own data.**

**Room check** `(30 sec)`
> **Ask:** "In the code above, is `Learner` a class or an instance? And `riya`?"
> **Answer:** `Learner` is the class (blueprint); `riya` is an instance created from it.

**Student try** `(3 min)`
Create `kabir = Learner("Kabir", "DSAIML-EN")`, add the scores 60 and 95, then print `kabir.scores` and `riya.scores`.
Success: Your cell prints `[60, 95]` for Kabir and `[70, 85]` for Riya — showing the two instances hold separate data.

---

## SEGMENT 6 — Common Mistakes `(10 min)`

### Mistake 1: Using `print` instead of `return`

**Wrong:**
```python
def pct(correct, total):
    print(correct / total * 100)

x = pct(7, 10)
print(x)
```
Expected:
```
70.0
None
```

**Right:**
```python
def pct(correct, total):
    return correct / total * 100
```

**Why it matters:** `print` only shows a value on screen; without `return` the caller receives `None` and can't use the result.

### Mistake 2: Calling a function before its cell has run

**Wrong:** Running `result(5, 10)` in a cell above the one that defines `result`, or after restarting the runtime.
**Right:** Run the `def` cell first (Runtime → Run before), then call it.
**Why it matters:** Python raises `NameError: name 'result' is not defined`.

### Mistake 3: Positional argument after a keyword argument (live room check)

> **Ask:** "A learner writes `report(name="Riya", 8, 10)` and gets an error. What's the fix?"
> **Answer:** Put positional arguments first — `report("Riya", 8, 10)` — or make them all keywords: `report(name="Riya", correct=8, total=10)`.

### Mistake 4: Expecting a local variable to exist outside

**Wrong:** Calling `bonus_score(7)` and then `print(bonus)`.
**Right:** `final = bonus_score(7)` then `print(final)`.
**Why it matters:** Local variables are gone once the function returns — `NameError`.

### Mistake 5: Putting a default parameter before a required one

**Wrong:** `def result(pass_mark=60, correct, total):`
**Right:** `def result(correct, total, pass_mark=60):`
**Why it matters:** `SyntaxError` — parameters without defaults must come first.

### Mistake 6: Confusing the class with an instance

**Wrong:** `Learner.add_score(70)` — calling the method on the blueprint.
**Right:** `riya = Learner("Riya", "DSAIML-EN")` then `riya.add_score(70)`.
**Why it matters:** The blueprint holds no learner's data; you must create an instance first (Python raises a `TypeError` about a missing argument).

---

## SEGMENT 7 — Session Recap `(15 min)`

| Learning Outcome | What to Remember |
|---|---|
| Write a function that takes arguments and returns a computed value | `def name(params):`, indented body, `return` the result. |
| Call a function using positional and keyword arguments | Positional matches by order; keyword matches by name; positional first. |
| Write a function with default parameter values | `pass_mark=60` in the definition is used unless the caller overrides it. |
| Explain why a variable defined inside a function is not visible outside it | Local variables exist only while the function runs; only `return` gets a value out. |
| Explain the difference between a class definition and an instance | The class is the blueprint; an instance is one object built from it with its own data. |

**Building-program checkpoint (5 min):** Ask learners to combine today's pieces in one cell — use `grade_quiz` to count correct answers for `"BCADA"` against key `"BCADA"`, then `percentage`, then `result` with the default pass mark. Expected final output: `5`, `100.0`, `PASS`.

**Quick quiz (cold-call, 5 questions)**
1. Which keyword sends a value back from a function?
2. In `report("Riya", total=10, correct=8)`, which argument is positional?
3. What does `result(7, 10)` return with the default pass mark?
4. A function creates `temp = 5` inside its body. What happens if you `print(temp)` outside?
5. In `riya = Learner("Riya", "DSAIML-EN")`, which is the class and which is the instance?

**Path forward:**
**Lists and String Handling** — Our `Learner` stored scores in a list, and our quiz keys were strings. Next session we work with both directly: indexing and slicing lists of scores, adding and sorting them, and cleaning messy learner names with string methods.

---

## SECTION 11: Instructor Companion Appendix

### Instructor Notes
- Keep all demos in one Colab notebook and run cells in order; restart-and-run-all once before class to confirm nothing depends on hidden state.
- For error demos (`NameError`, `SyntaxError`), run them live — seeing the red traceback is the lesson. Colab shows the last line of the traceback as in the Expected blocks.
- `zip` in `grade_quiz` is new syntax; explain it in one line ("pairs the two strings letter by letter") and move on — it's not an LO today.
- Common Q: "What is `self`?" It's the instance the method is working on — `riya.add_score(70)` runs `add_score` with `self` = `riya`. Writing classes is out of scope today; reading them is the goal.
- Common Q: "Can a function return more than one value?" Yes (as a tuple) — covered when tuples arrive in "Dictionaries, JSON, Tuples and Sets".

### Materials Checklist
- [ ] Fresh Colab notebook titled "4.1 Functions and Classes"
- [ ] Last session's grading loop open for reference
- [ ] All demo cells pre-written in a separate notes file
- [ ] Zoom poll ready for the recap quiz

### Timing Contingencies
- If running short: skip the `str` class connection in Segment 5 and the `SyntaxError` demo in Segment 3 (mention verbally).
- If ahead: add a method `average()` to `Learner` that returns the mean of `self.scores`, and call it on `riya` (expected `77.5`).

### Answer Key
- Segment 1 room check: `75.0`. Student try: `81.7`.
- Segment 2 student try: `report(total=10, name="Kabir", correct=9)` → `Kabir: 9/10`.
- Segment 3 room check: `"PASS"` (60 ≥ 60).
- Segment 4 student try: `1` then `5`.
- Segment 5 student try: `[60, 95]` and `[70, 85]`.
- Recap checkpoint: `5`, `100.0`, `PASS`.
- Quiz: 1. `return`. 2. `"Riya"`. 3. `"PASS"` (70 ≥ 60). 4. `NameError` — `temp` is local. 5. `Learner` is the class; `riya` is the instance.

### Glossary
| Term | Meaning |
|---|---|
| Function | A named, reusable block of code defined with `def` |
| Parameter | A name in the function definition that receives an input |
| Argument | The actual value passed when calling a function |
| Return value | The value a function sends back with `return` |
| Positional argument | Matched to a parameter by its position |
| Keyword argument | Matched to a parameter by name, `name=value` |
| Default value | A parameter value used when the caller doesn't supply one |
| Scope | Where in the code a variable can be seen |
| Local variable | A variable created inside a function, visible only there |
| Global variable | A variable created at notebook level, readable inside functions |
| Class | A blueprint describing an object's data and methods |
| Instance | One object created from a class, with its own data |
| Method | A function that belongs to a class, called as `object.method()` |
