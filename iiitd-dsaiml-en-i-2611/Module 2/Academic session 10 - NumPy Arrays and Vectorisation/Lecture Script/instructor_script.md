# <font color='#1d4ed8'>Lecture Script: NumPy Arrays and Vectorisation</font>

---

## <font color='blue'>Agenda</font>

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Import NumPy, three ways | Apply import, from-import and alias forms to use a module's contents | 20 |
| 2 | From list to array | Construct a NumPy array from a Python list or nested list<br>Extract elements from a one-dimensional array using indexing, slicing and a step | 30 |
| 3 | Loops become vectorised code | Refactor a loop over a Python list into a vectorised array expression<br>Apply elementwise arithmetic between two arrays of the same shape | 30 |
| 4 | When shapes don't match: broadcasting | Predict whether two array shapes broadcast, naming the resulting shape | 25 |
| — | Closing: Outcome & Summary | | 15 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> All code runs in one Google Colab notebook, top to bottom; later cells reuse variables from earlier cells, so run them in order.

---

## <font color='blue'>Scenario</font>

QuizWhiz now needs to add a bonus to every learner's score, combine two quizzes' scores together, and handle a results table of several students across several quizzes at once — all without writing a loop for each one.

| What QuizWhiz needs | What this session teaches |
|:--|:--|
| Work with a results table, not just a single list | NumPy arrays |
| Add a bonus to every score, instantly | Vectorised arithmetic |
| Combine two quizzes' scores together | Elementwise arithmetic |
| Apply a per-quiz bonus to a whole results table at once | Broadcasting |

> <font color="red">**🎯 Instructor Note**</font> All learner scores are invented for this exercise.

---

## <font color='blue'>Problem Statement</font>

A teammate has a list of 7 learners' scores and needs to add a 5-point bonus to every one. She writes a loop that builds a new list, one score at a time. It works — but then she is handed a table of 3 students across 2 quizzes, with a different bonus for each quiz, and the loop gets messy fast.

> <font color='purple'>**Is there a way to apply "add 5 to every score" — or even "add a different bonus to each quiz" — without writing a loop at all?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "Could 'add 5 to every item in a list' ever be written without a for loop?" Give learners 30 seconds to respond in chat. Reveal the answer in the Closing.

---

## <font color='blue'>What We Will Use</font>

| Tool | What it does | Used for |
|:--|:--|:--|
| `import numpy as np` | Loads NumPy under a short alias | the standard way NumPy is imported everywhere |
| `np.array()` | Builds an array from a Python list or nested list | turning a scores list into an array |
| Indexing / slicing with a step | Pulls out one element, a range, or every nth element | reading specific scores back out |
| Vectorised arithmetic | Applies one operation to every element at once | adding a bonus without a loop |
| Elementwise arithmetic | Combines two same-shaped arrays position by position | adding two quizzes' scores together |
| Broadcasting | Lets a smaller array apply across a bigger one, under shape rules | one bonus array applying to every row of a table |

> <font color='#b45309'>**Watch out for**</font>
> - A vectorised expression (`arr + 5`) replaces an entire loop — reaching for a loop over a NumPy array is almost always unnecessary.
> - Elementwise arithmetic requires both arrays to be the same shape, or shapes that broadcast under NumPy's rules.
> - Broadcasting is not automatic magic — it follows a specific rule about matching or stretching dimensions, and it fails loudly with a clear error when shapes do not fit that rule.

---

## <font color='blue'>How: Walking Through NumPy Arrays and Vectorisation</font>

```mermaid
flowchart LR
    A["Topic 1<br>Import NumPy, three ways"] --> B["Topic 2<br>From list to array"]
    B --> C["Topic 3<br>Loops become vectorised code"]
    C --> D["Topic 4<br>When shapes don't match: broadcasting"]
    D --> E["Closing<br>Was the loop ever necessary?"]
    style A fill:#dbeafe,stroke:#2563eb
    style B fill:#fef3c7,stroke:#d97706
    style C fill:#dcfce7,stroke:#16a34a
    style D fill:#ede9fe,stroke:#7c3aed
    style E fill:#fee2e2,stroke:#dc2626
```

---

## <font color='blue'>Topic 1: Import NumPy, Three Ways</font> `20 min`

> <font color='purple'>**Every NumPy example you will ever see starts with an import line. Is there only one correct way to write it?**</font>

### <font color='green'>Example: the standard import, with an alias</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: `np` behaves exactly like the full `numpy` name, just shorter to type.

```python
import numpy as np

print(np.array([1, 2, 3]))
```

**Output**

```
[1 2 3]
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Imports the entire `numpy` module under the short alias `np` — the convention used almost everywhere NumPy is taught.
- **Line 3** Builds and prints an array using that alias.

> <font color='green'>**Result**</font> `import numpy as np` is a single statement that loads the whole module and gives it a short name to refer to from then on.

### <font color='green'>Extending it: the from-import form, with its own alias</font>

> <font color='purple'>**Instead of importing all of NumPy, can just one function be imported directly?**</font>

```python
from numpy import array as arr

print(arr([4, 5, 6]))
```

**Output**

```
[4 5 6]
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Imports only the `array` function from `numpy`, under its own alias `arr`.
- **Line 3** Calls it directly, with no `np.` prefix needed.

> <font color='green'>**Result**</font> `from numpy import array as arr` pulls in just one piece of the module, callable on its own — useful when only a small part of a large module is needed, though `import numpy as np` stays the standard, safer default.

### <font color='purple'>Quiz 1</font>

**Question:** After `from numpy import array as arr`, which line correctly builds an array?

**Options:**
- A) `np.array([1, 2, 3])`
- B) `numpy.array([1, 2, 3])`
- C) `arr([1, 2, 3])`
- D) `array.arr([1, 2, 3])`

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: `np` was never defined in this import form; only `arr` was.
- **B)** Wrong: the full `numpy` module name is not available after a from-import, only the one imported piece.
- **C)** Correct: `arr` is the alias given to the imported `array` function, so it is called directly.
- **D)** Wrong: this reverses which name is the module and which is the function.

---

## <font color='blue'>Topic 2: From List to Array</font> `30 min`

> <font color='purple'>**QuizWhiz already has its scores as a plain Python list. What does turning it into a NumPy array actually give us?**</font>

### <font color='green'>Example: build an array from a scores list</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the array prints the same values as the list, and indexing works the same familiar way.

```python
scores = [82, 91, 74, 68, 95, 59, 88]
scores_arr = np.array(scores)
print(scores_arr)
print(scores_arr[2])
```

**Output**

```
[82 91 74 68 95 59 88]
74
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Defines 7 learners' scores as a plain Python list.
- **Line 2** Converts the list into a NumPy array.
- **Line 3** Prints the whole array.
- **Line 4** Indexes the 3rd score, exactly as with a list.

> <font color='green'>**Result**</font> `np.array(scores)` turns a list into an array that looks almost identical when printed, and single-element indexing works the same familiar way.

### <font color='green'>Extending it: slicing with a step</font>

> <font color='purple'>**Can we pull out every other score, or reverse the whole array, the same way slicing works on a list?**</font>

```python
print(scores_arr[1:6:2])
print(scores_arr[::-1])
```

**Output**

```
[91 68 59]
[88 59 95 68 74 91 82]
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Slices from index 1 up to (not including) index 6, stepping by 2.
- **Line 2** Slices the whole array with a step of -1, reversing it.

> <font color='green'>**Result**</font> `[start:stop:step]` slicing works on NumPy arrays exactly as it does on lists — no new syntax to learn for this part.

### <font color='purple'>Quiz 2</font>

**Question:** `scores_arr = np.array([82, 91, 74, 68, 95, 59, 88])`. What does `scores_arr[1:6:2]` return?

**Options:**
- A) `[91, 68, 59]`
- B) `[82, 91, 74, 68, 95, 59, 88]`
- C) `[91, 74, 68, 95, 59]`
- D) `[74]`

**Correct Answer:** A

**Explanation:**
- **A)** Correct: starting at index 1 (91), stepping by 2, up to but not including index 6, gives indices 1, 3, 5 — values 91, 68, 59.
- **B)** Wrong: this is the entire array, ignoring both the slice bounds and the step.
- **C)** Wrong: this is indices 1 through 5 with no step applied, not every second element.
- **D)** Wrong: this is a single index, not a slice with a step.

---

## <font color='blue'>Topic 3: Loops Become Vectorised Code</font> `30 min`

> <font color='purple'>**The teammate's loop added 5 to every score, one at a time. Can the exact same result come from a single line?**</font>

### <font color='green'>Example: the loop version, for comparison</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: a correct result, but one line of code per score processed, with the loop machinery visible.

```python
bonus_loop = []
for s in scores:
    bonus_loop.append(s + 5)
print(bonus_loop)
```

**Output**

```
[87, 96, 79, 73, 100, 64, 93]
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Starts an empty list to collect the bonus-adjusted scores.
- **Line 2–3** Loops through every score, adding 5, and appending the result.
- **Line 4** Prints the final list.

> <font color='green'>**Result**</font> This is exactly the teammate's original approach: correct, but requiring a loop and an empty list to collect results.

### <font color='green'>Extending it: the vectorised version, and elementwise arithmetic between two arrays</font>

> <font color='purple'>**What happens when `+ 5` is applied directly to the whole array, with no loop at all?**</font>

```python
bonus_vec = scores_arr + 5
print(bonus_vec)
print(list(bonus_vec) == bonus_loop)
```

**Output**

```
[ 87  96  79  73 100  64  93]
True
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Adds 5 to every element of `scores_arr` in a single expression, with no loop.
- **Line 2** Prints the result.
- **Line 3** Confirms it is identical to the loop's output.

```python
quiz2 = np.array([75, 88, 90, 60, 99, 70, 85])
total = scores_arr + quiz2
print(total)
```

**Output**

```
[157 179 164 128 194 129 173]
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Defines a second quiz's scores, in the same order as `scores_arr`.
- **Line 2** Adds the two arrays together, position by position.
- **Line 3** Prints the combined totals.

> <font color='green'>**Result**</font> `scores_arr + 5` replaced the entire loop with one expression, and `scores_arr + quiz2` added two whole quizzes together in one line — this is what "vectorised" means: the operation applies to every position at once, with no explicit loop written.

> <font color='#b45309'>**Common mistake**</font> Writing `for i in range(len(scores_arr)): scores_arr[i] + 5` out of habit, when the loop has already been replaced by `scores_arr + 5` directly.

### <font color='purple'>Quiz 3</font>

**Question:** Why does `scores_arr + 5` replace an entire loop, rather than only working on one element?

**Options:**
- A) NumPy silently loops internally, but the operation is still applied to every element, not just one
- B) `+ 5` only ever adds to the first element of an array
- C) Arrays cannot be added to a single number at all
- D) `scores_arr + 5` raises an error unless a loop surrounds it

**Correct Answer:** A

**Explanation:**
- **A)** Correct: the looping still happens, just inside NumPy's own implementation — from the code's perspective, one expression covers every element.
- **B)** Wrong: Topic 3's own output shows every one of the 7 scores was increased by 5.
- **C)** Wrong: adding a single number to an array is exactly what Topic 3 just demonstrated.
- **D)** Wrong: no loop was written anywhere around `scores_arr + 5`, and it worked correctly.

---

## <font color='blue'>Topic 4: When Shapes Don't Match: Broadcasting</font> `25 min`

> <font color='purple'>**Scores now live in a table: 3 students across 2 quizzes. Can one bonus array, with only 2 values, apply across every row?**</font>

### <font color='green'>Example: a 2D results table plus a smaller bonus array</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the 2-value bonus array applies to both quiz columns, repeated across all 3 rows.

```python
scores_2d = np.array([[82, 75], [91, 88], [74, 90]])
bonus = np.array([5, 2])
print(scores_2d.shape, bonus.shape)
print(scores_2d + bonus)
```

**Output**

```
(3, 2) (2,)
[[87 77]
 [96 90]
 [79 92]]
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Builds a 3-row, 2-column table: 3 students, 2 quiz scores each.
- **Line 2** Builds a bonus array with one value per quiz column.
- **Line 3** Prints both shapes: `(3, 2)` and `(2,)`.
- **Line 4** Adds the bonus array to the table.

> <font color='green'>**Result**</font> The shape-`(2,)` bonus array was stretched across all 3 rows of the shape-`(3, 2)` table, adding 5 to every first-quiz score and 2 to every second-quiz score — this stretching is called broadcasting.

### <font color='green'>Extending it: a shape that does not broadcast</font>

> <font color='purple'>**Would a 3-value array broadcast the same way across this 3-row, 2-column table?**</font>

```python
mismatch = np.array([1, 2, 3])
try:
    scores_2d + mismatch
except ValueError as e:
    print("Error:", e)
```

**Output**

```
Error: operands could not be broadcast together with shapes (3,2) (3,) 
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Builds an array with 3 values — matching the table's row *count*, not its column count.
- **Line 2–4** Attempts the addition inside a `try`/`except`, printing the error instead of crashing the whole notebook.

> <font color='green'>**Result**</font> Broadcasting lines up shapes from the *last* dimension backward: `(3, 2)`'s last dimension is 2, but `mismatch`'s only dimension is 3 — they do not match, and neither is 1, so NumPy refuses rather than guessing.

### <font color='purple'>Quiz 4</font>

**Question:** A table has shape `(3, 2)`. Which of these arrays would broadcast successfully against it?

**Options:**
- A) An array of shape `(3,)`
- B) An array of shape `(2,)`
- C) An array of shape `(4,)`
- D) An array of shape `(5,)`

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: Topic 4's own example shows shape `(3,)` failing against a `(3, 2)` table, since 3 does not match the table's last dimension, 2.
- **B)** Correct: shape `(2,)` matches the table's last dimension exactly, so it broadcasts across every row, as Topic 4's first example showed.
- **C)** Wrong: 4 matches neither the table's last dimension (2) nor 1.
- **D)** Wrong: 5 matches neither the table's last dimension (2) nor 1.

---

## <font color='blue'>Closing: Outcome & Summary</font> `15 min`

Back to the problem: did the teammate's loop ever need to exist, once her table grew to 3 students and 2 quizzes?

> <font color='purple'>**1. What replaced her single-score loop?**</font>

Topic 3 showed it: `scores_arr + 5` added 5 to every score in one expression, matching the loop's own output exactly.

> <font color='purple'>**2. What about combining two quizzes together?**</font>

Topic 3's elementwise arithmetic added two same-shaped arrays position by position, again with no loop.

> <font color='purple'>**3. And her messier case — one bonus per quiz, across a whole table?**</font>

Topic 4 showed broadcasting stretching a 2-value bonus array across every row of a 3-row table in one line — exactly the case where her loop was getting complicated.

### <font color='green'>Outcome</font>

| | The teammate's loop | Today's approach |
|:--|:--|:--|
| Add 5 to every score | `for` loop, building a new list | `scores_arr + 5` |
| Combine two quizzes | Loop, pairing up indices manually | `scores_arr + quiz2` |
| One bonus per quiz, whole table | Nested loops, one per student per quiz | `scores_2d + bonus` (broadcasting) |

> <font color='green'>**Therefore,**</font> "add 5 to every item" never needed a loop — and neither did the harder table-and-per-quiz-bonus case, once arrays and broadcasting replaced explicit looping.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll: yes — every one of today's loop-shaped problems had a one-line, loop-free NumPy equivalent.

### <font color='green'>Summary</font>

| Learning objective | Takeaway |
|:--|:--|
| Import, from-import and alias forms | `import numpy as np` is standard; `from numpy import array as arr` pulls in just one piece |
| Construct an array from a list | `np.array(a_list)` turns a Python list (or nested list) into a NumPy array |
| Index, slice and step through an array | `[start:stop:step]` works on arrays exactly as it does on lists |
| Refactor a loop into vectorised code | `arr + 5` replaces an entire loop that adds 5 to every element |
| Elementwise arithmetic between arrays | Two same-shaped arrays combine position by position with `+`, `-`, `*`, `/` |
| Predict whether shapes broadcast | Shapes align from the last dimension backward; they must match or one must be 1 |
| **Practical value** | Reaching for an array operation instead of a loop turns a growing mess of nested loops into one readable line |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
