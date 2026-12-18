# <font color='#1d4ed8'>Lecture Script: Pandas: Grouping and Merging</font>

---

## <font color='blue'>Topics and LO Levels</font>

> <font color="red">**🎯 Instructor Note**</font> The level of each LO comes from the LO bank. **Level 3 (Apply)**: learners write and run the code themselves today. **Level 2 (Understand)**: learners explain or compare; no coding task.

| Topic | LO_ID | Learning objective | Level | Type |
|:-:|:--|:--|:-:|:-:|
| 1 | PD-027 | Explain the split-apply-combine model behind a groupby operation | 2 | Understand |
| 2 | PD-028 | Aggregate one column by a grouping key using groupby | 3 | Apply |
| 3 | PD-029 | Aggregate several columns with different functions using groupby.agg | 3 | Apply |
| 4 | PD-036 | Join two DataFrames on a shared key using merge | 3 | Apply |
| 5 | PD-037 | Compare inner, left, right and outer joins by which rows survive each | 2 | Understand |
| 6 | PD-033 | Reshape a long table into a two-dimensional summary using pivot_table | 3 | Apply |

Not today's LOs, so mention only briefly: `idxmax`, `sort_values`, merging on differently named keys, and charts of these summaries (Session 7.1).

---

## <font color='blue'>Agenda</font>

The lecture runs as six topics. Each topic ends with an **optional** quiz, which is not counted in the planned minutes; use it if time allows. The content below is planned for 104 minutes (about 87%). The remaining 16 minutes are buffer time, so planned content plus buffer makes the full 120 minutes.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Split, apply, combine | Explain the split-apply-combine model behind a groupby operation | 12 |
| 2 | One number per group | Aggregate one column by a grouping key using groupby | 18 |
| 3 | A summary with several numbers | Aggregate several columns with different functions using groupby.agg | 18 |
| 4 | Bring in the names and cities | Join two DataFrames on a shared key using merge | 18 |
| 5 | Which rows survive the join? | Compare inner, left, right and outer joins by which rows survive each | 12 |
| 6 | A city-by-quiz table | Reshape a long table into a two-dimensional summary using pivot_table | 14 |
| — | Closing: Outcome & Summary | | 12 |
| | **Planned content** | | **104** |
| — | Buffer: edge cases and doubts, picked by the IM | | 16 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: Topics 1 and 5 are short on purpose, because learners only need to explain split-apply-combine and compare the join types. Topics 2, 3, 4 and 6 are level 3 and each has a timed student try. All code runs in one Colab notebook, top to bottom. The 16-minute buffer has no set content. Use it for edge cases and doubts you choose, as they come up during the session. If it isn't needed, finish with open doubts.

---

## <font color='blue'>Scenario</font>

Last session, QuizWhiz cleaned its learner export. Now it has 12 quiz attempts in one file (learner ID, quiz, month, score, minutes) and its roster of 8 learners (ID, name, city) in another.

| Today | Goal |
|:--|:--|
| Two separate files; the results file has only IDs, no names or cities | One joined table, summarised by quiz, by learner and by city, and a city-by-quiz table the head of QuizWhiz can read at a glance |

> <font color="red">**🎯 Instructor Note**</font> All data is invented. QW-0109 is a new joiner who took a quiz but isn't on the roster yet; Zoya (QW-0106) and Dev (QW-0107) are on the roster but took no quiz. Both are deliberate, for Topic 5. Outputs are from pandas 2.3.

---

## <font color='blue'>Problem Statement</font>

The head of QuizWhiz asks: "Which city's learners score best on each quiz?" The scores are in one file and the cities are in another.

> <font color='purple'>**How do we answer a "by city, by quiz" question when the data we need sits in two different tables?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "Which city do you think has the highest average quiz score: Delhi, Pune or Chennai?" Give learners 30 seconds to respond in chat. Reveal in the Closing (Pune, 9.5).

---

## <font color='blue'>What We Will Use</font>

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | `groupby` | Split rows into groups by a key |
| 2 | `df.groupby("key")["col"].mean()` | One summary number per group |
| 3 | `.agg(new_name=("col", "func"), ...)` | Several summaries, each with its own column and function |
| 4 | `left.merge(right, on="key", how="left")` | Add columns from a lookup table by matching a key |
| 5 | `how="inner" / "left" / "right" / "outer"` | Decide which unmatched rows survive |
| 6 | `pivot_table(index, columns, values, aggfunc)` | Turn long rows into a two-dimensional summary |

> <font color='#b45309'>**Watch out for**</font>
> - After `groupby`, pick a column **and** a function; a groupby on its own calculates nothing.
> - The result of a groupby has one row per group, with the group as the index.
> - A merge can **add** rows (one-to-many) or **drop** rows (unmatched keys). Always compare row counts before and after.
> - A missing combination in a pivot table shows as `NaN`, which means "no data", not zero.

---

## <font color='blue'>How: From Two Files to One Summary Table</font>

```mermaid
flowchart LR
    A["Topic 1<br>Split, apply, combine"] --> B["Topic 2<br>One number per group"]
    B --> C["Topic 3<br>groupby.agg"]
    C --> D["Topic 4<br>merge"]
    D --> E["Topic 5<br>Join types"]
    E --> G["Topic 6<br>pivot_table"]
    G --> F["Closing<br>Best city per quiz"]
    style A fill:#fef3c7,stroke:#d97706
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#dcfce7,stroke:#16a34a
    style D fill:#dcfce7,stroke:#16a34a
    style E fill:#fef3c7,stroke:#d97706
    style G fill:#dcfce7,stroke:#16a34a
    style F fill:#fee2e2,stroke:#dc2626
```

> <font color="red">**🎯 Instructor Note**</font> Green boxes are level 3 topics, where learners write the code themselves. Amber boxes are level 2, where learners only explain or compare.

---

## <font color='blue'>Topic 1: Split, Apply, Combine</font> `12 min`

> **PD-027 · Level 2.** Learners must be able to explain the three steps of a groupby, and name what the key, the function and the result are in a given example.

> <font color='purple'>**"Average score for each quiz": if you did that by hand, what would your three steps be?**</font>

### <font color='green'>Setup: create the two files</font>

> <font color="red">**🎯 Instructor Note**</font> Each cell saves one file in Colab. `%%writefile` must be the very first line of the cell.

```text
%%writefile quiz_results.csv
learner_id,quiz,month,score,minutes
QW-0101,Python Basics,Nov,8,12
QW-0102,Python Basics,Nov,9,10
QW-0105,Python Basics,Nov,10,8
QW-0108,Python Basics,Nov,7,14
QW-0101,Loops,Dec,7,15
QW-0102,Loops,Dec,10,9
QW-0104,Loops,Dec,6,18
QW-0105,Loops,Dec,9,11
QW-0101,Functions,Dec,9,13
QW-0103,Functions,Dec,5,20
QW-0108,Functions,Dec,8,12
QW-0109,Functions,Dec,7,16
```

```text
%%writefile roster.csv
learner_id,name,city
QW-0101,Riya,Delhi
QW-0102,Aditi,Pune
QW-0103,Arjun,Delhi
QW-0104,Kabir,Chennai
QW-0105,Meena,Pune
QW-0106,Zoya,Mumbai
QW-0107,Dev,Delhi
QW-0108,Sana,Chennai
```

```python
import pandas as pd

results = pd.read_csv("quiz_results.csv")
roster = pd.read_csv("roster.csv")
print(results.shape, roster.shape)
print(results.head(4))
```

**Output**

```
(12, 5) (8, 3)
  learner_id           quiz month  score  minutes
0    QW-0101  Python Basics   Nov      8       12
1    QW-0102  Python Basics   Nov      9       10
2    QW-0105  Python Basics   Nov     10        8
3    QW-0108  Python Basics   Nov      7       14
```

### <font color='green'>Example: see the split</font>

**Predict before running: How many groups will there be, and how many scores in each?**

> <font color="red">**🎯 Instructor Note**</font> Run this yourself; learners only watch. The loop just shows what's inside each group, which `groupby` normally hides.

```python
for quiz, rows in results.groupby("quiz"):
    print(quiz, list(rows["score"]))
```

**Output**

```
Functions [9, 5, 8, 7]
Loops [7, 10, 6, 9]
Python Basics [8, 9, 10, 7]
```

> <font color='green'>**Result**</font> `groupby("quiz")` split the 12 rows into 3 groups of 4, one per quiz, in alphabetical order.

### <font color='green'>Say it in two sentences</font>

```mermaid
flowchart LR
  A["12 rows"] --> S["Split by quiz<br/>Functions | Loops | Python Basics"]
  S --> P["Apply mean()<br/>to each group's scores"]
  P --> C["Combine<br/>3 rows: one per quiz"]
```

| Step | What happens | In "average score per quiz" |
|:--|:--|:--|
| Split | Rows are divided into groups by the key | Key: `quiz` → 3 groups |
| Apply | A function runs on each group separately | `mean()` of each group's `score` |
| Combine | The results are put back together, one row per group | A 3-row result indexed by quiz |

> <font color='green'>**The explanation learners should be able to give**</font> A groupby first splits the rows into groups by the key column, then applies a function such as `mean` to each group separately. Finally it combines the answers into a new table with one row per group.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners, "For total minutes per month, what's the key, what's the function, and how many rows will the result have?" Expected: key `month`, function `sum`, 2 rows (Nov and Dec).

### <font color='purple'>Quiz 1 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** In `results.groupby("quiz")["score"].mean()`, what is the "apply" step?

**Options:**
- A) Dividing the rows by quiz
- B) Calculating the mean of each group's scores
- C) Putting the three averages into one result
- D) Reading the CSV file

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: that's the split step.
- **B)** Correct: the function runs on each group separately.
- **C)** Wrong: that's the combine step.
- **D)** Wrong: reading the file happens before any groupby.

---

## <font color='blue'>Topic 2: One Number per Group</font> `18 min`

> **PD-028 · Level 3.** Every learner aggregates one column by a key and gets one row per group, with the right function.

> <font color='purple'>**Which quiz is hardest? One average score per quiz would tell us.**</font>

### <font color='green'>Example: average score per quiz</font>

**Predict before running: Which quiz has the lowest average?**

```python
print(results.groupby("quiz")["score"].mean())
```

**Output**

```
quiz
Functions        7.25
Loops            8.00
Python Basics    8.50
Name: score, dtype: float64
```

#### <font color='#c2410c'>Code Explanation</font>

- `groupby("quiz")` is the split; `["score"]` picks the column; `.mean()` is the function applied to each group.
- The result has one row per quiz, and the quiz names are its index.

> <font color='green'>**Result**</font> Functions is the hardest quiz so far, with an average of 7.25 out of 10.

### <font color='green'>Extending it: sort it, and use other functions</font>

```python
by_quiz = results.groupby("quiz")["score"].mean()
print(by_quiz.sort_values(ascending=False))
print(results.groupby("quiz")["score"].count())
```

**Output**

```
quiz
Python Basics    8.50
Loops            8.00
Functions        7.25
Name: score, dtype: float64
quiz
Functions        4
Loops            4
Python Basics    4
Name: score, dtype: int64
```

> <font color='green'>**Result**</font> The same pattern works with `sum`, `count`, `max` and `min`. Only the function changes.

> <font color='#b45309'>**Common mistake**</font> Stopping at `results.groupby("quiz")` and printing it. That prints an object description, not numbers: a groupby needs a column and a function before it calculates anything.

### <font color='green'>Student try</font> `6 min`

QuizWhiz wants to know how much quiz time learners spent each month. Calculate the **total** minutes per month.

> <font color="red">**🎯 Instructor Note**</font> This checks PD-028: one row per group, and `sum` (not `mean`), because the question asks for a total. Solution:

```python
print(results.groupby("month")["minutes"].sum())
```

**Output**

```
month
Dec    114
Nov     44
Name: minutes, dtype: int64
```

> <font color="red">**🎯 Instructor Note**</font> December is far higher because it had 8 attempts against November's 4. Ask: "Is it fair to compare totals when the counts differ?" That's why Topic 3 puts several numbers side by side.

### <font color='purple'>Quiz 2 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** `results.groupby("learner_id")["score"].max()` returns how many rows?

**Options:**
- A) 12, one per attempt
- B) One per learner who took at least one quiz
- C) 1, the single highest score
- D) 8, one per learner on the roster

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: groupby combines rows, so there's one row per group, not per attempt.
- **B)** Correct: the groups are the learner IDs that appear in `results` (7 of them).
- **C)** Wrong: that would be `results["score"].max()`, with no groupby.
- **D)** Wrong: the roster isn't involved; Zoya and Dev took no quiz.

---

## <font color='blue'>Topic 3: A Summary with Several Numbers</font> `18 min`

> **PD-029 · Level 3.** Every learner builds a summary where different columns get different functions, with a clear name for each result.

> <font color='purple'>**For each quiz, QuizWhiz wants the average score, the best score and the number of attempts, all in one table. Three groupbys?**</font>

### <font color='green'>Example: one groupby, three numbers</font>

**Predict before running: How many rows and how many columns will the summary have?**

```python
summary = results.groupby("quiz").agg(
    avg_score=("score", "mean"),
    best_score=("score", "max"),
    attempts=("learner_id", "count"),
)
print(summary)
```

**Output**

```
               avg_score  best_score  attempts
quiz                                          
Functions           7.25           9         4
Loops               8.00          10         4
Python Basics       8.50          10         4
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** One split, by `quiz`.
- **Line 2–4** Each line is `new_column_name=("column", "function")`. Different columns can get different functions.
- **Line 6** 3 rows (one per quiz) and 3 columns (one per line inside `agg`).

> <font color='green'>**Result**</font> `.agg()` builds a full summary table in one step, with readable column names you chose.

> <font color='#b45309'>**Common mistake**</font> Forgetting the brackets around `("score", "mean")`, or the comma after it. Each result needs a name, an `=`, and a pair in round brackets.

### <font color='green'>Student try</font> `7 min`

For each learner ID, build a summary with the **total** score, the **average** minutes and the **number** of quizzes taken. Name the columns `total_score`, `avg_minutes` and `quizzes_taken`.

> <font color="red">**🎯 Instructor Note**</font> This checks PD-029: the sum of one column, and the mean and count of others, each matched to the right column. Solution:

```python
per_learner = results.groupby("learner_id").agg(
    total_score=("score", "sum"),
    avg_minutes=("minutes", "mean"),
    quizzes_taken=("quiz", "count"),
)
print(per_learner)
```

**Output**

```
            total_score  avg_minutes  quizzes_taken
learner_id                                         
QW-0101              24    13.333333              3
QW-0102              19     9.500000              2
QW-0103               5    20.000000              1
QW-0104               6    18.000000              1
QW-0105              19     9.500000              2
QW-0108              15    13.000000              2
QW-0109               7    16.000000              1
```

> <font color="red">**🎯 Instructor Note**</font> Riya (QW-0101) has the highest total only because she took 3 quizzes. Use it to show why `quizzes_taken` belongs next to `total_score`.

### <font color='purple'>Quiz 3 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** In `.agg(avg_minutes=("minutes", "mean"))`, what is `avg_minutes`?

**Options:**
- A) The column being averaged
- B) The name of the new result column
- C) The grouping key
- D) A function

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: the column being averaged is `"minutes"`.
- **B)** Correct: the name on the left of `=` becomes the result column's name.
- **C)** Wrong: the key is set in `groupby(...)`.
- **D)** Wrong: the function is `"mean"`.

---

## <font color='blue'>Topic 4: Bring in the Names and Cities</font> `18 min`

> **PD-036 · Level 3.** Every learner joins the results to the roster on `learner_id`, states the join type, and checks the row count of the result.

> <font color='purple'>**The results file says "QW-0105", not "Meena from Pune". How do we bring the name and city across?**</font>

### <font color='green'>Example: a left join</font>

**Predict before running: The results have 12 rows. How many will the joined table have?**

```python
named = results.merge(roster, on="learner_id", how="left")
print(named.shape)
print(named[["learner_id", "name", "city", "quiz", "score"]].tail(4))
```

**Output**

```
(12, 7)
   learner_id   name     city       quiz  score
8     QW-0101   Riya    Delhi  Functions      9
9     QW-0103  Arjun    Delhi  Functions      5
10    QW-0108   Sana  Chennai  Functions      8
11    QW-0109    NaN      NaN  Functions      7
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `merge` matches rows where `learner_id` is equal in both tables and adds the roster's columns. `how="left"` keeps **every** row of the left table (`results`).
- **Line 2** 12 rows, as before, and 7 columns: the 5 from results plus `name` and `city`.
- **Line 3** QW-0109 isn't on the roster, so its name and city are `NaN`.

> <font color='green'>**Result**</font> Every attempt now carries a name and a city, except the new joiner, whose row is kept with gaps.

> <font color='#b45309'>**Common mistake**</font> Not checking the row count after a merge. If the key repeats in **both** tables, rows multiply; if keys don't match, rows can vanish. Print the shape every time.

### <font color='green'>Student try</font> `7 min`

For a by-city report, rows with no city are useless. Join `results` to `roster` with an **inner** join and call it `with_city`. Print the row count before and after, then the average score per city.

> <font color="red">**🎯 Instructor Note**</font> This checks PD-036: the right key, the stated join type, and the resulting row count. Keep `with_city`; Topic 6 and the Closing use it. Solution:

```python
with_city = results.merge(roster, on="learner_id", how="inner")
print(len(results), "->", len(with_city))
print(with_city.groupby("city")["score"].mean().round(2))
```

**Output**

```
12 -> 11
city
Chennai    7.00
Delhi      7.25
Pune       9.50
Name: score, dtype: float64
```

> <font color="red">**🎯 Instructor Note**</font> The inner join dropped QW-0109's one attempt. Ask: "Was that the right call for a by-city report?" Yes, because that attempt has no city, but the report should still say one attempt was left out.

### <font color='purple'>Quiz 4 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** What does `on="learner_id"` tell `merge`?

**Options:**
- A) Sort the result by learner ID
- B) Match rows where `learner_id` is equal in both tables
- C) Keep only the `learner_id` column
- D) Remove duplicate learner IDs

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: `on` sets the key; it doesn't sort.
- **B)** Correct: the key is the column both tables share, used to line rows up.
- **C)** Wrong: all columns from both tables are kept.
- **D)** Wrong: merge doesn't remove duplicates.

---

## <font color='blue'>Topic 5: Which Rows Survive the Join?</font> `12 min`

> **PD-037 · Level 2.** Learners must be able to compare inner, left, right and outer joins by which rows survive, and state the row count for each before seeing it.

> <font color='purple'>**QW-0109 took a quiz but isn't on the roster. Zoya and Dev are on the roster but took no quiz. Who survives each kind of join?**</font>

**Predict before running: Write down a row count for each of the four joins.**

> <font color="red">**🎯 Instructor Note**</font> Collect predictions in chat first, then run this yourself; learners only watch.

```python
for how in ["inner", "left", "right", "outer"]:
    joined = results.merge(roster, on="learner_id", how=how)
    print(how, len(joined))
```

**Output**

```
inner 11
left 12
right 13
outer 14
```

```python
right = results.merge(roster, on="learner_id", how="right")
print(right[right["quiz"].isna()][["learner_id", "name"]])
outer = results.merge(roster, on="learner_id", how="outer")
print(outer[outer["name"].isna()][["learner_id", "quiz"]])
```

**Output**

```
   learner_id  name
9     QW-0106  Zoya
10    QW-0107   Dev
   learner_id       quiz
13    QW-0109  Functions
```

> <font color='green'>**Result**</font> 11 attempts match the roster. Left adds QW-0109's unmatched attempt (12). Right adds Zoya and Dev, who have no attempts (13). Outer keeps all three unmatched rows (14).

### <font color='green'>Say it in two sentences</font>

| Join | Keeps | Rows here | Use it when |
|:--|:--|:-:|:--|
| inner | Only rows whose key is in **both** tables | 11 | You need complete rows only (the by-city report) |
| left | Every row of the left table, matched or not | 12 | Every attempt must stay, even without a name |
| right | Every row of the right table, matched or not | 13 | Every learner must appear, even with no attempts |
| outer | Every row from both tables | 14 | You want to see every mismatch |

> <font color='green'>**The explanation learners should be able to give**</font> An inner join keeps only keys found in both tables, so unmatched rows from either side are dropped. A left join keeps everything from the left table, a right join everything from the right, and an outer join keeps everything from both, filling the gaps with NaN.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners, "QuizWhiz wants a list of every learner on the roster, including those who haven't taken a quiz yet. Which join, with `results` on the left?" Expected: right (or swap the tables and use left).

### <font color='purple'>Quiz 5 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Which join can drop rows from **both** tables?

**Options:**
- A) inner
- B) left
- C) right
- D) outer

**Correct Answer:** A

**Explanation:**
- **A)** Correct: an inner join keeps only matched keys, so unmatched rows on either side are dropped.
- **B)** Wrong: a left join never drops left rows.
- **C)** Wrong: a right join never drops right rows.
- **D)** Wrong: an outer join drops nothing.

---

## <font color='blue'>Topic 6: A City-by-Quiz Table</font> `14 min`

> **PD-033 · Level 3.** Every learner reshapes the long table into a two-dimensional summary with a stated index, columns, values and function.

> <font color='purple'>**The head of QuizWhiz wants cities down the side and quizzes across the top. Can pandas build that grid?**</font>

### <font color='green'>Example: average score, city × quiz</font>

**Predict before running: Which cell will be empty, and why?**

```python
table = with_city.pivot_table(index="city", columns="quiz", values="score", aggfunc="mean")
print(table)
```

**Output**

```
quiz     Functions  Loops  Python Basics
city                                    
Chennai        8.0    6.0            7.0
Delhi          7.0    7.0            8.0
Pune           NaN    9.5            9.5
```

#### <font color='#c2410c'>Code Explanation</font>

- `index="city"`: one row per city. `columns="quiz"`: one column per quiz.
- `values="score"`, `aggfunc="mean"`: each cell is the average score for that city and quiz.

> <font color='green'>**Result**</font> A **pivot table** turns the long list of attempts into a grid. Pune × Functions is `NaN` because no Pune learner took Functions: no data, not a score of 0.

> <font color='#b45309'>**Common mistake**</font> Reading `NaN` as zero. If a missing combination really should count as 0 (for example a total), say so with `fill_value=0`.

### <font color='green'>Student try</font> `6 min`

Build a table with cities as rows and months as columns, where each cell is the **total** score for that city and month. Show 0 where there's no data.

> <font color="red">**🎯 Instructor Note**</font> This checks PD-033: the right index, columns, values and `aggfunc`. Solution:

```python
monthly = with_city.pivot_table(index="city", columns="month", values="score", aggfunc="sum", fill_value=0)
print(monthly)
```

**Output**

```
month    Dec  Nov
city             
Chennai   14    7
Delhi     21    8
Pune      19   19
```

> <font color="red">**🎯 Instructor Note**</font> No cell is empty here, so `fill_value=0` changes nothing, but it's the right habit for totals. Point out that the result is the same grid you'd get from `groupby(["city", "month"])` laid out flat.

### <font color='purple'>Quiz 6 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** In `pivot_table(index="city", columns="quiz", values="score", aggfunc="mean")`, what does each cell hold?

**Options:**
- A) The number of learners in that city
- B) The average score for that city on that quiz
- C) The highest score in that city
- D) The list of all scores

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: that would need `aggfunc="count"`.
- **B)** Correct: `values` and `aggfunc` decide the cell; the index and columns decide where it goes.
- **C)** Wrong: that would need `aggfunc="max"`.
- **D)** Wrong: a pivot table always reduces each cell to one number.

---

## <font color='blue'>Closing: Outcome & Summary</font> `12 min`

Back to the problem: which city's learners score best on each quiz, when scores and cities sit in different tables? We answer it using each topic once.

> <font color='purple'>**1. How do we get a city onto every score? (Topics 4 and 5)**</font>

An inner merge on `learner_id`: 12 attempts → 11, because QW-0109 has no city yet.

> <font color='purple'>**2. How do we summarise by group? (Topics 1, 2 and 3)**</font>

Split by city, apply `mean` to the scores, combine: Pune 9.50, Delhi 7.25, Chennai 7.00.

> <font color='purple'>**3. How do we show city and quiz together? (Topic 6)**</font>

```python
best_city = table.idxmax()
print(best_city)
print(table.round(1))
```

**Output**

```
quiz
Functions        Chennai
Loops               Pune
Python Basics       Pune
dtype: object
quiz     Functions  Loops  Python Basics
city                                    
Chennai        8.0    6.0            7.0
Delhi          7.0    7.0            8.0
Pune           NaN    9.5            9.5
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** For each quiz column, `idxmax()` returns the city with the highest value, skipping `NaN`. (A brief mention; not today's LO.)
- **Line 3** The pivot table from Topic 6, rounded.

### <font color='green'>Outcome</font>

| Quiz | Best city | Average score | Note |
|:--|:--|:-:|:--|
| Python Basics | Pune | 9.5 | |
| Loops | Pune | 9.5 | |
| Functions | Chennai | 8.0 | No Pune learner has taken it yet |
| **Overall** | **Pune** | **9.5** | Delhi 7.25, Chennai 7.0 |

> <font color='green'>**Therefore,**</font> Pune's learners lead on both quizzes they've taken, and Chennai leads on Functions. The honest report adds two caveats the code exposed: QW-0109's attempt is left out because they have no city yet, and Pune has no Functions result to compare.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll next to the Outcome table: the answer was Pune (9.5). With only 11 attempts, mention that a few more attempts could change the order.

### <font color='green'>Summary</font>

| Learning objective | Level | Takeaway |
|:--|:-:|:--|
| Split-apply-combine (PD-027) | 2 | Split rows by a key, apply a function to each group, combine into one row per group |
| groupby one column (PD-028) | 3 | `df.groupby("key")["col"].func()`; choose the function the question asks for |
| groupby.agg (PD-029) | 3 | `.agg(name=("col", "func"), ...)`: several summaries, each named |
| merge (PD-036) | 3 | `left.merge(right, on="key", how=...)`; check the row count before and after |
| Join types (PD-037) | 2 | inner = both; left / right = all of one side; outer = everything |
| pivot_table (PD-033) | 3 | `index`, `columns`, `values`, `aggfunc`; `NaN` means no data, not zero |
| **Practical value** | | Two separate files become one readable answer, with the gaps in the data stated, not hidden |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
