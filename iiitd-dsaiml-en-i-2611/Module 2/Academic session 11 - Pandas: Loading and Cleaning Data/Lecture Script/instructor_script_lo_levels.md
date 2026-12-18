# <font color='#1d4ed8'>Lecture Script: Pandas: Loading and Cleaning Data</font>

---

## <font color='blue'>Topics and LO Levels</font>

> <font color="red">**🎯 Instructor Note**</font> The level of each LO comes from the LO bank. **Level 3 (Apply)**: learners write and run the code themselves today. **Level 1 (Remember)**: you show it and check it with one line in the room.

| Topic | LO_ID | Learning objective | Level | Type |
|:-:|:--|:--|:-:|:-:|
| 1 | PD-001 | Parse a CSV file into a DataFrame using read_csv with a stated separator and index column | 3 | Apply |
| 1 | PD-005 | Identify a DataFrame's row count, column names and column dtypes | 1 | Remember |
| 2 | PD-008 | Filter rows of a DataFrame using a boolean mask on one column | 3 | Apply |
| 3 | PD-023 | Convert a column to a numeric, datetime-free categorical or string dtype | 3 | Apply |
| 4 | ETL-007 | Remove rows or columns with missing values, reporting the row loss caused | 3 | Apply |
| 5 | PD-044 | Convert column names to stated new names using a rename mapping | 3 | Apply |

Not today's LOs, so mention only briefly: filling gaps instead of dropping them (a later session), combining two conditions with `&`, and `.loc`.

---

## <font color='blue'>Agenda</font>

The lecture runs as five topics. Each topic ends with an **optional** quiz, which is not counted in the planned minutes; use it if time allows. The content below is planned for 104 minutes (about 87%). The remaining 16 minutes are buffer time, so planned content plus buffer makes the full 120 minutes.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Load a CSV and look before you touch | Parse a CSV file into a DataFrame using read_csv with a stated separator and index column<br>Identify a DataFrame's row count, column names and column dtypes | 24 |
| 2 | Keep only the rows you need | Filter rows of a DataFrame using a boolean mask on one column | 20 |
| 3 | Fix columns stored as the wrong type | Convert a column to a numeric, datetime-free categorical or string dtype | 22 |
| 4 | Drop the gaps, and say what it cost | Remove rows or columns with missing values, reporting the row loss caused | 16 |
| 5 | Name things clearly | Convert column names to stated new names using a rename mapping | 10 |
| — | Closing: Outcome & Summary | | 12 |
| | **Planned content** | | **104** |
| — | Buffer: edge cases and doubts, picked by the IM | | 16 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: five of the six LOs are level 3, so every topic has a timed student try on a second file, `attempts.csv`. Identifying shape, names and dtypes (PD-005) is level 1: show it, then one quick check. All code runs in one Colab notebook, top to bottom; later cells reuse earlier variables. The 16-minute buffer has no set content. Use it for edge cases and doubts you choose, as they come up during the session. If it isn't needed, finish with open doubts.

---

## <font color='blue'>Scenario</font>

QuizWhiz, the course's invented ed-tech practice company, has exported its learner results as a CSV file. The file uses an unusual separator, one score says "absent" instead of a number, some cells are empty, and two column names are hard to read. A second export, `attempts.csv`, has the same kinds of problems.

| Today | Goal |
|:--|:--|
| A raw export that opens as one wide column, with text where numbers should be | A clean table with the right types and readable names, and a report of how many rows the cleaning removed |

> <font color="red">**🎯 Instructor Note**</font> All learner names, IDs and scores are invented. Outputs below are from pandas 2.3. In pandas 3, text columns show as `str` instead of `object`; both mean "text". Run `print(pd.__version__)` before class so you know which one learners will see.

---

## <font color='blue'>Problem Statement</font>

A teammate opens the QuizWhiz export and deletes every row that has an empty cell. The table now looks clean, so he sends a report on "all our learners". Half of the learners are missing from it, and nobody reading the report can tell.

> <font color='purple'>**When you clean a table, how do you know what the cleaning cost you?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "A table has 8 rows and only 4 empty cells. What is the most rows you could lose by deleting every row with a gap?" Give learners 30 seconds to respond in chat. Reveal in the Closing (4 rows, half the table).

---

## <font color='blue'>What We Will Use</font>

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | `pd.read_csv(file, sep, index_col)`, `.shape`, `.columns`, `.dtypes` | Read the file properly, then check its size, names and types |
| 2 | `df[mask]` | Keep only the rows where a condition is True |
| 3 | `pd.to_numeric(..., errors="coerce")`, `.astype()` | Turn text into numbers, categories or strings |
| 4 | `.isna().sum()`, `.dropna()` | Count the gaps, remove them, and report the rows lost |
| 5 | `.rename(columns={...})` | Swap hard-to-read names for clear ones |

> <font color='#b45309'>**Watch out for**</font>
> - A wrong separator raises no error. It quietly gives a table with one wide column.
> - One word in a number column is enough to make pandas store the whole column as text.
> - `.dropna()` and `.rename()` return a **new** table. If you don't save the result, nothing changes.
> - `.dropna()` with no arguments drops a row for a gap in **any** column.

---

## <font color='blue'>How: From Raw File to Clean Table</font>

```mermaid
flowchart LR
    A["Topic 1<br>Load and look"] --> B["Topic 2<br>Filter rows"]
    B --> C["Topic 3<br>Fix the types"]
    C --> D["Topic 4<br>Drop gaps, report loss"]
    D --> E["Topic 5<br>Rename columns"]
    E --> F["Closing<br>What did the cleaning cost?"]
    style A fill:#dcfce7,stroke:#16a34a
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#dcfce7,stroke:#16a34a
    style D fill:#dcfce7,stroke:#16a34a
    style E fill:#dcfce7,stroke:#16a34a
    style F fill:#fee2e2,stroke:#dc2626
```

> <font color="red">**🎯 Instructor Note**</font> Every box is green because each topic has a level 3 LO that learners code themselves. Topic 1 also includes one level 1 check (shape, names and types).

---

## <font color='blue'>Topic 1: Load a CSV and Look Before You Touch</font> `24 min`

> **PD-001 · Level 3 and PD-005 · Level 1.** By the end, every learner has loaded a file with a non-default separator and an index column, and can state its row count, column names and dtypes.

> <font color='purple'>**The file has 8 learners and 6 columns. What could go wrong just opening it?**</font>

### <font color='green'>Setup: create the two QuizWhiz files</font>

> <font color="red">**🎯 Instructor Note**</font> Each cell below saves a file in Colab, so nobody has to upload anything. `%%writefile` must be the very first line of the cell. Point out the semicolons, the word `absent`, and the places where two semicolons sit together or a line ends with one: those are empty cells. Learners create both files now; `attempts.csv` is for their student tries.

```text
%%writefile learners.csv
id;name;city;batch;scr;hrs
QW-0101;Riya;Delhi;2611;82;3.5
QW-0102;Aditi;Pune;2611;91;5.0
QW-0103;Arjun;Delhi;2611;absent;2.0
QW-0104;Kabir;Chennai;2611;68;
QW-0105;Meena;Pune;2611;95;6.5
QW-0106;Zoya;;2611;59;1.5
QW-0107;Dev;Delhi;2611;;4.0
QW-0108;Sana;Chennai;2611;88;4.5
```

```text
%%writefile attempts.csv
attempt_id|learner_id|quiz|score|minutes
A01|QW-0101|Python Basics|8|12
A02|QW-0102|Python Basics|9|10
A03|QW-0103|Loops|6|timeout
A04|QW-0105|Loops|10|9
A05|QW-0106|Python Basics|5|
A06|QW-0108|Loops|7|14
```

### <font color='green'>Example: read the file with the default settings</font>

**Predict before running: The file has 8 learners and 6 columns. What will the shape be?**

> <font color="red">**🎯 Instructor Note**</font> Most learners will say `(8, 6)`. Let the surprise land before you explain it.

```python
import pandas as pd

wrong = pd.read_csv("learners.csv")
print(wrong.shape)
print(list(wrong.columns))
```

**Output**

```
(8, 1)
['id;name;city;batch;scr;hrs']
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Imports pandas under its usual alias `pd`, the same way NumPy became `np`.
- **Line 3** Reads the file. With no separator stated, `read_csv` looks for commas.
- **Line 4** Prints `(rows, columns)`: 8 rows, but only 1 column.
- **Line 5** Shows why: the whole header line became one column name.

> <font color='green'>**Result**</font> The file uses semicolons, so pandas found no commas to split on. There was no error message. Only checking the shape showed the problem.

### <font color='green'>Extending it: state the separator and the index column</font>

```python
df = pd.read_csv("learners.csv", sep=";", index_col="id")
print(df.head(3))
```

**Output**

```
          name   city  batch     scr  hrs
id                                       
QW-0101   Riya  Delhi   2611      82  3.5
QW-0102  Aditi   Pune   2611      91  5.0
QW-0103  Arjun  Delhi   2611  absent  2.0
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `sep=";"` states the separator. `index_col="id"` makes the `id` column the row labels.
- **Line 2** `.head(3)` shows the first 3 rows, enough for a quick look.

> <font color='green'>**Result**</font> The result is a **DataFrame**: a table with named columns and labelled rows. The row labels are called the **index**.

### <font color='green'>Extending it: rows, names and types</font>

> <font color="red">**🎯 Instructor Note**</font> This part is PD-005, level 1. Run it yourself, then do the one-line check below.

**Predict before running: What type will the `scr` column be?**

```python
print(df.shape)
print(list(df.columns))
print(df.dtypes)
```

**Output**

```
(8, 5)
['name', 'city', 'batch', 'scr', 'hrs']
name      object
city      object
batch      int64
scr       object
hrs      float64
dtype: object
```

> <font color='green'>**Result**</font> 8 rows and 5 columns (`id` is now the index, so it isn't counted). `hrs` is a number column, but `scr` is `object`, meaning text: the single word `absent` made pandas store every score as text. Topic 3 fixes it.

> <font color="red">**🎯 Instructor Note**</font> One-line check: "Which column has the wrong type, and how can you tell?" Expected: `scr`, because it shows `object` though it should hold numbers.

> <font color='#b45309'>**Common mistake**</font> Starting the analysis straight after `read_csv`. Check `shape`, `columns` and `dtypes` first, every time.

### <font color='green'>Student try</font> `6 min`

Load `attempts.csv`. It uses `|` as its separator, and `attempt_id` should be the index. Print its shape, column names and dtypes. Which column looks like the wrong type?

> <font color="red">**🎯 Instructor Note**</font> This checks PD-001: the frame must load with the stated separator and index column. Spotting `minutes` as `object` is the PD-005 check. Solution:

```python
attempts = pd.read_csv("attempts.csv", sep="|", index_col="attempt_id")
print(attempts.shape)
print(list(attempts.columns))
print(attempts.dtypes)
```

**Output**

```
(6, 4)
['learner_id', 'quiz', 'score', 'minutes']
learner_id    object
quiz          object
score          int64
minutes       object
dtype: object
```

> <font color="red">**🎯 Instructor Note**</font> `minutes` should be a number but is `object`: one cell says `timeout`. If a learner gets shape `(6, 1)`, the separator is wrong; if they get `(6, 5)`, the index column is missing.

### <font color='purple'>Quiz 1 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** `pd.read_csv("sales.csv")` gives a table of shape `(200, 1)`, but the file has 7 columns. What is the most likely cause?

**Options:**
- A) The file has only 1 real column
- B) The file uses a separator other than a comma, and `sep` wasn't given
- C) `index_col` was missing
- D) 200 rows is too many for pandas

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: the file has 7 columns, so something stopped pandas splitting them.
- **B)** Correct: with the wrong separator, each whole line lands in one column, with no error.
- **C)** Wrong: a missing `index_col` adds a column; it doesn't merge them.
- **D)** Wrong: pandas handles millions of rows.

---

## <font color='blue'>Topic 2: Keep Only the Rows You Need</font> `20 min`

> **PD-008 · Level 3.** Every learner builds a boolean mask from a column and uses it to keep only the rows that meet a stated condition.

> <font color='purple'>**QuizWhiz wants only the learners who studied 4 hours or more. How do we keep just those rows?**</font>

### <font color='green'>Example: build the mask</font>

**Predict before running: How many True values will there be?**

```python
mask = df["hrs"] >= 4
print(mask)
```

**Output**

```
id
QW-0101    False
QW-0102     True
QW-0103    False
QW-0104    False
QW-0105     True
QW-0106    False
QW-0107     True
QW-0108     True
Name: hrs, dtype: bool
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `df["hrs"]` selects one column. Comparing it with `>= 4` checks every row at once, giving one True or False per row: a **boolean mask**.
- **Line 2** Kabir (QW-0104) shows False: his hours are missing, and a missing value never passes a comparison.

### <font color='green'>Extending it: apply the mask</font>

```python
active = df[mask]
print(active)
print(len(df), "->", len(active))
```

**Output**

```
          name     city  batch  scr  hrs
id                                      
QW-0102  Aditi     Pune   2611   91  5.0
QW-0105  Meena     Pune   2611   95  6.5
QW-0107    Dev    Delhi   2611  NaN  4.0
QW-0108   Sana  Chennai   2611   88  4.5
8 -> 4
```

> <font color='green'>**Result**</font> `df[mask]` keeps only the rows where the mask is True: 4 of 8 learners. `NaN` means "not a number", pandas's marker for a missing value.

### <font color='green'>Extending it: a text condition</font>

```python
print(df[df["city"] == "Delhi"])
```

**Output**

```
          name   city  batch     scr  hrs
id                                       
QW-0101   Riya  Delhi   2611      82  3.5
QW-0103  Arjun  Delhi   2611  absent  2.0
QW-0107    Dev  Delhi   2611     NaN  4.0
```

> <font color='green'>**Result**</font> The mask can be built inside the brackets in one line. Text conditions use `==` and quotes.

> <font color='#b45309'>**Common mistake**</font> Writing `df[df["city"] = "Delhi"]`. A single `=` stores a value, so Python raises a `SyntaxError`. Use `==` to compare, exactly as in Session 3.1.

> **Brief mention (1 min).** Two conditions are joined with `&` and brackets, like `df[(df["hrs"] >= 4) & (df["city"] == "Pune")]`. Not today's LO.

### <font color='green'>Student try</font> `6 min`

QuizWhiz wants to call learners who studied less than 3 hours. Filter `df` to those learners, print only their `name` and `hrs` columns, and print how many there are.

> <font color="red">**🎯 Instructor Note**</font> This checks PD-008: the mask is built from one column and used to filter rows. Solution:

```python
short_study = df[df["hrs"] < 3]
print(short_study[["name", "hrs"]])
print(len(short_study))
```

**Output**

```
          name  hrs
id                 
QW-0103  Arjun  2.0
QW-0106   Zoya  1.5
2
```

> <font color="red">**🎯 Instructor Note**</font> Kabir isn't listed even though his hours are blank. Ask: "Should a missing value count as less than 3?" It's a good lead into Topic 4. `[["name", "hrs"]]` (double brackets) selects several columns; show it if learners ask.

### <font color='purple'>Quiz 2 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** What does `df["hrs"] >= 4` produce on its own?

**Options:**
- A) A smaller DataFrame with only those rows
- B) One True or False for every row
- C) The number of learners who studied 4 hours or more
- D) An error, because a column can't be compared with a number

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: that needs the mask inside `df[...]`.
- **B)** Correct: it's a boolean mask, one value per row.
- **C)** Wrong: counting needs `.sum()` or `len(df[mask])`.
- **D)** Wrong: pandas compares every value in the column at once.

---

## <font color='blue'>Topic 3: Fix Columns Stored as the Wrong Type</font> `22 min`

> **PD-023 · Level 3.** Every learner converts a numbers-as-text column to numeric and a repeated-label column to categorical, and checks the dtype afterwards.

> <font color='purple'>**QuizWhiz wants learners who scored 80 or more. But `scr` is text. Can we just convert it?**</font>

### <font color='green'>Example: the obvious fix fails</font>

**Predict before running: Will `.astype(float)` work on a column containing "absent"?**

```python
try:
    df["scr"].astype(float)
except ValueError as e:
    print("Error:", e)
```

**Output**

```
Error: could not convert string to float: 'absent'
```

> <font color="red">**🎯 Instructor Note**</font> `try / except` just catches the error so the notebook keeps running. It isn't today's LO; tell learners to read it as "try this, and if it fails, print why".

> <font color='green'>**Result**</font> `.astype(float)` refuses: it can't turn the word `absent` into a number.

### <font color='green'>Extending it: convert, turning bad values into gaps</font>

```python
df["scr"] = pd.to_numeric(df["scr"], errors="coerce")
print(df["scr"])
```

**Output**

```
id
QW-0101    82.0
QW-0102    91.0
QW-0103     NaN
QW-0104    68.0
QW-0105    95.0
QW-0106    59.0
QW-0107     NaN
QW-0108    88.0
Name: scr, dtype: float64
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `pd.to_numeric` converts the column. `errors="coerce"` turns anything that isn't a number into `NaN`, instead of failing. The result is saved back into `df["scr"]`.
- **Line 2** `absent` (QW-0103) is now `NaN`, next to Dev's blank. The column is `float64`.

### <font color='green'>Extending it: categories and strings</font>

```python
df["city"] = df["city"].astype("category")
df["batch"] = df["batch"].astype("string")
print(df.dtypes)
```

**Output**

```
name             object
city           category
batch    string[python]
scr             float64
hrs             float64
dtype: object
```

> <font color='green'>**Result**</font> `city` repeats a few labels (Delhi, Pune, Chennai), so `category` stores it efficiently. `batch` is a code, not a quantity, so `string` stops anyone adding batch numbers together.

```python
print(df[df["scr"] >= 80])
```

**Output**

```
          name     city batch   scr  hrs
id                                      
QW-0101   Riya    Delhi  2611  82.0  3.5
QW-0102  Aditi     Pune  2611  91.0  5.0
QW-0105  Meena     Pune  2611  95.0  6.5
QW-0108   Sana  Chennai  2611  88.0  4.5
```

> <font color='green'>**Result**</font> Now that `scr` is numeric, the filter from Topic 2 works on it: 4 learners scored 80 or more.

> <font color='#b45309'>**Common mistake**</font> Writing `pd.to_numeric(df["scr"], errors="coerce")` without saving it back with `df["scr"] = ...`. The conversion happens, then is thrown away.

### <font color='green'>Student try</font> `7 min`

In `attempts`, convert `minutes` to numbers (turning `timeout` into a gap) and `quiz` to a category. Print the dtypes, then the average of `minutes`.

> <font color="red">**🎯 Instructor Note**</font> This checks PD-023: check each dtype after conversion. Solution:

```python
attempts["minutes"] = pd.to_numeric(attempts["minutes"], errors="coerce")
attempts["quiz"] = attempts["quiz"].astype("category")
print(attempts.dtypes)
print(attempts["minutes"].mean())
```

**Output**

```
learner_id      object
quiz          category
score            int64
minutes        float64
dtype: object
11.25
```

> <font color="red">**🎯 Instructor Note**</font> The average (11.25) uses only the 4 recorded times, because `.mean()` skips gaps. Ask: "Is it fair to leave out the learner who timed out?" There's no single right answer, but learners should notice the choice.

### <font color='purple'>Quiz 3 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** What does `errors="coerce"` do in `pd.to_numeric(col, errors="coerce")`?

**Options:**
- A) Deletes rows that can't be converted
- B) Turns values that can't be converted into `NaN`
- C) Stops with an error at the first bad value
- D) Rounds every value to a whole number

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: no rows are removed; only the bad cell becomes a gap.
- **B)** Correct: unconvertible text becomes `NaN`, and everything else becomes a number.
- **C)** Wrong: that's the default (`errors="raise"`).
- **D)** Wrong: it converts; it doesn't round.

---

## <font color='blue'>Topic 4: Drop the Gaps, and Say What It Cost</font> `16 min`

> **ETL-007 · Level 3.** Every learner removes missing values and reports the row count before and after.

> <font color='purple'>**Now `scr` has two gaps, `city` has one and `hrs` has one. What happens if we just delete every row with a gap?**</font>

### <font color='green'>Example: count, drop, report</font>

**Predict before running: 4 empty cells. How many rows will `.dropna()` remove?**

```python
print(df.isna().sum())
```

**Output**

```
name     0
city     1
batch    0
scr      2
hrs      1
dtype: int64
```

```python
before = len(df)
all_clean = df.dropna()
after = len(all_clean)
lost = before - after
print(before, "rows ->", after, "rows, lost", lost, "(" + str(round(lost / before * 100)) + "%)")
```

**Output**

```
8 rows -> 4 rows, lost 4 (50%)
```

#### <font color='#c2410c'>Code Explanation</font>

- **First cell** `.isna()` marks each gap as True; `.sum()` counts them per column.
- **Line 2** `.dropna()` removes every row with a gap in **any** column.
- **Line 4–5** Works out the loss and prints it, as a count and a percentage.

> <font color='green'>**Result**</font> Each of the 4 gaps was in a different row, so dropping them all removed half the table. This is the teammate's report.

### <font color='green'>Extending it: drop only what the question needs</font>

```python
scored = df.dropna(subset=["scr"])
lost = before - len(scored)
print(before, "rows ->", len(scored), "rows, lost", lost, "(" + str(round(lost / before * 100)) + "%)")
print(list(df.dropna(axis=1).columns))
```

**Output**

```
8 rows -> 6 rows, lost 2 (25%)
['name', 'batch']
```

> <font color='green'>**Result**</font> For a report on scores, only a missing score matters, so `subset=["scr"]` loses 2 rows, not 4. `axis=1` drops **columns** with gaps instead, which here leaves only `name` and `batch`: rarely what you want.

> <font color='#b45309'>**Common mistake**</font> Running `df.dropna()` and reporting on what's left, without saying how many rows went. Always print before and after.

> **Brief mention (1 min).** Filling a gap (for example with the column's average) is another option, taught in a later session.

### <font color='green'>Student try</font> `5 min`

In `attempts`, drop only the rows with a missing `minutes` value. Print the rows before and after, the number lost, and the percentage, then print the remaining table.

> <font color="red">**🎯 Instructor Note**</font> This checks ETL-007: the count before and after must be reported, not just the cleaned table. Solution:

```python
rows_before = len(attempts)
timed = attempts.dropna(subset=["minutes"])
rows_lost = rows_before - len(timed)
print(rows_before, "rows ->", len(timed), "rows, lost", rows_lost, "(" + str(round(rows_lost / rows_before * 100)) + "%)")
print(timed)
```

**Output**

```
6 rows -> 4 rows, lost 2 (33%)
           learner_id           quiz  score  minutes
attempt_id                                          
A01           QW-0101  Python Basics      8     12.0
A02           QW-0102  Python Basics      9     10.0
A04           QW-0105          Loops     10      9.0
A06           QW-0108          Loops      7     14.0
```

### <font color='purple'>Quiz 4 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** A table has 100 rows. `df.dropna()` returns 61 rows. What should your report say?

**Options:**
- A) "Data cleaned."
- B) "100 rows -> 61 rows; 39 rows (39%) removed for missing values."
- C) "61 learners in the data."
- D) Nothing; dropping gaps is routine

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: it hides that more than a third of the data went.
- **B)** Correct: before, after and the loss, so readers know what the numbers cover.
- **C)** Wrong: there were 100 learners; 61 is only those with no gaps.
- **D)** Wrong: a 39% loss can change every conclusion, so it must be reported.

---

## <font color='blue'>Topic 5: Name Things Clearly</font> `10 min`

> **PD-044 · Level 3.** Every learner renames columns from a stated mapping and confirms the columns not in the mapping are untouched.

> <font color='purple'>**A manager reading the report won't know what `scr` and `hrs` mean. Can we rename just those two?**</font>

### <font color='green'>Example: a rename mapping</font>

**Predict before running: Will `name`, `city` and `batch` change?**

```python
report = scored.rename(columns={"scr": "score", "hrs": "hours_studied"})
print(list(report.columns))
print(list(scored.rename(columns={"Scr": "score"}).columns))
```

**Output**

```
['name', 'city', 'batch', 'score', 'hours_studied']
['name', 'city', 'batch', 'scr', 'hrs']
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** The dictionary maps old name → new name. Columns not in it stay exactly as they were. The result is saved as `report`.
- **Line 3** `"Scr"` (capital S) doesn't match `"scr"`, so nothing is renamed, and no error is raised.

> <font color='green'>**Result**</font> Two clear names, three untouched. Names must match exactly, including capitals.

> <font color='#b45309'>**Common mistake**</font> A typo in an old name. `rename` silently ignores it, so print the columns after every rename.

### <font color='green'>Student try</font> `3 min`

Rename `learner_id` to `learner` and `minutes` to `minutes_taken` in `timed`. Save the result as `timed_report` and print its columns.

> <font color="red">**🎯 Instructor Note**</font> This checks PD-044: mapped columns change and unmapped columns (`quiz`, `score`) stay the same. Solution:

```python
timed_report = timed.rename(columns={"learner_id": "learner", "minutes": "minutes_taken"})
print(list(timed_report.columns))
```

**Output**

```
['learner', 'quiz', 'score', 'minutes_taken']
```

### <font color='purple'>Quiz 5 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** You run `df.rename(columns={"hrs": "hours"})` and then print `df.columns`. `hrs` is still there. Why?

**Options:**
- A) `rename` only works on the index
- B) The result wasn't saved; `rename` returns a new table
- C) Column names can't be changed in pandas
- D) `hrs` must be in capitals

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: `columns=` renames columns.
- **B)** Correct: assign it, for example `df = df.rename(...)`, or the change is thrown away.
- **C)** Wrong: renaming columns is common.
- **D)** Wrong: the mapping must match the actual name, which is lowercase.

---

## <font color='blue'>Closing: Outcome & Summary</font> `12 min`

Back to the problem: when you clean a table, how do you know what the cleaning cost you? We answer it using each topic once.

> <font color='purple'>**1. Did we even load the table correctly? (Topic 1)**</font>

Only after stating `sep=";"` and `index_col="id"`, and checking the shape: (8, 5), not (8, 1).

> <font color='purple'>**2. Why did the score filter fail at first? (Topics 2 and 3)**</font>

`scr` was text because of one `absent`. After `pd.to_numeric(..., errors="coerce")`, the mask `df["scr"] >= 80` works.

> <font color='purple'>**3. What did each cleaning choice cost, and does the report say so? (Topics 4 and 5)**</font>

```python
print("Rows in file:", before)
print("Rows if every gap is dropped:", len(all_clean))
print("Rows kept by dropping only missing scores:", len(report))
print(report[["name", "score", "hours_studied"]])
```

**Output**

```
Rows in file: 8
Rows if every gap is dropped: 4
Rows kept by dropping only missing scores: 6
          name  score  hours_studied
id                                  
QW-0101   Riya   82.0            3.5
QW-0102  Aditi   91.0            5.0
QW-0104  Kabir   68.0            NaN
QW-0105  Meena   95.0            6.5
QW-0106   Zoya   59.0            1.5
QW-0108   Sana   88.0            4.5
```

### <font color='green'>Outcome</font>

| Cleaning choice | Rows kept | Rows lost | Who's missing |
|:--|:-:|:-:|:--|
| Drop every row with any gap (the teammate) | 4 of 8 | 4 (50%) | Arjun, Kabir, Zoya, Dev |
| Drop only missing scores (for a score report) | 6 of 8 | 2 (25%) | Arjun (absent), Dev (blank) |

> <font color='green'>**Therefore,**</font> the teammate's "clean" table silently dropped half the learners, including Kabir and Zoya, whose scores were fine. Dropping only what the question needs keeps 6 of 8, and printing "8 rows → 6 rows, lost 2 (25%)" tells every reader exactly what the report covers.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll next to the Outcome table: the answer was 4 rows, half the table, because each of the 4 gaps was in a different row.

### <font color='green'>Summary</font>

| Learning objective | Level | Takeaway |
|:--|:-:|:--|
| Parse a CSV (PD-001) | 3 | `pd.read_csv(file, sep=";", index_col="id")`; a wrong separator gives one wide column and no error |
| Shape, names, dtypes (PD-005) | 1 | Check `.shape`, `.columns` and `.dtypes` before any analysis |
| Filter with a mask (PD-008) | 3 | `df[df["col"] >= value]`; a missing value never passes |
| Convert dtypes (PD-023) | 3 | `pd.to_numeric(..., errors="coerce")`, `.astype("category")`, `.astype("string")`; save it back |
| Drop gaps and report (ETL-007) | 3 | `.dropna(subset=[...])` for what the question needs; always print before, after and the loss |
| Rename columns (PD-044) | 3 | `.rename(columns={"old": "new"})`; unmapped and misspelt names stay unchanged |
| **Practical value** | | A cleaned table that states what it removed can be trusted; one that doesn't can quietly mislead |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
