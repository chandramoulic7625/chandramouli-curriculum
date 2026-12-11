# <font color='#1d4ed8'>Lecture Script: Dictionaries, JSON, Tuples and Sets</font>

---

## <font color='blue'>Agenda</font>

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Store facts as key-value pairs | Build a dictionary of key-value pairs, retrieving a value by its key<br>Retrieve a dictionary value with get, supplying a fallback for a missing key | 30 |
| 2 | Check membership, the fast way | Write a membership test using the in operator on a list and a dictionary | 25 |
| 3 | Pack values together, then take them apart | Write a tuple and unpack it into named variables<br>Build a set to remove duplicate values from a list | 30 |
| 4 | JSON is just nested Python | Classify JSON values by the Python types they become when parsed | 20 |
| — | Closing: Outcome & Summary | | 15 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> All code runs in one Google Colab notebook, top to bottom; later cells reuse variables from earlier cells, so run them in order.

---

## <font color='blue'>Scenario</font>

QuizWhiz, the course's invented ed-tech practice company, now needs to look learners up by ID instead of scanning a list, check who is already registered, bundle a learner's details together, clear out accidental duplicate sign-ups, and read the JSON its registration API sends back.

| What QuizWhiz needs | What this session teaches |
|:--|:--|
| Look up a learner's score by ID instantly | Dictionaries |
| Bundle an ID, name and score as one unit | Tuples |
| Remove IDs entered twice by mistake | Sets |
| Read the API's JSON response correctly | JSON-to-Python type mapping |

> <font color="red">**🎯 Instructor Note**</font> All learner IDs, scores and JSON samples are invented for this exercise.

---

## <font color='blue'>Problem Statement</font>

A new teammate at QuizWhiz is given a list of 500 learner scores and asked to find one specific learner's score "quickly." He writes a loop that checks every item one at a time. It works, but it feels wrong for something this simple.

> <font color='purple'>**Is scanning a list really the only way to look something up by its ID?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "If you had 500 learner scores and needed one learner's score right now, would you still reach for a list?" Give learners 30 seconds to respond in chat. Reveal the answer in the Closing.

---

## <font color='blue'>What We Will Use</font>

| Tool | What it does | Used for |
|:--|:--|:--|
| `{}` / `dict()` | Stores key-value pairs | looking a score up by learner ID |
| `.get(key, default)` | Looks up a key safely, returning a fallback if missing | handling an unregistered ID without crashing |
| `in` | Tests whether a value exists in a list, or a key exists in a dictionary | checking registration status |
| `()` + unpacking | Packs several values into one tuple, then splits them into named variables | bundling (id, name, score) together |
| `set()` | Stores only unique values, dropping duplicates | cleaning a list of repeated sign-ups |
| `json.loads()` | Parses a JSON string into Python objects | reading an API response |

> <font color='#b45309'>**Watch out for**</font>
> - `in` on a dictionary checks its **keys** by default, not its values — a value that is clearly present can still test `False`.
> - A tuple's values can be unpacked into named variables only if the count on both sides matches exactly.
> - `set()` drops duplicates but does not preserve the original order of first appearance.

---

## <font color='blue'>How: Walking Through Dictionaries, Membership, Tuples, Sets and JSON</font>

```mermaid
flowchart LR
    A["Topic 1<br>Store facts as key-value pairs"] --> B["Topic 2<br>Check membership, the fast way"]
    B --> C["Topic 3<br>Pack values together, then take them apart"]
    C --> D["Topic 4<br>JSON is just nested Python"]
    D --> E["Closing<br>Was the loop ever necessary?"]
    style A fill:#dbeafe,stroke:#2563eb
    style B fill:#fef3c7,stroke:#d97706
    style C fill:#dcfce7,stroke:#16a34a
    style D fill:#ede9fe,stroke:#7c3aed
    style E fill:#fee2e2,stroke:#dc2626
```

---

## <font color='blue'>Topic 1: Store Facts as Key-Value Pairs</font> `30 min`

> <font color='purple'>**Instead of a list the teammate has to scan, what if each score were stored under its own learner ID?**</font>

### <font color='green'>Example: build a dictionary and look a score up by ID</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the score printed is exactly the one stored under that ID, with no scanning involved.

```python
scores = {"QW-2026-0101": 82, "QW-2026-0102": 91, "QW-2026-0103": 74}
print(scores["QW-2026-0102"])
```

**Output**

```
91
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Builds a dictionary with three learner IDs as keys and their scores as values.
- **Line 2** Looks up the score for one specific ID directly, with no loop.

> <font color='green'>**Result**</font> `scores["QW-2026-0102"]` goes straight to the value stored under that key — this is what replaces the teammate's scanning loop.

### <font color='green'>Extending it: looking up an ID that might not exist</font>

> <font color='purple'>**What happens if someone asks for a learner ID that was never registered?**</font>

```python
print(scores.get("QW-2026-0109", "not registered"))
print(scores.get("QW-2026-0101", "not registered"))
```

**Output**

```
not registered
82
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Uses `.get()` with a fallback value, for an ID that is not in the dictionary.
- **Line 2** Uses the same `.get()` for an ID that does exist.

> <font color='green'>**Result**</font> `scores["QW-2026-0109"]` directly would crash with a `KeyError`; `.get()` with a fallback never crashes, returning the fallback instead.

> <font color='#b45309'>**Common mistake**</font> Using `scores[id]` directly on an ID that might not exist, instead of `.get()` with a fallback, and crashing the whole program over one missing lookup.

### <font color='purple'>Quiz 1</font>

**Question:** Why does `scores.get("QW-2026-0109", "not registered")` never crash, while `scores["QW-2026-0109"]` does?

**Options:**
- A) `.get()` secretly creates the missing key before reading it
- B) `.get()` returns the given fallback value when the key is missing, instead of raising an error
- C) Square-bracket lookup only works on lists, never on dictionaries
- D) `.get()` and square-bracket lookup always return the exact same thing

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: `.get()` never modifies the dictionary; it only reads from it.
- **B)** Correct: this is exactly `.get()`'s purpose — a safe lookup that falls back instead of crashing.
- **C)** Wrong: square-bracket lookup works on both, but on a dictionary it raises `KeyError` for a missing key.
- **D)** Wrong: they return the same thing only when the key exists; Topic 1's own example shows them differing for a missing key.

---

## <font color='blue'>Topic 2: Check Membership, the Fast Way</font> `25 min`

> <font color='purple'>**Before looking up a score, QuizWhiz first needs to know: is this learner even registered?**</font>

### <font color='green'>Example: checking membership in a list</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `True` for a registered ID, `False` for one that was never added.

```python
registered_ids = ["QW-2026-0101", "QW-2026-0102", "QW-2026-0103"]
print("QW-2026-0101" in registered_ids)
print("QW-2026-0105" in registered_ids)
```

**Output**

```
True
False
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Builds a plain list of registered IDs.
- **Line 2–3** Tests membership of a registered and an unregistered ID.

> <font color='green'>**Result**</font> `in` on a list checks every item until it finds a match or runs out — exactly the scanning the teammate was already doing, just written in one line.

### <font color='green'>Extending it: `in` on a dictionary checks keys, not values</font>

> <font color='purple'>**`scores` already holds every registered ID as a key. Does checking `91 in scores` tell us anything about who scored 91?**</font>

```python
print("QW-2026-0101" in scores)
print(91 in scores)
print(91 in scores.values())
```

**Output**

```
True
False
True
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Tests whether an ID is a key in `scores` — it is.
- **Line 2** Tests whether `91` itself is a key in `scores` — it is not; `91` is a value, not a key.
- **Line 3** Tests whether `91` is among the dictionary's values instead.

> <font color='green'>**Result**</font> `in` on a dictionary checks its keys by default. To test a value instead, `.values()` has to be checked explicitly — a genuinely easy mistake to make.

### <font color='purple'>Quiz 2</font>

**Question:** `scores = {"QW-2026-0102": 91}`. Why does `91 in scores` return `False`?

**Options:**
- A) `91` is not a valid Python value
- B) `in` on a dictionary tests its keys by default, and `91` is a value, not a key
- C) Dictionaries cannot store the number 91
- D) `in` always returns `False` on dictionaries

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: `91` is a perfectly ordinary integer.
- **B)** Correct: this is exactly the behaviour Topic 2 demonstrated — `in` checks keys unless `.values()` is used.
- **C)** Wrong: the dictionary clearly stores 91, as its value for that key.
- **D)** Wrong: `"QW-2026-0102" in scores` returned `True` in the same example.

---

## <font color='blue'>Topic 3: Pack Values Together, Then Take Them Apart</font> `30 min`

> <font color='purple'>**A learner's ID, name and score belong together. How do you bundle them as one unit?**</font>

### <font color='green'>Example: build a tuple and unpack it</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: each of the three tuple values lands in its matching variable name, in order.

```python
learner = ("QW-2026-0102", "Aditi", 91)
learner_id, name, score = learner
print(name, score)
```

**Output**

```
Aditi 91
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Builds a tuple holding one learner's ID, name and score together.
- **Line 2** Unpacks the tuple into three separate named variables, in the same order.
- **Line 3** Prints two of the three unpacked variables.

> <font color='green'>**Result**</font> Unpacking assigns each tuple position to a name — `learner_id`, `name`, and `score` — so the bundle can be read without repeatedly indexing `learner[0]`, `learner[1]`, `learner[2]`.

### <font color='green'>Extending it: a set removes the duplicate sign-ups</font>

> <font color='purple'>**The sign-up form was submitted twice by two learners. How do we get the list down to only the unique IDs?**</font>

```python
entered_ids = ["QW-2026-0101", "QW-2026-0102", "QW-2026-0101", "QW-2026-0103", "QW-2026-0102"]
unique_ids = set(entered_ids)
print(len(entered_ids), len(unique_ids))
print(sorted(unique_ids))
```

**Output**

```
5 3
['QW-2026-0101', 'QW-2026-0102', 'QW-2026-0103']
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Lists 5 submitted IDs, with 2 IDs each submitted twice.
- **Line 2** Converts the list to a set, which can only hold unique values.
- **Line 3** Prints the original count (5) against the unique count (3).
- **Line 4** Prints the 3 unique IDs, sorted for a readable order.

> <font color='green'>**Result**</font> `set(entered_ids)` collapsed 5 submissions down to 3 unique IDs in one step — no loop, no manual duplicate-checking.

> <font color='#b45309'>**Common mistake**</font> Assuming `set()` preserves the original order of first appearance — it does not; sort or otherwise re-order the result if order matters.

### <font color='purple'>Quiz 3</font>

**Question:** `entered_ids` has 5 items with 2 duplicates. What does `len(set(entered_ids))` return, and why?

**Options:**
- A) 5, because sets always keep every item
- B) 3, because a set stores each distinct value only once, collapsing the 2 duplicate pairs
- C) 0, because converting a list to a set always empties it
- D) 2, counting only the IDs that were duplicated

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: this is precisely what a set does not do — it is defined by storing only unique values.
- **B)** Correct: with 3 distinct IDs among the 5 entries, the set holds exactly 3 items.
- **C)** Wrong: Topic 3's own output shows 3 items remaining, not 0.
- **D)** Wrong: a set counts every distinct value present, not only the ones that happened to repeat.

---

## <font color='blue'>Topic 4: JSON Is Just Nested Python</font> `20 min`

> <font color='purple'>**QuizWhiz's registration API replies with a block of JSON text. What does that text actually become once Python reads it?**</font>

### <font color='green'>Example: parse a JSON response and inspect its types</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the JSON object becomes a dict, and `true` / `null` turn into Python's `bool` and `NoneType`.

```python
import json

response_text = '{"id": "QW-2026-0104", "score": 88, "passed": true, "badges": null}'
data = json.loads(response_text)
print(type(data), type(data["score"]), type(data["passed"]), type(data["badges"]))
```

**Output**

```
<class 'dict'> <class 'int'> <class 'bool'> <class 'NoneType'>
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Imports the `json` module.
- **Line 3** Writes a JSON-formatted string, exactly as an API might send it.
- **Line 4** Parses it into Python objects with `json.loads()`.
- **Line 5** Prints the Python type of the whole object and three of its fields.

> <font color='green'>**Result**</font> The JSON object becomes a Python `dict`; `88` becomes an `int`; `true` becomes a Python `bool`; and `null` becomes `None` — JSON's own types map directly onto familiar Python ones.

### <font color='green'>Extending it: a JSON array becomes a Python list</font>

> <font color='purple'>**What if a field in the JSON is itself a list of values, like a learner's quiz answers?**</font>

```python
response_text2 = '{"id": "QW-2026-0104", "answers": [1, 0, 1]}'
data2 = json.loads(response_text2)
print(type(data2["answers"]), data2["answers"][0], type(data2["answers"][0]))
```

**Output**

```
<class 'list'> 1 <class 'int'>
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Writes a JSON string whose `"answers"` field is itself a JSON array.
- **Line 2** Parses it.
- **Line 3** Prints the type of the `answers` field, its first item, and that item's type.

> <font color='green'>**Result**</font> A JSON array becomes a Python `list`, and the numbers inside it become ordinary Python `int`s — nesting in JSON maps directly onto nested dicts and lists in Python, with no special handling needed.

### <font color='purple'>Quiz 4</font>

**Question:** After `data = json.loads('{"passed": true}')`, what Python type is `data["passed"]`?

**Options:**
- A) `str`, since it came from parsing text
- B) `bool`
- C) `dict`
- D) It depends on the API that sent it

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: `json.loads()` converts JSON's `true`/`false` into Python's actual `bool` type, not a string.
- **B)** Correct: this is exactly what Topic 4's example showed for the `"passed"` field.
- **C)** Wrong: `dict` is the type of the outer JSON object, not of the single `true` value inside it.
- **D)** Wrong: JSON's type rules are fixed regardless of which API produced the text.

---

## <font color='blue'>Closing: Outcome & Summary</font> `15 min`

Back to the problem: did the teammate's scanning loop ever need to exist?

> <font color='purple'>**1. What replaced the scanning loop entirely?**</font>

Topic 1 showed it: `scores[learner_id]` looks a score up directly by key, and `.get()` handles a missing ID safely.

> <font color='purple'>**2. How does checking "is this learner registered" connect to that?**</font>

Topic 2 showed `in` works on both lists and dictionaries — but on a dictionary it checks keys, a distinction that catches almost everyone once.

> <font color='purple'>**3. What about bundling and cleaning the data itself?**</font>

Topic 3 showed tuples bundle an ID, name and score together, and sets collapse duplicate sign-ups in one line; Topic 4 showed the API's JSON response parses directly into the same dicts, lists, and plain values already in use.

### <font color='green'>Outcome</font>

| | The teammate's approach | Today's approach |
|:--|:--|:--|
| Look up one learner's score | Loop through every item | `scores[learner_id]` |
| Check if a learner is registered | Loop through every item | `learner_id in registered_ids` |
| Remove duplicate sign-ups | Manual duplicate-checking | `set(entered_ids)` |

> <font color='green'>**Therefore,**</font> the scanning loop was never necessary for a lookup by ID — a dictionary does that in one step, and the same shift from "loop through everything" to "ask directly" runs through membership tests, tuples, and sets alike.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll: no — with 500 scores keyed by ID, a dictionary lookup replaces the loop entirely, with no scanning at all.

### <font color='green'>Summary</font>

| Learning objective | Takeaway |
|:--|:--|
| Build a dictionary and retrieve by key | `scores[key]` looks a value up directly, with no loop |
| Retrieve safely with get | `.get(key, default)` never crashes on a missing key |
| Membership test with in | `in` scans a list, but checks keys by default on a dictionary |
| Tuple and unpacking | `a, b, c = some_tuple` splits a bundled value into named variables |
| Set to remove duplicates | `set(a_list)` collapses a list down to its unique values in one step |
| Classify JSON value types | JSON objects, arrays, numbers, booleans and null map directly onto Python dicts, lists, ints, bools, and None |
| **Practical value** | Knowing which built-in structure fits a task — lookup, membership, bundling, or deduplication — turns a dozen lines of looping into one clear line |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
