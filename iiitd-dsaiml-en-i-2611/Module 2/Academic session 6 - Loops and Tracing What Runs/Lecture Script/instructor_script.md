# <font color='#1d4ed8'>Lecture Script: Loops and Tracing What Runs</font>

---

## <font color='blue'>Agenda</font>

The lecture runs as four topics. Each topic ends with a quiz.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Grade a quiz answer string, one character at a time | Write a for loop that iterates over a sequence<br>Predict which branch of a conditional executes for a given input | 30 |
| 2 | Collect scores until a sentinel, then watch a loop that never stops | Write a while loop that terminates on a stated condition<br>Identify the condition in a loop that prevents it from terminating | 30 |
| 3 | Skip blanks and stop early without finishing the whole list | Apply break and continue to exit or skip iterations in a loop | 25 |
| 4 | Follow a running score, step by step, through every iteration | Trace the value of a variable through successive loop iterations | 20 |
| — | Closing: Outcome & Summary | | 15 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> This session continues straight from Session 3.1's if/else work — today's branches are the same kind, just now running once per item instead of once per script.

---

## <font color='blue'>Scenario</font>

QuizWhiz, an ed-tech startup, auto-grades short multiple-choice quizzes. Right now, a mentor opens each submission and compares it to the answer key by eye, one question at a time.

Today's session builds the loop that does exactly that comparison — and tracks where that loop can quietly break.

> <font color="red">**🎯 Instructor Note**</font> QuizWhiz is this course's own invented practice company; no real product is implied.

---

## <font color='blue'>Problem Statement</font>

A mentor grading 6-question quizzes by hand, one student at a time, cannot scale past a handful of submissions before the afternoon runs out — and a tired mentor miscounts a tied score here and there.

> <font color='purple'>**What has to repeat, automatically, the exact same way, for every single question in every single submission?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "If a quiz has 6 questions, how many times does the grading decision — correct or wrong — get made?" Expected answer: 6, once per question. Reveal this ties directly into Topic 1.

---

## <font color='blue'>What We Will Use</font>

One answer key, one submission string, worked through four different kinds of repetition.

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | `for ch in sequence`, `if`/`else` | Walk a string one character at a time, branching on each one |
| 2 | `while condition:` | Keep collecting scores only as long as a condition stays true |
| 3 | `break`, `continue` | Stop a loop early, or skip just one iteration, without finishing it all |
| 4 | Tracing with `print()` | Watch exactly what a variable holds after every single iteration |

---

## <font color='blue'>How: Grading One Quiz, One Loop at a Time</font>

```mermaid
flowchart LR
    A["Topic 1<br>for loop + if/else"] --> B["Topic 2<br>while loop + infinite loop"]
    B --> C["Topic 3<br>break &amp; continue"]
    C --> D["Topic 4<br>Tracing a loop"]
    D --> E["Closing<br>A loop you can predict"]
    style A fill:#dbeafe,stroke:#2563eb
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#fef3c7,stroke:#d97706
    style D fill:#ede9fe,stroke:#7c3aed
    style E fill:#fee2e2,stroke:#dc2626
```

---

## <font color='blue'>Topic 1: Grade a Quiz, One Character at a Time</font> `30 min`

> <font color='purple'>**A 6-question answer key and a 6-letter submission string line up position by position — what does checking all 6 pairs, one by one, look like in code?**</font>

### <font color='green'>Example: a for loop over a string, with if/else inside</font>

> <font color='purple'>**Before running: for each position, what decides whether the score goes up?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the loop checks all 6 positions and prints a final score out of 6.

```python
answer_key = "BACDAB"
student_answers = "BADDAC"

score = 0
for i in range(len(answer_key)):
    if student_answers[i] == answer_key[i]:
        score += 1
print("score:", score, "out of", len(answer_key))
```

**Output**

```
score: 4 out of 6
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 5** `range(len(answer_key))` produces one index per question, so the loop body runs exactly 6 times — not more, not fewer.
- **Line 6** `if student_answers[i] == answer_key[i]:` is the branch: this one comparison decides whether this iteration counts toward the score.
- **Line 7** `score += 1` only runs on the `if` branch; the `else` branch would run instead for every mismatched position.

> <font color='green'>**Result**</font> Out of 6 questions, exactly 4 of the position-by-position comparisons came back equal — the loop never looked at the full strings at once, only one position per pass.

### <font color='green'>Extending it: predicting which branch runs, question by question</font>

> <font color='purple'>**Instead of only a final total, what does the loop look like if it reports the branch it took on every single question?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask the room to predict Q3 and Q6 by eye against the answer key before running. Expected: both come back wrong.

```python
for i, ch in enumerate(student_answers, 1):
    if ch == answer_key[i - 1]:
        print(f"Q{i}: correct")
    else:
        print(f"Q{i}: wrong (answered {ch}, correct was {answer_key[i - 1]})")
```

**Output**

```
Q1: correct
Q2: correct
Q3: wrong (answered D, correct was C)
Q4: correct
Q5: correct
Q6: wrong (answered C, correct was B)
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `enumerate(student_answers, 1)` numbers the questions starting at 1, matching how a student would see "Q1, Q2, ..." rather than a 0-based index.
- **Lines 2-5** the same `if`/`else` branch from the first Example now runs once per question, and each run independently decides its own printed line.

> <font color='green'>**Result</font>** Questions 3 and 6 took the `else` branch; the other four took the `if` branch — exactly the two mismatches the final score of 4-out-of-6 implied, now named individually.

> <font color='#b45309'>**Common mistake**</font> Writing `if student_answers[i] == answer_key[i]` once, outside the loop, and expecting it to check every question. Without the `for` wrapping it, that single `if` only ever looks at position 0 — the branch has to sit inside the loop body to run once per iteration.

### <font color='purple'>Quiz 1</font>

**Question:** A 6-question `for` loop grades one question per iteration using `if`/`else`. How many times does the `if` condition get evaluated in total?

**Options:**
- A) Once, before the loop starts
- B) 6 times, once per iteration
- C) Only as many times as there are correct answers
- D) Twice per question, once for `if` and once for `else`

**Correct Answer:** B

**Explanation:**
- **A)** The condition is inside the loop body, so it runs with the loop, not once beforehand.
- **B)** Correct. `for i in range(len(answer_key))` runs the loop body, including the `if` check, exactly 6 times — once per question.
- **C)** The condition is evaluated on every iteration regardless of whether it turns out true or false; it's the branch taken, not the check itself, that depends on correctness.
- **D)** Only one of `if` or `else` actually runs per iteration — evaluating the condition itself happens once per iteration, not twice.

---

## <font color='blue'>Topic 2: Collect Scores Until a Sentinel — and a Loop That Never Stops</font> `30 min`

> <font color='purple'>**A mentor doesn't always know in advance how many scores are coming in. What kind of loop keeps going only as long as there's more to collect?**</font>

### <font color='green'>Example: a while loop that stops at a sentinel value</font>

> <font color='purple'>**If `-1` marks "no more scores," what has to be checked before every single iteration?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the loop collects exactly 3 scores (7, 9, 5) and stops the moment it reaches -1, never touching the 8 that comes after.

```python
queued_scores = [7, 9, 5, -1, 8]
idx = 0
total = 0
count = 0
while queued_scores[idx] != -1:
    total += queued_scores[idx]
    count += 1
    idx += 1
print(f"collected {count} scores, total {total}, average {total / count:.1f}")
```

**Output**

```
collected 3 scores, total 21, average 7.0
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 5** `while queued_scores[idx] != -1:` is checked before every single iteration — including a check right after the 3rd score, which is what actually stops the loop.
- **Line 8** `idx += 1` moves to the next score; without this line, the condition would check position 0 forever.

> <font color='green'>**Result</font>** The loop stopped the instant it reached `-1` at index 3 — the `8` sitting at index 4 was never collected, because the condition was checked and failed before that iteration could start.

### <font color='green'>Extending it: the exact bug that makes a while loop infinite</font>

> <font color='purple'>**What happens to this same loop if the one line that moves it forward gets left out?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask the room to predict what `idx` will equal after this runs, before revealing. Expected: it never changes from 0.

```python
idx = 0
checks = 0
safety_cap = 1_000_000
while queued_scores[idx] != -1:
    checks += 1
    if checks >= safety_cap:
        print(f"stopped after {checks} iterations - idx never changed")
        break
print("idx stayed at:", idx, "| final checks:", checks)
```

**Output**

```
stopped after 1000000 iterations - idx never changed
idx stayed at: 0 | final checks: 1000000
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 5** the condition still checks `queued_scores[idx]`, but with `idx` never updated, it checks position 0 — which is `7`, never `-1` — on every single pass.
- **Lines 7-9** a `safety_cap` was added only so this demonstration terminates; without it, this exact loop would never stop on its own.

> <font color='green'>**Result**</font> A million iterations later, `idx` is still 0 — the loop's condition was never false, because the variable it depends on never changed.

> <font color='#b45309'>**Common mistake**</font> Assuming a `while` loop's condition will "eventually" become false on its own. A `while` loop only stops when something inside its body changes the exact value the condition checks — if nothing updates `idx`, the condition checked on iteration one million is identical to the condition on iteration one.

### <font color='purple'>Quiz 2</font>

**Question:** A `while` loop checks `queued_scores[idx] != -1`, but the loop body never updates `idx`. What happens?

**Options:**
- A) Python detects the bug automatically and stops the loop after a few iterations
- B) The loop runs exactly once, then exits on its own
- C) The loop never terminates on its own, because the checked value never changes
- D) The loop skips straight to the last item in the list

**Correct Answer:** C

**Explanation:**
- **A)** Python has no built-in detection for this; the safety cap in the Example was written by hand specifically because nothing stops this automatically.
- **B)** The loop's condition is re-checked after every pass through the body; with `idx` unchanged, that same check passes again immediately.
- **C)** Correct. The condition's value depends entirely on `idx`, and with nothing updating it, the condition stays true forever.
- **D)** Nothing in this loop moves `idx` anywhere — it stays fixed exactly where it started.

---

## <font color='blue'>Topic 3: Stop Early, Skip One, Without Finishing Them All</font> `25 min`

> <font color='purple'>**A blank answer shouldn't count as wrong, and a "STOP" entry should end grading entirely — are those the same kind of skip?**</font>

### <font color='green'>Example: break and continue in one loop</font>

> <font color='purple'>**Which keyword ends the whole loop, and which one just moves on to the next item?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the blank entry is skipped silently, grading stops entirely at "STOP," and the `"C"` after it is never seen.

```python
submissions = ["B", "", "A", "D", "STOP", "C"]
graded = 0
for ans in submissions:
    if ans == "STOP":
        break
    if ans == "":
        continue
    graded += 1
print(f"graded {graded} answers before STOP; never looked at anything after it")
```

**Output**

```
graded 3 answers before STOP; never looked at anything after it
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 4-5** `break` exits the `for` loop immediately — execution jumps straight past the loop entirely, skipping both the blank-check and the final `"C"`.
- **Lines 6-7** `continue` skips only the rest of this one iteration's body; the loop still moves on to check the next item normally.

> <font color='green'>**Result</font>** 3 real answers were graded (`"B"`, `"A"`, `"D"`); the blank was quietly skipped, and the `"C"` after `"STOP"` was never even examined.

### <font color='green'>Extending it: what changes if continue is swapped for break</font>

> <font color='purple'>**If the blank entry used `break` instead of `continue`, how many answers would get graded?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask the room to predict the count before running. Expected: 1 — grading would stop at the very first blank.

```python
graded = 0
for ans in submissions:
    if ans == "":
        break
    graded += 1
print(f"graded {graded} answers before the first blank")
```

**Output**

```
graded 1 answers before the first blank
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** swapping `continue` for `break` means the very first blank — at position 2 in the list — now ends the whole loop instead of being skipped.

> <font color='green'>**Result**</font> Using `break` on a blank graded only 1 answer total, versus 3 with `continue` — the right choice depends entirely on whether a blank should end grading or just not count.

> <font color='#b45309'>**Common mistake**</font> Using `break` when `continue` was intended, to "skip" an unwanted item. `break` does not skip just that item — it exits the entire loop, silently dropping every item that would have come after it too.

### <font color='purple'>Quiz 3</font>

**Question:** Inside a `for` loop, a blank submission uses `continue` and a `"STOP"` submission uses `break`. What happens to items that come after `"STOP"` in the list?

**Options:**
- A) They are never examined at all, because `break` exits the loop entirely
- B) They get graded normally, since `continue` already handled the blanks
- C) They are skipped one at a time, the same as blanks
- D) They are graded only if they are also blank

**Correct Answer:** A

**Explanation:**
- **A)** Correct. Once `break` runs, the loop ends immediately — nothing after that point in the list is ever looked at.
- **B)** `continue` only applies to blank entries; it has no effect on what happens after a `break`.
- **C)** Skipping one at a time is what `continue` does — `break` does not process remaining items at all, skipped or not.
- **D)** Being blank doesn't matter once `break` has already ended the loop; nothing after `"STOP"` gets evaluated for anything.

---

## <font color='blue'>Topic 4: Follow a Running Score Through Every Iteration</font> `20 min`

> <font color='purple'>**Topic 1's final score was 4. What did that running total actually look like after each individual question?**</font>

### <font color='green'>Example: tracing a variable step by step</font>

> <font color='purple'>**At which exact question does the running score stop changing for two iterations in a row?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the running score rises on correct answers and holds steady on wrong ones, landing on 4 by the last line — matching Topic 1's final total exactly.

```python
running_score = 0
for i, (s, k) in enumerate(zip(student_answers, answer_key), 1):
    before = running_score
    if s == k:
        running_score += 1
    print(f"i={i} s={s} k={k} running_score: {before} -> {running_score}")
```

**Output**

```
i=1 s=B k=B running_score: 0 -> 1
i=2 s=A k=A running_score: 1 -> 2
i=3 s=D k=C running_score: 2 -> 2
i=4 s=D k=D running_score: 2 -> 3
i=5 s=A k=A running_score: 3 -> 4
i=6 s=C k=B running_score: 4 -> 4
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** `before = running_score` captures the value at the start of this iteration, purely so the printed line can show the change honestly.
- **Line 6** printing both `before` and the current `running_score` on the same line turns the trace into something checkable, iteration by iteration.

> <font color='green'>**Result</font>** The running score holds steady at i=3 and again at i=6 — exactly the two positions Topic 1 flagged as wrong — and reaches 4 by the final iteration, matching the earlier total exactly.

> <font color='#b45309'>**Common mistake**</font> Trying to trace a loop only by reading the code, without writing down the variable's value after each line. A trace is a prediction you can be wrong about; printing `before` and after values, like this Example does, is what catches a wrong prediction before the code ships.

### <font color='purple'>Quiz 4</font>

**Question:** While tracing the Example's loop, at which iteration does `running_score` first stay the same instead of increasing?

**Options:**
- A) i=1
- B) i=4
- C) i=6
- D) i=3

**Correct Answer:** D

**Explanation:**
- **A)** At i=1, `s` and `k` both equal "B," so `running_score` rises from 0 to 1 — it does change.
- **B)** At i=4, both are "D," so the score rises from 2 to 3 — this iteration also changes.
- **C)** i=6 also holds steady, but it is the second such iteration, not the first.
- **D)** Correct. At i=3, `s` is "D" and `k` is "C" — a mismatch — so `running_score` stays at 2, the first iteration in the trace where it does not increase.

---

## <font color='blue'>Closing: Outcome & Summary</font> `15 min`

> <font color='purple'>**1. Going back to the Problem Statement: can this grading loop handle more submissions than a tired mentor could manage by hand?**</font>

Yes — the `for` loop in Topic 1 runs the same comparison exactly 6 times per submission, every time, regardless of how many submissions come in.

> <font color='purple'>**2. And does every loop in this session actually terminate on its own?**</font>

```python
summary = {
    "for_loop_grades_every_question": True,
    "while_loop_needs_idx_to_change": True,
    "break_exits_the_whole_loop": True,
    "continue_skips_one_iteration": True,
    "trace_matched_topic_1_score": True,
}
print(summary)
```

**Output**

```
{'for_loop_grades_every_question': True, 'while_loop_needs_idx_to_change': True, 'break_exits_the_whole_loop': True, 'continue_skips_one_iteration': True, 'trace_matched_topic_1_score': True}
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1-7** restate each Topic's checked fact as a flag, including Topic 2's reminder that a `while` loop only terminates when its checked condition actually changes.

### <font color='green'>Outcome</font>

| | The Problem Statement's manual grading | Today's looped grading |
|:--|:-:|:-:|
| Questions checked per submission | However many a tired mentor remembers to check | Exactly 6, every time, via `for i in range(len(answer_key))` |
| Blank answers | Miscounted by eye | Skipped cleanly with `continue` |
| An early "STOP" marker | Graded past by accident | Caught immediately with `break` |
| Trusting the final score | Taken on faith | Traced line by line, confirmed to match |

> <font color='green'>**Therefore,**</font> QuizWhiz's grading no longer depends on a mentor's attention span — a `for` loop checks every question, a `while` loop only runs as long as its condition holds, and `break`/`continue` decide exactly what gets skipped versus what ends grading outright.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll: a 6-question quiz makes the grading decision exactly 6 times, once per question — precisely what Topic 1's loop does.

### <font color='green'>Summary</font>

| Learning objective | Takeaway |
|:--|:--|
| Write a for loop over a sequence | `for i in range(len(x))` or `for ch in x` runs the loop body once per item, in order |
| Predict which branch of a conditional executes | Only one of `if`/`else` runs per iteration; evaluating the condition is not the same as taking a branch |
| Write a while loop that terminates on a condition | The loop checks its condition before every pass, and stops the first time it comes back false |
| Identify the condition that prevents termination | If nothing in the loop body changes the value the condition checks, that condition never goes false |
| Apply break and continue | `break` exits the whole loop immediately; `continue` skips only the rest of the current iteration |
| Trace a variable through loop iterations | Printing a value before and after each iteration turns a guess about a loop into a checkable fact |
| **Practical value** | This is exactly what makes a grading script trustworthy enough to run on submissions nobody checked by hand |

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
