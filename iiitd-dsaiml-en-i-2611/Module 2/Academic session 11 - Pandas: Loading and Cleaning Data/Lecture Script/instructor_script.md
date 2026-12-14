# <font color='#1d4ed8'>Lecture Script: Pandas: Loading and Cleaning Data</font>

---

## <font color='blue'>Agenda</font>

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Load a CSV and look before you touch | Parse a CSV file into a DataFrame using read_csv with a stated separator and index column<br>Identify a DataFrame's row count, column names and column dtypes | 30 |
| 2 | Keep only the rows you need | Filter rows of a DataFrame using a boolean mask on one column | 25 |
| 3 | Fix columns stored as the wrong type | Convert a column to a numeric, datetime-free categorical or string dtype | 25 |
| 4 | Drop the gaps, then name things clearly | Remove rows or columns with missing values, reporting the row loss caused<br>Convert column names to stated new names using a rename mapping | 25 |
| — | Closing: Outcome & Summary | | 15 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> All code runs in one Google Colab notebook, top to bottom; later cells reuse variables from earlier cells, so run them in order.

---

## <font color='blue'>Scenario</font>

QuizWhiz, the course's invented ed-tech practice company, has exported its learner results as a CSV file. The file uses an unusual separator, one score says "absent" instead of a number, some cells are empty, and two column names are hard to read.

| What QuizWhiz needs | What this session teaches |
|:--|:--|
| Open the exported file as a proper table | `read_csv` with a separator and an index column |
| Know what is in the table before using it | `shape`, `columns` and `dtypes` |
| List only the learners who studied 4 hours or more | Boolean masks |
| Do maths on a score column that arrived as text | Type conversion |
| Handle empty cells and say how many rows were lost | `dropna` and a row-loss report |
| Give columns names anyone can read | `rename` |

> <font color="red">**🎯 Instructor Note**</font> All learner names, IDs and scores are invented for this exercise.

---

## <font color='blue'>Problem Statement</font>

A teammate opens the QuizWhiz export and deletes every row that has an empty cell. The table now looks clean, so he sends a report on "all our learners". Half of the learners are missing from it, and nobody reading the report can tell.

> <font color='purple'>**When you clean a table, how do you know what the cleaning cost you?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "A table has 8 rows and only 4 empty cells. What is the most rows you could lose by deleting every row with a gap?" Give learners 30 seconds to respond in chat. Reveal the answer in the Closing.

---

## <font color='blue'>What We Will Use</font>

| Tool | What it does | Used for |
|:--|:--|:--|
| `pd.read_csv(file, sep, index_col)` | Reads a CSV file into a DataFrame | opening the QuizWhiz export |
| `.head()`, `.shape`, `.columns`, `.dtypes` | Show the first rows, the size, the names and the types | checking the table before using it |
| `df[mask]` | Keeps only the rows where the mask is `True` | finding learners who studied 4 hours or more |
| `pd.to_numeric()`, `.astype()` | Change a column's type | turning text scores into numbers |
| `.isna().sum()`, `.dropna()` | Count gaps, then remove them | handling empty cells |
| `.rename(columns={...})` | Swaps old column names for new ones | turning `scr` into `score` |

> <font color='#b45309'>**Watch out for**</font>
> - A wrong separator does not raise an error here. It quietly gives a table with one wide column.
> - `.dropna()` and `.rename()` return a new table. If you don't save the result, nothing changes.
> - One word in a numeric column is enough to make pandas store the whole column as text.

---

## <font color='blue'>How: From Raw File to Clean Table</font>

```mermaid
flowchart LR
    A["Topic 1<br>Load a CSV and look before you touch"] --> B["Topic 2<br>Keep only the rows you need"]
    B --> C["Topic 3<br>Fix columns stored as the wrong type"]
    C --> D["Topic 4<br>Drop the gaps, then name things clearly"]
    D --> E["Closing<br>What did the cleaning cost?"]
    style A fill:#dbeafe,stroke:#2563eb
    style B fill:#fef3c7,stroke:#d97706
    style C fill:#dcfce7,stroke:#16a34a
    style D fill:#ede9fe,stroke:#7c3aed
    style E fill:#fee2e2,stroke:#dc2626
```

---

## <font color='blue'>Topic 1: Load a CSV and Look Before You Touch</font> `30 min`

> <font color='purple'>**A CSV file is only lines of text. How does Python know where one column ends and the next one begins?**</font>

### <font color='green'>Setup: create the QuizWhiz file</font>

> <font color="red">**🎯 Instructor Note**</font> This cell saves a file called `learners.csv` in Colab, so nobody has to upload anything. `%%writefile` must be the first line of the cell. Point out the semicolons, the word `absent`, and the places where two semicolons sit together or a line ends with one. Those are empty cells.

```python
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

**Output**

```
Writing learners.csv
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
- **Line 4** Prints `(rows, columns)`. There are 8 rows but only 1 column.
- **Line 5** Shows why: the whole header line became one column name.

> <font color='green'>**Result**</font> The file uses semicolons, so pandas found no commas to split on. There was no error message. Only checking the shape revealed the problem.

### <font color='green'>Extending it: state the separator and the index column</font>

> <font color='purple'>**What changes when we tell pandas about the semicolons, and that `id` is the label for each row?**</font>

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

- **Line 1** `sep=";"` states the separator. `index_col="id"` uses the `id` column as the row labels.
- **Line 2** `.head(3)` shows the first 3 rows, which is enough for a quick look.

> <font color='green'>**Result**</font> The result is a **DataFrame**: a table with named columns and labelled rows. The row labels are called the **index**.

### <font color='green'>Inspect it: rows, names and types</font>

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

> <font color="red">**🎯 Instructor Note**</font> Text columns show as `object` in pandas 2 and as `str` in pandas 3. Both mean "text" here. Run `print(pd.__version__)` before class so you know which one learners will see.

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** 8 rows and 5 columns. `id` is the index now, so it is no longer counted as a column.
- **Line 2** Lists the column names.
- **Line 3** Shows the **dtype**, the type of data each column holds.

> <font color='green'>**Result**</font> `hrs` is a number column, but `scr` is text. The single word `absent` made pandas store every score as text. We fix this in Topic 3.

> <font color='#b45309'>**Common mistake**</font> Starting the analysis straight after `read_csv`. Check `shape`, `columns` and `dtypes` first, every time.

### <font color='purple'>Quiz 1</font>

**Question:** `pd.read_csv("sales.csv")` gives a table of shape `(200, 1)`, but the file has 7 columns. What is the most likely cause?

**Options:**
- A) The file has 199 empty rows
- B) pandas can only read one column at a time
- C) The file uses a separator other than a comma
- D) `index_col` was set to the wrong column

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: empty rows affect the row count, not the number of columns.
- **B)** Wrong: pandas reads all the columns when it can find the separator.
- **C)** Correct: with no commas to split on, each line becomes one wide value, as in Topic 1's first example.
- **D)** Wrong: `index_col` was not used in this call at all.

---

## <font color='blue'>Topic 2: Keep Only the Rows You Need</font> `25 min`

> <font color='purple'>**QuizWhiz wants a list of learners who studied 4 hours or more. Do we need a loop with an `if` inside it?**</font>

### <font color='green'>Example: build a mask</font>

**Predict before running: How many values will this print, and of what type?**

> <font color="red">**🎯 Instructor Note**</font> Link this to the NumPy session: the comparison is applied to the whole column at once, just like `scores_arr + 5`.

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

- **Line 1** `df["hrs"]` picks one column. `>= 4` checks every value and gives one `True` or `False` for each row.
- **Line 2** Prints the 8 answers. This list of answers is called a **boolean mask**.

> <font color='green'>**Result**</font> Kabir (QW-0104) has an empty `hrs` cell. A comparison with an empty cell gives `False`, so his row will be left out.

### <font color='green'>Extending it: use the mask to filter</font>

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

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Keeps only the rows where the mask is `True`.
- **Line 2** Prints the filtered table. Dev's empty score shows as `NaN`, which is how pandas displays a missing value.
- **Line 3** Compares the row counts before and after.

> <font color='green'>**Result**</font> `df` itself has not changed. Filtering gives a new, smaller table.

The mask is usually written directly inside the brackets:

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

> <font color='#b45309'>**Common mistake**</font> Writing `df[df["city"] = "Delhi"]`. One `=` assigns a value; a comparison needs `==`.

### <font color='green'>Student try</font> `5 min`

Write one line that shows the learners who studied less than 3 hours.

> <font color="red">**🎯 Instructor Note**</font> Answer: `df[df["hrs"] < 3]`, which gives Arjun (2.0) and Zoya (1.5). Kabir does not appear, because his hours are missing. Ask the class why.

### <font color='purple'>Quiz 2</font>

**Question:** What does `df["hrs"] >= 4` return on its own, without `df[...]` around it?

**Options:**
- A) One `True` or `False` for each row
- B) The rows where `hrs` is 4 or more
- C) The number of rows where `hrs` is 4 or more
- D) A single `True` or `False` for the whole column

**Correct Answer:** A

**Explanation:**
- **A)** Correct: it is the mask. It answers the question for each row but does not pick any rows yet.
- **B)** Wrong: you get the rows only after placing the mask inside `df[...]`.
- **C)** Wrong: nothing has been counted.
- **D)** Wrong: the comparison runs on every value, so there are as many answers as rows.

---

## <font color='blue'>Topic 3: Fix Columns Stored as the Wrong Type</font> `25 min`

> <font color='purple'>**The score column looks like numbers. So why can't we ask for scores of 80 or more?**</font>

### <font color='green'>Example: a filter that fails</font>

**Predict before running: What will happen?**

```python
try:
    print(df[df["scr"] >= 80])
except TypeError as e:
    print("Error:", e)
```

**Output**

```
Error: '>=' not supported between instances of 'str' and 'int'
```

> <font color='green'>**Result**</font> `"82"` is text and `80` is a number, so Python refuses to compare them. This is the same `str` and `int` problem from the first Python session, now in a whole column.

### <font color='green'>Try the obvious fix: astype</font>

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

> <font color='green'>**Result**</font> `.astype(float)` is strict. One value it cannot convert stops the whole conversion.

### <font color='green'>Extending it: convert what you can, and mark the rest as missing</font>

> <font color='purple'>**What should happen to the word "absent" in a column of numbers?**</font>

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

- **Line 1** `pd.to_numeric` turns the text into numbers. `errors="coerce"` replaces anything it can't convert with `NaN`. The result is saved back into the column.
- **Line 2** Arjun's `absent` is now `NaN`, next to Dev's score, which was empty from the start.

> <font color='green'>**Result**</font> The column is now `float64`. Be aware of the cost: "absent" and "empty" look the same from here on. If the difference matters, record it before converting.

### <font color='green'>Two more types: category and string</font>

> <font color='purple'>**`batch` holds 2611. Would it ever make sense to add two batch numbers together?**</font>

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

> <font color="red">**🎯 Instructor Note**</font> In pandas 3, `name` shows as `str` and `batch` shows as `string`. The meaning is the same.

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `category` suits a column with a few values that repeat, such as city names.
- **Line 2** `string` suits a code made of digits. A batch number is a label, not an amount.

| If the column holds | Use | Example |
|:--|:--|:--|
| Amounts you calculate with | `pd.to_numeric(...)` or `.astype(float)` | score, hours |
| A few repeating labels | `.astype("category")` | city |
| Codes, IDs or free text | `.astype("string")` | batch, phone number, PIN code |

Now the filter that failed works:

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

> <font color="red">**🎯 Instructor Note**</font> Dates also have their own type. They are not part of today's session, so park any date questions.

### <font color='purple'>Quiz 3</font>

**Question:** A `price` column contains `"499"`, `"1299"` and `"free"`. What does `pd.to_numeric(df["price"], errors="coerce")` give for `"free"`?

**Options:**
- A) `0`
- B) The text `"free"`, unchanged
- C) An error that stops the cell
- D) `NaN`

**Correct Answer:** D

**Explanation:**
- **A)** Wrong: pandas does not guess that "free" means zero. You would have to replace it yourself.
- **B)** Wrong: a number column cannot keep a word inside it.
- **C)** Wrong: that is what happens without `errors="coerce"`, or with `.astype(float)`.
- **D)** Correct: anything that can't be converted becomes a missing value.

---

## <font color='blue'>Topic 4: Drop the Gaps, Then Name Things Clearly</font> `25 min`

> <font color='purple'>**Deleting every row with a gap took the teammate one line. What did that line cost him?**</font>

### <font color='green'>Example: count the gaps first</font>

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

#### <font color='#c2410c'>Code Explanation</font>

- `.isna()` marks each cell `True` if it is missing. `.sum()` counts the `True` values in each column.

> <font color='green'>**Result**</font> There are 4 missing cells in a table of 40. That sounds small.

### <font color='green'>Drop every row with a gap, and report the loss</font>

**Predict before running: How many of the 8 rows will be left?**

```python
before = len(df)
all_clean = df.dropna()
after = len(all_clean)
lost = before - after
print(f"{before} rows -> {after} rows, lost {lost} ({lost / before * 100:.0f}%)")
```

**Output**

```
8 rows -> 4 rows, lost 4 (50%)
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Saves the row count before cleaning.
- **Line 2** `.dropna()` removes every row that has at least one missing cell.
- **Line 3–4** Count what is left and what was lost.
- **Line 5** Prints the loss as a number and as a percentage.

> <font color='green'>**Result**</font> Each gap sat in a different row, so 4 empty cells cost 4 learners, half of the table. This is exactly what happened to the teammate.

### <font color='green'>Extending it: drop only where it matters</font>

> <font color='purple'>**If the report is only about scores, should Zoya be removed because her city is missing?**</font>

```python
scored = df.dropna(subset=["scr"])
lost = before - len(scored)
print(f"{before} rows -> {len(scored)} rows, lost {lost} ({lost / before * 100:.0f}%)")
```

**Output**

```
8 rows -> 6 rows, lost 2 (25%)
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `subset=["scr"]` checks only the `scr` column, so Kabir and Zoya stay.
- **Line 2–3** Report the new, smaller loss.

Columns can be dropped too:

```python
print(list(df.dropna(axis=1).columns))
```

**Output**

```
['name', 'batch']
```

> <font color='green'>**Result**</font> `axis=1` drops every column that has a gap. Here it removes the scores themselves, so it is the wrong choice for this table. It suits a column that is mostly empty and not needed.

> <font color='#b45309'>**Common mistake**</font> Writing `df.dropna()` on its own line and expecting `df` to change. It returns a new table, so save the result in a variable.

### <font color='green'>Rename the unclear columns</font>

```python
report = scored.rename(columns={"scr": "score", "hrs": "hours_studied"})
print(list(report.columns))
```

**Output**

```
['name', 'city', 'batch', 'score', 'hours_studied']
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** The dictionary maps each old name to its new name, as `{"old": "new"}`. Columns that are not listed keep their names.
- **Line 2** Prints the new names.

**Predict before running: What happens if the old name has a typing mistake?**

```python
print(list(scored.rename(columns={"Scr": "score"}).columns))
```

**Output**

```
['name', 'city', 'batch', 'scr', 'hrs']
```

> <font color='green'>**Result**</font> There is no column called `Scr`, so nothing was renamed, and pandas gave no warning. Always print the column names after renaming.

### <font color='purple'>Quiz 4</font>

**Question:** A table has 200 rows. After `clean = df.dropna(subset=["phone"])`, `len(clean)` is 170. Which report is correct?

**Options:**
- A) 30 rows lost (30%), because phone numbers were missing
- B) 30 rows lost (15%), because phone numbers were missing
- C) 170 rows lost (85%), because phone numbers were missing
- D) No rows lost, because `df` still has 200 rows

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: 30 is the number of rows, not the percentage.
- **B)** Correct: 200 − 170 = 30 rows, and 30 out of 200 is 15%.
- **C)** Wrong: 170 is the number of rows kept.
- **D)** Wrong: `df` is unchanged, but the report is based on `clean`, which is missing 30 rows.

---

## <font color='blue'>Closing: Outcome & Summary</font> `15 min`

Back to the teammate and his report on "all our learners".

> <font color='purple'>**1. What went wrong?**</font>

`.dropna()` removed 4 of the 8 learners because of gaps in columns his report may not have needed.

> <font color='purple'>**2. What should he have done first?**</font>

He should have counted the gaps with `.isna().sum()` and dropped only on the column the report depends on.

> <font color='purple'>**3. What should the report say?**</font>

"Based on 6 of 8 learners. 2 were left out because they have no score."

### <font color='green'>Outcome</font>

| | The teammate's cleaning | Today's approach |
|:--|:--|:--|
| Loading | Trusts that the file opened correctly | Checks `shape`, `columns` and `dtypes` |
| The text score column | Does not notice it | Converts it with `pd.to_numeric` |
| Missing cells | Deletes every row with a gap: 50% lost | Drops only on `scr`: 25% lost |
| The report | Says "all our learners" | States how many rows were lost, and why |

> <font color='green'>**Therefore,**</font> clean data is not only data without gaps. It is data where you can say exactly what you removed.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll: 4 rows. Four empty cells can remove up to four rows, if each one is in a different row. That is what happened today.

### <font color='green'>Summary</font>

| Learning objective | Takeaway |
|:--|:--|
| Parse a CSV file with read_csv | `pd.read_csv(file, sep=";", index_col="id")`; a wrong separator can give one wide column and no error |
| Identify row count, names and dtypes | Check `shape`, `columns` and `dtypes` before anything else |
| Filter rows with a boolean mask | `df["hrs"] >= 4` builds the mask; `df[mask]` keeps the `True` rows |
| Convert a column's dtype | `pd.to_numeric` for amounts, `category` for repeating labels, `string` for codes |
| Remove missing values and report the loss | Compare `len()` before and after `.dropna()`; use `subset` to lose less |
| Rename columns | `.rename(columns={"old": "new"})`; a misspelled old name is ignored |
| **Practical value** | Every table you clean from now on comes with one honest sentence about what was removed |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
