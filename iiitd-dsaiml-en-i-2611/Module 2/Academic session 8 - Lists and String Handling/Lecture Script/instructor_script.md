# Instructor Reference: Session 4.2 — Lists and String Handling

Duration: 85 min teaching + 2 × 5-min breaks + 25 min final block (Common Mistakes 10 + Recap 15) = 120 min
Domain: Coding | Tools: Google Colab (Python 3) | Prior: Functions, Reusable Code and Reading Classes | Next: Dictionaries, JSON, Tuples and Sets | Visual load: Medium

**Goal:** Give learners the core moves for the two collections they'll touch most — lists of numbers and strings of text: pick items out, slice ranges, grow and rank a list, and clean messy text.

**Student profile:** A beginner who can write functions and read a simple class, and has seen a list (`self.scores = []`) and string methods (`.upper()`) without being taught how they work.

**Key outcome:** Each learner can pull the top 3 scores from a QuizWhiz score list, extract the year from a learner ID, and normalise a messy name like `"   rIYa  "` to `"Riya"`.

| LO_ID | Learning Outcome | Segment |
|---|---|---|
| PYDS-002 | Write a list and access its elements using positive and negative indexing | 1 |
| PYDS-003 | Extract a sub-list using slice notation with start, stop and step | 2 |
| PYDS-004 | Apply append and extend to add items to the end of a list | 3 |
| PYDS-007 | Apply sorted to order a list, controlling direction with the reverse flag | 3 |
| PY-010 | Extract a substring using indexing and slicing | 4 |
| PY-009 | Apply string methods to normalise casing and whitespace in a text value | 5 |

| Block | Minutes | Running total |
|---|---|---|
| Segment 1 — Lists and indexing | 17 | 17 |
| Segment 2 — List slicing | 17 | 34 |
| Break 1 | 5 | 39 |
| Segment 3 — Append, extend and sorted | 17 | 56 |
| Segment 4 — String indexing and slicing | 17 | 73 |
| Break 2 | 5 | 78 |
| Segment 5 — String methods: casing and whitespace | 17 | 95 |
| Segment 6 — Common Mistakes | 10 | 105 |
| Segment 7 — Session Recap and Quiz | 15 | 120 |

Running example: **QuizWhiz** (the course's invented ed-tech practice company). Today: one quiz's six scores, learner IDs like `QW-2026-0142`, and names typed carelessly into a sign-up form.

All code runs top to bottom in **one Colab notebook**; later cells reuse `scores` from earlier cells, so run them in order.

---

## SEGMENT 1 — Lists and Indexing `(17 min)`

> Instructor note: In "Functions, Reusable Code and Reading Classes", `Learner` stored `self.scores = []` and used `.append()`. Reference it; today we teach lists properly.

**Hook-in** `(30 sec)`
"Last session, Riya's scores lived in `self.scores` — a list we never really explained. Today we open it up. First question: how do you get *just* the third score out of it?"

**Concept** `(4 min)`
Think of a row of numbered lockers in a school corridor. The lockers are in a fixed order, each holds one item, and you open one by its number. Locker numbering here starts at 0, and you can also count backwards from the end: the last locker is −1.

**A list is an ordered, changeable collection written in square brackets, `[72, 85, 64]`; indexing gets one element by its position, starting at 0 from the front or −1 from the back.**

Why it matters: almost every dataset you'll touch — scores, prices, names — starts as a list, and indexing is how you reach a single item in it.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  A["72<br/>index 0<br/>index -6"] --- B["85<br/>1 / -5"] --- C["64<br/>2 / -4"] --- D["90<br/>3 / -3"] --- E["58<br/>4 / -2"] --- F["77<br/>5 / -1"]
```

> **Say while pointing:** "Every box has two addresses — count from the left starting at 0, or from the right starting at −1 — and both point to the same score."

**Implementation / Demonstration** `(7 min)`

```python
scores = [72, 85, 64, 90, 58, 77]
print(scores[0])
print(scores[3])
print(scores[-1])
print(scores[-2])
print(len(scores))
```

Expected:
```
72
90
77
58
6
```

Then deliberately go one step too far:

```python
print(scores[6])
```

Expected:
```
IndexError: list index out of range
```

Explain: 6 items means valid indexes are 0 to 5 (or −1 to −6). The last index is always `len(scores) - 1`.

**Key point**
**Indexes start at 0 from the front and −1 from the back; the last valid positive index is `len(list) - 1`.**

**Room check** `(30 sec)`
> **Ask:** "Using `scores = [72, 85, 64, 90, 58, 77]`, what is `scores[-3]`?"
> **Answer:** `90` — counting from the back: 77 is −1, 58 is −2, 90 is −3.

**Student try** `(3 min)`
Create `weekly = [12, 18, 9, 22, 15]` (daily attendance). Print the first day, the last day using a negative index, and the second-last day.
Success: Your cell prints `12`, `15`, `22`.

---

## SEGMENT 2 — List Slicing with Start, Stop and Step `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 1 we pulled out one score at a time. The quiz report needs the *first three* scores, and a reviewer wants every *other* score. Indexing three times is clumsy — slicing does it in one go."

**Concept** `(4 min)`
Cutting a slice of a long loaf of bread: you say where to start cutting and where to stop, and you get everything in between. Want every second slice for a sandwich platter? You add a step.

**A slice `list[start:stop:step]` returns a new list of elements from `start` up to but not including `stop`, taking every `step`-th item; any part left blank uses its default (start = beginning, stop = end, step = 1).**

Why it matters: slicing pulls out top-N results, recent records or samples in one expression, without loops — and the "stop is excluded" rule is the most common off-by-one bug.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  L["scores = [72, 85, 64, 90, 58, 77]"] --> S1["scores[1:4]<br/>→ [85, 64, 90]<br/>(index 4 excluded)"]
  L --> S2["scores[::2]<br/>→ [72, 64, 58]<br/>(every 2nd)"]
  L --> S3["scores[::-1]<br/>→ reversed"]
```

> **Say while pointing:** "Look at the top branch — 1 to 4 gives three items, not four, because the stop index is never included."

**Implementation / Demonstration** `(7 min)`

```python
scores = [72, 85, 64, 90, 58, 77]
print(scores[1:4])
print(scores[:3])
print(scores[3:])
print(scores[::2])
print(scores[::-1])
```

Expected:
```
[85, 64, 90]
[72, 85, 64]
[90, 58, 77]
[72, 64, 58]
[77, 58, 90, 64, 85, 72]
```

Narrate: `[:3]` = "first three"; `[3:]` = "from index 3 to the end"; `[::2]` = every second item; `[::-1]` = a negative step walks backwards, reversing the list. The original `scores` is unchanged — a slice is a new list.

**Key point**
**`start` is included, `stop` is excluded, `step` skips — and a slice always returns a new list.**

**Room check** `(30 sec)`
> **Ask:** "How many items does `scores[2:5]` return, and what are they?"
> **Answer:** Three items — `[64, 90, 58]` (indexes 2, 3, 4; index 5 is excluded).

**Student try** `(3 min)`
Using `scores`, print the last three scores with a negative start, and every other score starting from index 1.
Success: Your cell prints `[90, 58, 77]` and `[85, 90, 77]`.

---

## Break 1 `(5 min)`

Re-entry hook: "Two late submissions just arrived, and the leaderboard needs the top three. After the break: growing a list and ranking it."

---

## SEGMENT 3 — Adding with append and extend, Ranking with sorted `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 2, our list was fixed at six scores. Real lists grow — Riya's `add_score` used `.append()` last session. Today: one score versus several scores at once, and then the leaderboard."

**Concept** `(4 min)`
A queue at a ticket counter: `append` is one new person joining at the end. `extend` is a whole family of three joining at the end, each standing in line separately. And `sorted` is a teacher lining students up by height on a photocopy of the register — the original register is untouched.

**`list.append(item)` adds one item to the end of the list; `list.extend(other_list)` adds each item of another list to the end; `sorted(list, reverse=False)` returns a new list in ascending order, or descending when `reverse=True`, leaving the original unchanged.**

Why it matters: data arrives in batches (`extend`) or one record at a time (`append`), and ranking (`sorted` with `reverse=True`) is how leaderboards and top-N reports are built.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  S["[72, 85, 64, 90, 58, 77]"] --> A["append(81)<br/>→ ... 77, 81]"]
  A --> E["extend([66, 93])<br/>→ ... 81, 66, 93]"]
  E --> R["sorted(..., reverse=True)<br/>→ [93, 90, 85, ...] new list"]
```

> **Say while pointing:** "The first two arrows change the same list in place; the last arrow produces a brand-new ranked list and leaves the original as it was."

**Implementation / Demonstration** `(7 min)`

```python
scores = [72, 85, 64, 90, 58, 77]
scores.append(81)
print(scores)
late = [66, 93]
scores.extend(late)
print(scores)
print(len(scores))
```

Expected:
```
[72, 85, 64, 90, 58, 77, 81]
[72, 85, 64, 90, 58, 77, 81, 66, 93]
9
```

Show what goes wrong when you `append` a list:

```python
test = [72, 85]
test.append([66, 93])
print(test, len(test))
```

Expected:
```
[72, 85, [66, 93]] 3
```

Now rank (continue in the same notebook, using the 9-score list):

```python
ranked = sorted(scores, reverse=True)
print(ranked)
print(ranked[:3])
print(sorted(scores))
print(scores)
```

Expected:
```
[93, 90, 85, 81, 77, 72, 66, 64, 58]
[93, 90, 85]
[58, 64, 66, 72, 77, 81, 85, 90, 93]
[72, 85, 64, 90, 58, 77, 81, 66, 93]
```

Point out: `sorted(...)` + a slice `[:3]` = the top-3 leaderboard. The last line proves `scores` itself is still in arrival order.

**Key point**
**`append` adds one item, `extend` adds each item of a list, and `sorted(..., reverse=True)` gives a new high-to-low ranking without touching the original.**

**Room check** `(30 sec)`
> **Ask:** "`names = ["Riya"]` then `names.append(["Arjun", "Kabir"])`. What is `len(names)`?"
> **Answer:** `2` — `append` added the whole list as one item. `extend` would have given 3.

**Student try** `(3 min)`
Start with `new_scores = [55, 70]`. Append 88, extend with `[91, 47]`, print the list, then print the top two scores using `sorted` with `reverse=True` and a slice.
Success: Your cell prints `[55, 70, 88, 91, 47]` and `[91, 88]`.

---

## SEGMENT 4 — String Indexing and Slicing `(17 min)`

**Hook-in** `(30 sec)`
"Everything you just did with lists works on text too. QuizWhiz learner IDs look like `QW-2026-0142`. The finance team wants the year and the serial number pulled out. Same square brackets, same rules."

**Concept** `(4 min)`
A car number plate like `BR-01-AB-1234`: the first two letters tell you the state, the middle part the district, the last four digits the vehicle. Because the format is fixed, you can read each part by its position without searching.

**A string is an ordered sequence of characters, so indexing (`text[0]`) gets one character and slicing (`text[start:stop]`) extracts a substring using exactly the same start-included, stop-excluded rules as lists.**

Why it matters: IDs, dates, codes and phone numbers often have fixed formats — slicing pulls out the part you need in one line.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  ID["QW-2026-0142"] --> P["[:2] → 'QW'<br/>prefix"]
  ID --> Y["[3:7] → '2026'<br/>year"]
  ID --> N["[-4:] → '0142'<br/>serial"]
```

> **Say while pointing:** "One ID on the left, three slices on the right — the middle one starts at index 3 because the dash at index 2 is skipped."

**Implementation / Demonstration** `(7 min)`

```python
learner_id = "QW-2026-0142"
print(learner_id[:2])
print(learner_id[3:7])
print(learner_id[-4:])
print(learner_id[0])
```

Expected:
```
QW
2026
0142
Q
```

Count it on screen: `Q`=0, `W`=1, `-`=2, `2`=3, `0`=4, `2`=5, `6`=6, `-`=7 → `[3:7]` is indexes 3 to 6 = `2026`.

Then show that strings can't be edited in place:

```python
t = "hello"
t[0] = "H"
```

Expected:
```
TypeError: 'str' object does not support item assignment
```

Explain: unlike lists, strings are immutable — to "change" one, you build a new string (which is what the methods in Segment 5 do).

**Key point**
**Slice strings exactly like lists — start included, stop excluded — but remember strings can't be changed in place.**

**Room check** `(30 sec)`
> **Ask:** "What does `"QW-2026-0142"[8:]` return?"
> **Answer:** `"0142"` — index 8 is the first digit after the second dash, through to the end.

**Student try** `(3 min)`
Given `course_code = "DSAIML-EN-2611"`, print the two-letter track (`EN`) using a positive slice and the batch number (`2611`) using a negative slice.
Success: Your cell prints `EN` (from `course_code[7:9]`) and `2611` (from `course_code[-4:]`).

---

## Break 2 `(5 min)`

Re-entry hook: "Slicing works when text is neat. The sign-up form isn't — people type `'   rIYa  SHARMA  '`. After the break: the string methods that clean that up."

---

## SEGMENT 5 — String Methods: Normalising Casing and Whitespace `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 4 we saw strings can't be edited in place. So how do we fix a name typed with random capitals and extra spaces? We ask the string for a *cleaned copy* — that's what string methods return."

**Concept** `(4 min)`
A tailor gets cloth in every shape and size and trims each piece to a standard pattern before stitching. Data from forms is the same: it arrives in every casing and spacing, and you trim it to one standard before you count or compare.

**String methods are built-in actions called on a string with a dot, such as `.strip()` to remove spaces from both ends and `.lower()`, `.upper()` or `.title()` to standardise casing; each returns a new string and leaves the original unchanged.**

Why it matters: `"Riya"`, `"RIYA"` and `"  riya "` look like three different people to Python — normalising first is what makes counting, matching and joining data correct.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  R["'   rIYa  SHARMA  '"] --> S[".strip()<br/>'rIYa  SHARMA'"]
  S --> T[".title()<br/>'Riya  Sharma'"]
  S --> L[".lower()<br/>'riya  sharma'"]
```

> **Say while pointing:** "Methods chain left to right — `strip` first removes the outer spaces, then the casing method works on what's left."

**Implementation / Demonstration** `(7 min)`

Example 1 — chain methods on one name:

```python
raw = "   rIYa  SHARMA  "
print(repr(raw.strip()))
print(raw.strip().title())
print(raw.strip().lower())
```

Expected:
```
'rIYa  SHARMA'
Riya  Sharma
riya  sharma
```

Point out: `repr` shows the quotes so you can see the spaces are gone from both ends — but the double space *inside* the name remains. `.strip()` only trims the ends.

Example 2 — normalise a list of sign-ups (loop from Session 3.2 + `append` from Segment 3):

```python
entries = ["  Riya ", "RIYA", "riya", "Arjun  "]
clean = []
for e in entries:
    clean.append(e.strip().lower())
print(clean)
print(clean.count("riya"))
```

Expected:
```
['riya', 'riya', 'riya', 'arjun']
3
```

Before cleaning, Python saw 4 different values; after cleaning, it correctly counts 3 sign-ups from Riya.

Example 3 — clean and check an email:

```python
email = "  Riya.Sharma@QuizWhiz.in "
e = email.strip().lower()
print(e)
print(e.replace("quizwhiz.in", "quizwhiz.com"))
print(e.startswith("riya"), e.endswith(".in"))
```

Expected:
```
riya.sharma@quizwhiz.in
riya.sharma@quizwhiz.com
True True
```

Also worth knowing: `.replace(old, new)`, `.startswith()` and `.endswith()` follow the same pattern — called with a dot, returning a new value.

**Key point**
**Normalise text before you compare it: `.strip()` for the ends, one casing method for everything — and save the result, because the original never changes.**

**Room check** `(30 sec)`
> **Ask:** "After `name = "  Kabir "` and then `name.strip()` on its own line, what does `print(repr(name))` show?"
> **Answer:** `'  Kabir '` — the method returned a cleaned copy that wasn't saved. You need `name = name.strip()`.

**Student try** `(3 min)`
Clean `"  kabir MEHTA  "` into `"Kabir Mehta"` using a chain of two string methods, and print it.
Success: Your cell prints `Kabir Mehta` using `.strip().title()`.

---

## SEGMENT 6 — Common Mistakes `(10 min)`

### Mistake 1: Off-by-one with the last index

**Wrong:** `scores[len(scores)]`
**Right:** `scores[len(scores) - 1]` or simply `scores[-1]`
**Why it matters:** `IndexError: list index out of range` — indexes stop at `len - 1`.

### Mistake 2: Forgetting the stop index is excluded (live room check)

> **Ask:** "A learner wants scores at indexes 1 and 2 and writes `scores[1:2]`. What do they get, and what's the fix?"
> **Answer:** `[85]` — only index 1, because stop is excluded. The fix is `scores[1:3]`, which gives `[85, 64]`.

### Mistake 3: Using `append` when you meant `extend`

**Wrong:** `scores.append([66, 93])` → the list gains one nested item `[66, 93]`.
**Right:** `scores.extend([66, 93])` → the list gains two separate scores.
**Why it matters:** Nested lists break `sorted`, `sum` and counts later.

### Mistake 4: Saving the result of `.sort()` instead of using `sorted()`

**Wrong:**
```python
x = [3, 1, 2]
y = x.sort()
print(y, x)
```
Expected:
```
None [1, 2, 3]
```
**Right:** `y = sorted(x)` — returns a new sorted list.
**Why it matters:** `.sort()` reorders the list in place and returns `None`, so `y` ends up empty-handed.

### Mistake 5: Calling a string method without saving the result

**Wrong:** `raw.strip()` on its own line, then using `raw`.
**Right:** `raw = raw.strip()`
**Why it matters:** Strings are immutable; the cleaned copy is thrown away unless you assign it.

### Mistake 6: Expecting `.strip()` to fix inner spaces

**Wrong:** `"   rIYa  SHARMA  ".strip().title()` → `'Riya  Sharma'` (double space remains).
**Right:** `"   rIYa  SHARMA  ".strip().replace("  ", " ").title()` → `'Riya Sharma'`
**Why it matters:** `"Riya  Sharma"` and `"Riya Sharma"` won't match when you compare or de-duplicate names.

---

## SEGMENT 7 — Session Recap `(15 min)`

| Learning Outcome | What to Remember |
|---|---|
| Write a list and access its elements using positive and negative indexing | Index from 0 at the front, −1 at the back; last positive index is `len - 1`. |
| Extract a sub-list using slice notation with start, stop and step | `[start:stop:step]` — start included, stop excluded, step skips; `[::-1]` reverses. |
| Apply append and extend to add items to the end of a list | `append` adds one item; `extend` adds each item of another list. |
| Apply sorted to order a list, controlling direction with the reverse flag | `sorted(x, reverse=True)` returns a new high-to-low list; the original is unchanged. |
| Extract a substring using indexing and slicing | Strings slice exactly like lists, but can't be changed in place. |
| Apply string methods to normalise casing and whitespace | `.strip()` then one casing method, and save the result. |

**Building-program checkpoint (5 min):** In one cell, combine today's moves: clean the names `["  meera ", "ARJUN", " riya  "]` into title case with a loop and `append`, then print them sorted A–Z. Expected output: `['Arjun', 'Meera', 'Riya']`.

**Quick quiz (cold-call, 5 questions)**
1. What does `[10, 20, 30, 40][-1]` return?
2. What does `[10, 20, 30, 40][1:3]` return?
3. Which method adds every item of another list: `append` or `extend`?
4. What does `sorted([3, 9, 1], reverse=True)` return?
5. Name two string methods you'd chain to turn `"  PRIYA "` into `"Priya"`.

**Path forward:**
**Dictionaries, JSON, Tuples and Sets** — Lists and strings hold items in order, found by position. Next session we meet collections found by *name* instead: dictionaries that map a learner ID to their scores, the JSON format apps use to exchange that data, and tuples and sets for fixed records and unique values.

---

## SECTION 11: Instructor Companion Appendix

### Instructor Notes
- Run the whole notebook top to bottom before class: Segment 3's `sorted` outputs depend on `scores` having 9 items after `append` and `extend`.
- When explaining `[3:7]` on the learner ID, write the index under each character in a markdown cell — the visual count prevents most off-by-one confusion.
- `repr()` is used only to make spaces visible; one sentence is enough ("shows the string with its quotes").
- Common Q: "What's the difference between `sorted(x)` and `x.sort()`?" `sorted` returns a new list (today's LO); `.sort()` changes `x` in place and returns `None` (Mistake 4).
- Common Q: "Does `sorted` work on strings?" Yes, but capital letters sort before lowercase — `sorted(["meera", "Arjun", "riya", "Kabir"])` gives `['Arjun', 'Kabir', 'meera', 'riya']`, another reason to normalise casing first.

### Materials Checklist
- [ ] Fresh Colab notebook titled "4.2 Lists and Strings"
- [ ] All demo cells pre-written in a notes file
- [ ] Index diagram for `QW-2026-0142` in a markdown cell
- [ ] Zoom poll ready for the recap quiz

### Timing Contingencies
- If running short: skip Example 3 (email) in Segment 5 and the `TypeError` demo in Segment 4.
- If ahead: write a function `top_n(scores, n=3)` that returns `sorted(scores, reverse=True)[:n]` — linking back to default values from last session.

### Answer Key
- Segment 1 room check: `90`. Student try: `12`, `15`, `22`.
- Segment 2 room check: `[64, 90, 58]`. Student try: `[90, 58, 77]` and `[85, 90, 77]`.
- Segment 3 room check: `2`. Student try: `[55, 70, 88, 91, 47]` and `[91, 88]`.
- Segment 4 room check: `"0142"`. Student try: `EN` and `2611`.
- Segment 5 room check: `'  Kabir '`. Student try: `Kabir Mehta`.
- Recap checkpoint: `['Arjun', 'Meera', 'Riya']`.
- Quiz: 1. `40`. 2. `[20, 30]`. 3. `extend`. 4. `[9, 3, 1]`. 5. `.strip()` and `.title()` (or `.capitalize()`).

### Glossary
| Term | Meaning |
|---|---|
| List | An ordered, changeable collection in square brackets |
| Index | The position number of an item, starting at 0 (or −1 from the end) |
| Slice | A new list or string made from `[start:stop:step]` |
| `append` | Adds one item to the end of a list |
| `extend` | Adds each item of another list to the end |
| `sorted` | Returns a new list in order; `reverse=True` for descending |
| String | An ordered sequence of characters |
| Substring | A part of a string, extracted by slicing |
| Immutable | Cannot be changed in place (strings are immutable) |
| String method | A built-in action on a string, e.g. `.strip()`, `.lower()` |
| Normalise | Convert text to one standard form before comparing |
