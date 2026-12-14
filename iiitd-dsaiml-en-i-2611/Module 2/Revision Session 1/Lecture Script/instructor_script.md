# <font color='#1d4ed8'>Lecture Script: Revision Session 1 (Academic Sessions 5 to 10)</font>

---

## <font color='blue'>Agenda</font>

| Topic | What we revise | From | Minutes |
|:-:|:--|:--|:-:|
| 1 | Values, operators and branches | Session 5 | 15 |
| 2 | Loops and tracing | Session 6 | 20 |
| 3 | Functions, scope and classes | Session 7 | 20 |
| 4 | Lists and strings | Session 8 | 15 |
| 5 | Dictionaries, tuples, sets and JSON | Session 9 | 15 |
| 6 | NumPy arrays | Session 10 | 15 |
| 7 | One problem that uses everything | All | 10 |
| — | Closing: doubts and summary | | 10 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> This session comes before Evaluation I. It revises the Python sessions only (Academic Sessions 5 to 10) and adds no new syntax. Share the evaluation's format or marks only if the program team has confirmed them.

> <font color="red">**🎯 Instructor Note**</font> All code runs in one Google Colab notebook, top to bottom; later cells reuse variables from earlier cells, so run them in order.

---

## <font color='blue'>How to Run Each Topic</font>

| Step | What you do | What learners do |
|:-:|:--|:--|
| 1 | Show the recall table | Say which row feels weakest |
| 2 | Show the code without running it | Write the output in chat |
| 3 | Run it and compare | Explain any line they got wrong |
| 4 | Show "Spot the mistake" | Find the bug before you reveal it |
| 5 | Launch the quiz question | Answer on their own |

> <font color="red">**🎯 Instructor Note**</font> The predictions matter more than the explanations. If most of the class gets a block right, move on and use the time on a weaker topic.

---

## <font color='blue'>Scenario</font>

It is result day at QuizWhiz, the course's invented ed-tech practice company. Marks arrive as text, IDs are typed in different ways, some entries are repeated, and every learner is waiting for a result. Each topic today fixes one part of that.

> <font color='purple'>**Can you read a piece of code and say what it prints, without running it?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "Which of these six topics would you least like to be tested on tomorrow?" Give learners 30 seconds, and spend any spare minutes on the winner. All names, IDs and marks are invented for this exercise.

```mermaid
flowchart LR
    A["Topic 1<br>Values and branches"] --> B["Topic 2<br>Loops"]
    B --> C["Topic 3<br>Functions and classes"]
    C --> D["Topic 4<br>Lists and strings"]
    D --> E["Topic 5<br>Dictionaries, sets, JSON"]
    E --> F["Topic 6<br>NumPy"]
    F --> G["Topic 7<br>Result day: all together"]
    style A fill:#dbeafe,stroke:#2563eb
    style B fill:#fef3c7,stroke:#d97706
    style C fill:#dcfce7,stroke:#16a34a
    style D fill:#ede9fe,stroke:#7c3aed
    style E fill:#dbeafe,stroke:#2563eb
    style F fill:#fef3c7,stroke:#d97706
    style G fill:#fee2e2,stroke:#dc2626
```

---

## <font color='blue'>Topic 1: Values, Operators and Branches</font> `15 min`

### <font color='green'>Recall</font>

| Idea | Remember |
|:--|:--|
| Code cell and markdown cell | A code cell runs; a markdown cell only shows formatted text |
| Variable names | Say what the value is: `total_marks`, not `x`. No spaces, and don't start with a digit |
| Types | `int`, `float`, `str`, `bool`; check with `type()` |
| Conversion | `int("47")` gives `47`; `int(78.9)` cuts to `78` and does not round |
| Division | `/` gives a float, `//` the whole part, `%` the remainder |
| Logic | `=` assigns, `==` compares; `and` needs both sides true, `or` needs one |
| Branches | Python runs the first true branch and skips the rest |

### <font color='green'>Predict, then run</font>

```python
marks_text = "47"
marks = int(marks_text)
percent = marks / 60 * 100
print(type(marks_text).__name__, type(marks).__name__, type(percent).__name__)
print(marks // 10, marks % 10, int(percent))
```

**Output**

```
str int float
4 7 78
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** Marks arrive as text, so they are converted before any maths.
- **Line 3** 47 out of 60 is 78.33… Dividing with `/` always gives a float.
- **Line 5** `47 // 10` is 4, `47 % 10` is 7, and `int()` cuts 78.33 down to 78.

```python
attended = True
if percent >= 80 and attended:
    grade = "Distinction"
elif percent >= 60:
    grade = "Pass"
else:
    grade = "Retake"
print(grade)
```

**Output**

```
Pass
```

### <font color='green'>Spot the mistake</font>

```text
if percent >= 60:
    grade = "Pass"
elif percent >= 80:
    grade = "Distinction"
```

> <font color='#b45309'>**The bug**</font> Nobody can ever get a Distinction. A learner with 90% already matches the first branch, so Python never checks the second. Put the strictest condition first.

### <font color='purple'>Quiz 1</font>

**Question:** What does `print(17 // 5, 17 % 5)` show?

**Options:**
- A) `3.4 2`
- B) `2 3`
- C) `3 0`
- D) `3 2`

**Correct Answer:** D

**Explanation:**
- **A)** Wrong: 3.4 is the answer for `/`, not `//`.
- **B)** Wrong: these are the right numbers in the wrong order.
- **C)** Wrong: the remainder is 0 only when the number divides exactly.
- **D)** Correct: 5 goes into 17 three times, and 2 is left over.

---

## <font color='blue'>Topic 2: Loops and Tracing</font> `20 min`

### <font color='green'>Recall</font>

| Idea | Remember |
|:--|:--|
| `for` | Runs once for each item in a list, string or range |
| `while` | Runs as long as its condition is true |
| Stopping a `while` loop | Something inside the loop must change the condition |
| `break` | Leaves the whole loop |
| `continue` | Skips to the next item |
| Tracing | Write down the variable's value after every pass |

### <font color='green'>Trace it on paper, then run</font>

> <font color="red">**🎯 Instructor Note**</font> Draw three columns on the screen: `ans`, what happens, and `counted`. Fill in one row per item with the class before you run the cell.

```python
answers = ["A", "", "C", "STOP", "B"]
counted = 0
for ans in answers:
    if ans == "STOP":
        break
    if ans == "":
        continue
    counted += 1
    print(ans, counted)
print("total:", counted)
```

**Output**

```
A 1
C 2
total: 2
```

#### <font color='#c2410c'>Code Explanation</font>

| `ans` | What happens | `counted` |
|:-:|:--|:-:|
| `"A"` | Counted and printed | 1 |
| `""` | `continue` skips the rest of this pass | 1 |
| `"C"` | Counted and printed | 2 |
| `"STOP"` | `break` ends the loop | 2 |
| `"B"` | Never reached | 2 |

```python
attempts_left = 3
while attempts_left > 0:
    print("Attempts left:", attempts_left)
    attempts_left -= 1
print("Locked")
```

**Output**

```
Attempts left: 3
Attempts left: 2
Attempts left: 1
Locked
```

### <font color='green'>Spot the mistake</font>

```text
attempts_left = 3
while attempts_left > 0:
    print("Attempts left:", attempts_left)
```

> <font color='#b45309'>**The bug**</font> `attempts_left` never changes, so the condition is always true and the loop never ends. Don't run this one live. If someone does, stop the cell with the stop button in Colab.

### <font color='purple'>Quiz 2</font>

**Question:** What is `total` after this loop?

```text
total = 0
for n in [4, 6, 10, 3]:
    if n == 10:
        break
    total += n
```

**Options:**
- A) `10`
- B) `13`
- C) `20`
- D) `23`

**Correct Answer:** A

**Explanation:**
- **A)** Correct: 4 and 6 are added, then `break` ends the loop at 10.
- **B)** Wrong: 13 is what `continue` would give, because 3 would still be added.
- **C)** Wrong: `break` runs before 10 is added.
- **D)** Wrong: this is the sum of all four numbers.

---

## <font color='blue'>Topic 3: Functions, Scope and Classes</font> `20 min`

### <font color='green'>Recall</font>

| Idea | Remember |
|:--|:--|
| `return` | Sends a value back. `print` only shows it on the screen |
| Positional arguments | Matched by order |
| Keyword arguments | Matched by name, and written after the positional ones |
| Default value | Used only when the caller leaves that argument out |
| Scope | A variable made inside a function can't be used outside it |
| Class and instance | The class is the blueprint; an instance is one object made from it |

### <font color='green'>Predict, then run</font>

```python
def result(name, correct, total=10, pass_mark=60):
    pct = correct / total * 100
    if pct >= pass_mark:
        return f"{name}: PASS"
    return f"{name}: FAIL"

print(result("Riya", 7))
print(result("Arjun", 12, total=25))
print(result(correct=5, name="Zoya", pass_mark=50))
```

**Output**

```
Riya: PASS
Arjun: FAIL
Zoya: PASS
```

#### <font color='#c2410c'>Code Explanation</font>

- **Riya** Uses both defaults: 7 out of 10 is 70%, above 60.
- **Arjun** Changes `total` to 25: 12 out of 25 is 48%, below 60.
- **Zoya** Uses keywords, so the order doesn't matter: 50% meets her pass mark of 50.

Now ask for `pct` outside the function:

```python
try:
    print(pct)
except NameError as e:
    print("Error:", e)
```

**Output**

```
Error: name 'pct' is not defined
```

> <font color='green'>**Result**</font> `pct` exists only while `result` is running. Only the returned value gets out.

### <font color='green'>One class, two separate objects</font>

```python
class Learner:
    def __init__(self, name):
        self.name = name
        self.scores = []

    def add_score(self, score):
        self.scores.append(score)

riya = Learner("Riya")
arjun = Learner("Arjun")
riya.add_score(70)
print(riya.name, riya.scores)
print(arjun.name, arjun.scores)
```

**Output**

```
Riya [70]
Arjun []
```

> <font color='green'>**Result**</font> `Learner` is the blueprint. `riya` and `arjun` are two instances, each with its own list of scores.

### <font color='green'>Spot the mistake</font>

```python
def add_bonus(score):
    print(score + 5)

new_score = add_bonus(80)
print(new_score)
```

**Output**

```
85
None
```

> <font color='#b45309'>**The bug**</font> The function prints 85 but returns nothing, so `new_score` is `None`. Replace `print` with `return`.

### <font color='purple'>Quiz 3</font>

**Question:** With `def fee(amount, rate=2):`, which call causes an error?

**Options:**
- A) `fee(500)`
- B) `fee(500, 3)`
- C) `fee(amount=500, 3)`
- D) `fee(rate=3, amount=500)`

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: this works, and `rate` uses its default of 2.
- **B)** Wrong: this works, with both arguments matched by order.
- **C)** Correct: a positional argument can't come after a keyword argument.
- **D)** Wrong: this works, because keyword arguments can be in any order.

---

## <font color='blue'>Topic 4: Lists and Strings</font> `15 min`

### <font color='green'>Recall</font>

| Idea | Remember |
|:--|:--|
| Indexing | The first item is `[0]`, the last is `[-1]` |
| Slicing | `[start:stop:step]`; the stop position is not included |
| `append` and `extend` | `append` adds one item; `extend` adds each item from another list |
| `sorted` | Gives a new list; `reverse=True` puts the highest first |
| String slicing | Works like list slicing, but a string can't be changed in place |
| String methods | `.strip()`, `.lower()`, `.upper()`, `.title()`; save the result |

### <font color='green'>Predict, then run</font>

```python
scores = [72, 85, 64, 90]
scores.append(58)
scores.extend([81, 66])
print(len(scores), scores[-1])
print(scores[1:4])
print(scores[::3])
print(sorted(scores, reverse=True)[:3])
print(scores[0])
```

**Output**

```
7 66
[85, 64, 90]
[72, 90, 66]
[90, 85, 81]
72
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 5** Takes positions 1, 2 and 3. Position 4 is not included.
- **Line 6** Takes every third item: positions 0, 3 and 6.
- **Line 7** Sorts from highest to lowest, then keeps the first three.
- **Line 8** Still 72, because `sorted` did not change the original list.

```python
raw_id = "  qw-2026-0142 "
clean_id = raw_id.strip().upper()
print(clean_id, clean_id[-4:], clean_id[3:7])
```

**Output**

```
QW-2026-0142 0142 2026
```

### <font color='green'>Spot the mistake</font>

```python
city = "  delhi "
city.strip().title()
print(repr(city))
```

**Output**

```
'  delhi '
```

> <font color='#b45309'>**The bug**</font> String methods return a new string. The result was never saved, so `city` is unchanged. Write `city = city.strip().title()`.

### <font color='purple'>Quiz 4</font>

**Question:** `cart = ["pen", "book"]`, then `cart.append(["bag", "cap"])`. What is `len(cart)`?

**Options:**
- A) `2`
- B) `3`
- C) `4`
- D) It raises an error

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: one item was added, so the length changed.
- **B)** Correct: `append` adds the whole list as a single item.
- **C)** Wrong: `extend` would give 4.
- **D)** Wrong: a list can hold another list.

---

## <font color='blue'>Topic 5: Dictionaries, Tuples, Sets and JSON</font> `15 min`

### <font color='green'>Recall</font>

| Idea | Remember |
|:--|:--|
| Dictionary | `d[key]` gets the value; a missing key raises a `KeyError` |
| `.get()` | `d.get(key, fallback)` returns the fallback when the key is missing |
| `in` | Checks items in a list, but **keys** in a dictionary |
| Tuple unpacking | The number of names must match the number of values |
| Set | Keeps each value once, and does not keep the order |
| JSON | object → `dict`, array → `list`, `true` → `True`, `null` → `None` |

### <font color='green'>Predict, then run</font>

```python
marks = {"QW-01": 14, "QW-02": 9}
print(marks["QW-01"], marks.get("QW-09", "not found"))
print("QW-02" in marks, 9 in marks, 9 in marks.values())

learner_id, name = ("QW-02", "Aditi")
print(name, marks[learner_id])

entered = ["QW-01", "QW-02", "QW-01"]
print(len(entered), len(set(entered)))
```

**Output**

```
14 not found
True False True
Aditi 9
3 2
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** `QW-09` is missing, so `.get()` returns the fallback.
- **Line 3** `9` is a value, not a key, so `9 in marks` is `False`.
- **Line 5** Unpacks two values into two names, in order.
- **Line 9** The set keeps `QW-01` once.

```python
import json

reply = json.loads('{"id": "QW-01", "passed": true, "badges": [], "mentor": null}')
print(reply["passed"], reply["badges"], reply["mentor"])
```

**Output**

```
True [] None
```

### <font color='green'>Spot the mistake</font>

```python
try:
    learner_id, name = ("QW-03", "Kabir", 18)
except ValueError as e:
    print("Error: the number of names and values is different")
```

**Output**

```
Error: the number of names and values is different
```

> <font color='#b45309'>**The bug**</font> There are three values but only two names. Add a third name, such as `score`.

### <font color='purple'>Quiz 5</font>

**Question:** `stock = {"pen": 0, "book": 12}`. What does `stock.get("pen", "not sold here")` return?

**Options:**
- A) `0`
- B) `"not sold here"`
- C) `None`
- D) It raises a `KeyError`

**Correct Answer:** A

**Explanation:**
- **A)** Correct: `"pen"` is a key, so its real value is returned, even though it is 0.
- **B)** Wrong: the fallback is used only when the key is missing.
- **C)** Wrong: `None` is returned only when the key is missing and no fallback is given.
- **D)** Wrong: `.get()` does not raise a `KeyError`.

---

## <font color='blue'>Topic 6: NumPy Arrays</font> `15 min`

### <font color='green'>Recall</font>

| Idea | Remember |
|:--|:--|
| Import | `import numpy as np`, then `np.array(...)` |
| Array from a nested list | Each inner list becomes a row; `.shape` gives `(rows, columns)` |
| Vectorised code | `arr + 5` changes every value, with no loop |
| Elementwise | Two arrays of the same shape combine position by position |
| Slicing | `[start:stop:step]`, the same as a list |
| Broadcasting | Compare shapes from the last number; they must match, or one must be 1 |

### <font color='green'>Predict, then run</font>

```python
import numpy as np

quiz1 = np.array([14, 9, 18, 11])
quiz2 = np.array([12, 15, 16, 10])
print(quiz1 + 2)
print(quiz1 + quiz2)
print(quiz1[::2])
```

**Output**

```
[16 11 20 13]
[26 24 34 21]
[14 18]
```

```python
table = np.array([[14, 12], [9, 15], [18, 16]])
print(table.shape)
print(table + np.array([1, 2]))
```

**Output**

```
(3, 2)
[[15 14]
 [10 17]
 [19 18]]
```

#### <font color='#c2410c'>Code Explanation</font>

- The table's shape is `(3, 2)`: 3 learners and 2 quizzes.
- The bonus has shape `(2,)`. The last numbers match (2 and 2), so it is applied to every row: 1 is added to the first quiz and 2 to the second.

### <font color='green'>Spot the mistake</font>

```python
try:
    table + np.array([1, 2, 3])
except ValueError as e:
    print("Error: shapes", table.shape, "and (3,) do not fit")
```

**Output**

```
Error: shapes (3, 2) and (3,) do not fit
```

> <font color='#b45309'>**The bug**</font> It is tempting to match 3 values with 3 rows. NumPy starts from the last number of each shape, and 2 does not match 3.

### <font color='purple'>Quiz 6</font>

**Question:** `a = [1, 2, 3]` is a list and `b = np.array([1, 2, 3])` is an array. Which line gives `[2 4 6]`, with every value doubled?

**Options:**
- A) `a * 2`
- B) `a + a`
- C) `b.append(b)`
- D) `b * 2`

**Correct Answer:** D

**Explanation:**
- **A)** Wrong: multiplying a list repeats it: `[1, 2, 3, 1, 2, 3]`.
- **B)** Wrong: adding two lists joins them.
- **C)** Wrong: NumPy arrays have no `append` method.
- **D)** Correct: the array multiplies every value.

---

## <font color='blue'>Topic 7: Result Day, All Together</font> `10 min`

> <font color='purple'>**Four raw entries, one of them repeated, with IDs typed in different ways. Can you produce a clean result for each learner?**</font>

**The task:** use `records` below to print each learner's clean ID and PASS or FAIL. Marks are out of 20, and 50% is a pass.

```text
records = [(" qw-01 ", 14), ("QW-02", 9), ("qw-01", 14), ("QW-03 ", 18)]
```

> <font color="red">**🎯 Instructor Note**</font> Give learners 6 minutes. Hints, one at a time: (1) unpack each tuple in the `for` line; (2) clean the ID before using it as a key; (3) a dictionary keeps each key once, so the repeated entry takes care of itself.

```python
records = [(" qw-01 ", 14), ("QW-02", 9), ("qw-01", 14), ("QW-03 ", 18)]

def grade(marks, total=20, pass_mark=50):
    if marks / total * 100 >= pass_mark:
        return "PASS"
    return "FAIL"

results = {}
for raw_id, marks in records:
    results[raw_id.strip().upper()] = marks

for learner_id in results:
    print(learner_id, grade(results[learner_id]))

percents = np.array(list(results.values())) / 20 * 100
print(percents)
```

**Output**

```
QW-01 PASS
QW-02 FAIL
QW-03 PASS
[70. 45. 90.]
```

#### <font color='#c2410c'>Code Explanation</font>

| Part | Session it comes from |
|:--|:--|
| `marks / total * 100 >= pass_mark` with `if` | 5 |
| `for ... in records` | 6 |
| `def grade(...)` with default values | 7 |
| `.strip().upper()` | 8 |
| Tuple unpacking and the `results` dictionary | 9 |
| `np.array(...) / 20 * 100` | 10 |

---

## <font color='blue'>Closing: Doubts and Summary</font> `10 min`

> <font color="red">**🎯 Instructor Note**</font> Go back to the opening poll. Take doubts on the topic most learners chose first, then open the floor.

### <font color='green'>Summary</font>

| Session | If you remember only one thing |
|:--|:--|
| 5: Variables and conditions | Put the strictest `if` condition first |
| 6: Loops | Trace the variable on paper, one pass at a time |
| 7: Functions and classes | `return` gives a value back; `print` only shows it |
| 8: Lists and strings | The stop position is not included, and string methods must be saved |
| 9: Dictionaries, sets and JSON | `in` on a dictionary checks keys; `.get()` is the safe lookup |
| 10: NumPy | Compare shapes from the last number |

### <font color='green'>Before the evaluation</font>

1. Reopen the notebooks from Sessions 5 to 10 and cover the outputs. Predict each one, then check.
2. Redo any "Spot the mistake" example you missed today.
3. Write down doubts now, and bring them to a TA before the evaluation.

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> Remind learners about Evaluation I. Check the date, time and joining details in the program calendar before you announce them.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
