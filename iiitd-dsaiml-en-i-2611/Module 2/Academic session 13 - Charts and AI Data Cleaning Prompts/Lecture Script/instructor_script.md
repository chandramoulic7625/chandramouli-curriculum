# <font color='#1d4ed8'>Lecture Script: Charts and AI Data Cleaning Prompts</font>

---

## <font color='blue'>Topics and LO Levels</font>

> <font color="red">**🎯 Instructor Note**</font> The level of each LO comes from the LO bank. **Level 3 (Apply)**: learners build and run it themselves today. Every LO in this session is level 3, so every topic has a timed student try.

| Topic | LO_ID | Learning objective | Level | Type |
|:-:|:--|:--|:-:|:-:|
| 1 | VIZ-002 | Build a bar chart comparing a metric across categories | 3 | Apply |
| 2 | VIZ-003 | Build a line chart showing a metric over time | 3 | Apply |
| 3 | VIZ-006 | Build a scatter plot of two continuous variables | 3 | Apply |
| 4 | VIZ-011 | Build a Seaborn plot from a long-format DataFrame, mapping columns to x, y and hue | 3 | Apply |
| 5 | PROMPT-031 | Write a prompt that returns a cleaning plan for a described messy dataset | 3 | Apply |

Not today's LOs, so mention only briefly: correlation values (Session 8.1), histograms (Session 7.2), and reshaping wide data into long format with `melt`.

---

## <font color='blue'>Agenda</font>

The lecture runs as five topics. Each topic ends with an **optional** quiz, which is not counted in the planned minutes; use it if time allows. The content below is planned for 104 minutes (about 87%). The remaining 16 minutes are buffer time, so planned content plus buffer makes the full 120 minutes.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Compare categories with a bar chart | Build a bar chart comparing a metric across categories | 20 |
| 2 | Show change over time with a line chart | Build a line chart showing a metric over time | 18 |
| 3 | Look for a relationship with a scatter plot | Build a scatter plot of two continuous variables | 16 |
| 4 | Let Seaborn map columns to x, y and colour | Build a Seaborn plot from a long-format DataFrame, mapping columns to x, y and hue | 20 |
| 5 | Ask AI for a cleaning plan | Write a prompt that returns a cleaning plan for a described messy dataset | 18 |
| — | Closing: Outcome & Summary | | 12 |
| | **Planned content** | | **104** |
| — | Buffer: edge cases and doubts, picked by the IM | | 16 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: all five LOs are level 3, so the minutes are spread evenly, and each topic has a student try of 5 to 6 minutes. Topics 1 to 4 run in one Colab notebook, top to bottom; Topic 5 uses ChatGPT, Claude or Gemini. Learners need `data/stall_daily.csv` and `data/menu_sales.csv` uploaded to Colab (in a `data` folder) before class starts. The 16-minute buffer has no set content. Use it for edge cases and doubts you choose, as they come up during the session. If it isn't needed, finish with open doubts.

---

## <font color='blue'>Scenario</font>

Meera's Chai Adda has two weeks of numbers (1 to 14 December): daily cups and cold coffees at three stalls, the day's highest temperature, and total sales by menu item. Her new investor wants "the story in pictures", and next month's export from the billing app is already messy.

| Today | Goal |
|:--|:--|
| Two CSV files of numbers, and a messy export nobody has cleaned | Four charts that each answer one question, plus a step-by-step cleaning plan for next month's file |

> <font color="red">**🎯 Instructor Note**</font> All data is invented. `stall_daily.csv` is already long format: one row per date and stall. Chart images below were made from this exact code; Colab's default colours and fonts may look slightly different.

---

## <font color='blue'>Problem Statement</font>

The investor asks four questions: what sells most, how sales move day to day, whether weather matters, and how the three stalls compare. Meera has one meeting and no time for tables.

> <font color='purple'>**Which chart answers which question, and how do we make sure each one tells the truth?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "To show whether hotter days sell more cold coffee, which chart would you use?" Options: Bar chart / Line chart / Scatter plot / Pie chart. Give learners 30 seconds. Reveal in the Closing (scatter plot).

---

## <font color='blue'>What We Will Use</font>

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | `plt.bar`, `sort_values`, `plt.ylim(0, …)` | Compare one number across categories, largest first, from zero |
| 2 | `pd.to_datetime`, `plt.plot` | Show a number changing over real dates |
| 3 | `plt.scatter` | Two numeric columns: does one move with the other? |
| 4 | `sns.lineplot`, `sns.scatterplot` with `data=`, `x=`, `y=`, `hue=` | Name the columns; Seaborn draws one colour per group |
| 5 | ChatGPT, Claude or Gemini | A prompt that returns an ordered cleaning plan |

> <font color='#b45309'>**Watch out for**</font>
> - A bar chart's value axis must start at **zero**, or small differences look huge.
> - Dates read from a CSV are **text** until you convert them with `pd.to_datetime`.
> - In a scatter plot, the thing you think **causes** the change goes on the x-axis.
> - With Seaborn, pass the whole DataFrame and **name** the columns; don't slice the data for each group yourself.

---

## <font color='blue'>How: Four Questions, Four Charts, One Plan</font>

```mermaid
flowchart LR
    A["Topic 1<br>Bar chart"] --> B["Topic 2<br>Line chart"]
    B --> C["Topic 3<br>Scatter plot"]
    C --> D["Topic 4<br>Seaborn with hue"]
    D --> E["Topic 5<br>Cleaning-plan prompt"]
    E --> F["Closing<br>The investor's four answers"]
    style A fill:#dcfce7,stroke:#16a34a
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#dcfce7,stroke:#16a34a
    style D fill:#dcfce7,stroke:#16a34a
    style E fill:#dcfce7,stroke:#16a34a
    style F fill:#fee2e2,stroke:#dc2626
```

> <font color="red">**🎯 Instructor Note**</font> Every box is green because every topic is level 3: learners build each chart and write the prompt themselves.

---

## <font color='blue'>Topic 1: Compare Categories with a Bar Chart</font> `20 min`

> **VIZ-002 · Level 3.** Every learner builds a bar chart with the categories sorted by value and the value axis starting at zero.

> <font color='purple'>**"What sells most?" Seven menu items, one number each. What's the quickest picture?**</font>

### <font color='green'>Example: the first attempt</font>

**Predict before running: Will the bars be in order of sales?**

```python
import pandas as pd
import matplotlib.pyplot as plt

menu = pd.read_csv("data/menu_sales.csv")
print(menu)
```

**Output**

```
            item  cups_sold
0   Cutting chai       1840
1    Ginger chai        960
2   Elaichi chai        720
3      Bun maska        610
4    Cold coffee        430
5      Lemon tea        260
6  Filter coffee        515
```

```python
plt.bar(menu["item"], menu["cups_sold"])
plt.show()
```

<p align="center"><img src="images/01_bar_unsorted.png" alt="Unsorted bar chart of cups sold by menu item, with overlapping labels and Filter coffee out of order at the far right" width="600"></p>

> <font color='green'>**Result**</font> It works, but the labels overlap, there's no title or axis label, and Filter coffee (515) sits after Lemon tea (260), so the eye can't rank them.

### <font color='green'>Extending it: sorted, labelled, from zero</font>

```python
menu_sorted = menu.sort_values("cups_sold", ascending=False)
plt.figure(figsize=(9, 4))
plt.bar(menu_sorted["item"], menu_sorted["cups_sold"], color="#2563eb")
plt.title("Cups sold by item, 1 to 14 Dec")
plt.xlabel("Item")
plt.ylabel("Cups sold")
plt.ylim(0, 2000)
plt.xticks(rotation=30)
plt.tight_layout()
plt.show()
print(menu_sorted["item"].tolist())
```

<p align="center"><img src="images/02_bar_sorted.png" alt="Sorted bar chart of cups sold by item from Cutting chai at 1840 down to Lemon tea at 260, y-axis from 0 to 2000" width="800"></p>

**Output**

```
['Cutting chai', 'Ginger chai', 'Elaichi chai', 'Bun maska', 'Filter coffee', 'Cold coffee', 'Lemon tea']
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Sorts the rows by sales, largest first, so the bars come out ranked.
- **Line 2** `figsize=(9, 4)` makes the chart wide enough for 7 labels.
- **Line 3** `plt.bar(categories, values)`: one bar per item.
- **Line 4–6** A title and axis labels, so the chart explains itself.
- **Line 7** `plt.ylim(0, 2000)` makes the value axis start at zero.
- **Line 8–9** Tilts the labels and trims spare space, so nothing overlaps.

> <font color='green'>**Result**</font> Cutting chai sells about twice as much as the next item. Because the bars start at zero, bar length is honest: twice the height means twice the cups.

> <font color='#b45309'>**Common mistake**</font> Letting the value axis start at, say, 200. Lemon tea's bar would almost disappear, and the gaps between items would look far bigger than they are.

### <font color='green'>Student try</font> `6 min`

Load `data/stall_daily.csv` as `daily`. Using the groupby from Session 6.2, find the **total** cups per stall, sort them largest first, and draw a bar chart with a title, a y-axis label, and an axis starting at zero.

> <font color="red">**🎯 Instructor Note**</font> This checks VIZ-002: marked on the categories being sorted by value and the axis starting at zero. Keep `daily`; the next topics use it. Solution:

```python
daily = pd.read_csv("data/stall_daily.csv")
by_stall = daily.groupby("stall")["cups"].sum().sort_values(ascending=False)
print(by_stall)
plt.figure(figsize=(6, 4))
plt.bar(by_stall.index, by_stall.values, color="#16a34a")
plt.title("Total cups by stall, 1 to 14 Dec")
plt.ylabel("Cups")
plt.ylim(0, by_stall.max() * 1.1)
plt.show()
```

**Output**

```
stall
Kothrud    3414
Baner      2656
Aundh      2246
Name: cups, dtype: int64
```

<p align="center"><img src="images/03_bar_stalls.png" alt="Bar chart of total cups by stall: Kothrud 3414, Baner 2656, Aundh 2246, axis from zero" width="500"></p>

> <font color="red">**🎯 Instructor Note**</font> `by_stall.max() * 1.1` leaves 10% headroom above the tallest bar. `plt.ylim(0, 3800)` is equally correct.

### <font color='purple'>Quiz 1 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** A bar chart shows Stall A at 210 and Stall B at 230, with the y-axis running from 200 to 240. What's the problem?

**Options:**
- A) Nothing; the axis fits the data tightly
- B) B's bar looks three times as tall as A's, though B sold only about 10% more
- C) The bars should be horizontal
- D) There should be a line through the bars

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: a tight axis distorts bar lengths.
- **B)** Correct: from 200, the bars are 10 and 30 units tall. Bars must start at zero.
- **C)** Wrong: direction doesn't fix the baseline.
- **D)** Wrong: a line doesn't fix the misleading lengths.

---

## <font color='blue'>Topic 2: Show Change over Time with a Line Chart</font> `18 min`

> **VIZ-003 · Level 3.** Every learner draws a line chart from a date column that has been converted to real dates, not left as text.

> <font color='purple'>**"How do sales move day to day?" The `date` column looks like dates. Is it?**</font>

### <font color='green'>Example: check, convert, plot</font>

**Predict before running: What type will pandas give the `date` column?**

```python
print(daily.dtypes)
print(daily["date"].head(3).tolist())
```

**Output**

```
date            object
stall           object
cups             int64
cold_coffee      int64
max_temp_c     float64
dtype: object
['2026-12-01', '2026-12-01', '2026-12-01']
```

> <font color='green'>**Result**</font> `object` means text. To pandas, "2026-12-10" is just a string, so it can't space the days correctly or know that 10 December comes after 9 December.

```python
daily["date"] = pd.to_datetime(daily["date"])
print(daily["date"].dtype)
kothrud = daily[daily["stall"] == "Kothrud"]
plt.figure(figsize=(9, 4))
plt.plot(kothrud["date"], kothrud["cups"], marker="o")
plt.title("Kothrud: cups per day")
plt.xlabel("Date")
plt.ylabel("Cups")
plt.tight_layout()
plt.show()
print(kothrud["cups"].max(), kothrud.loc[kothrud["cups"].idxmax(), "date"].date())
```

**Output**

```
datetime64[ns]
260 2026-12-12
```

<p align="center"><img src="images/04_line_kothrud.png" alt="Line chart of Kothrud cups per day from 1 to 14 December, with peaks on 5 and 12 December" width="800"></p>

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `pd.to_datetime` turns the text into real dates (`datetime64`).
- **Line 3** A boolean mask (Session 6.1) keeps only Kothrud's 14 rows.
- **Line 5** `plt.plot(x, y)` joins the points in date order; `marker="o"` shows each day.
- **Last line** The best day: 260 cups on 12 December.

> <font color='green'>**Result**</font> Kothrud peaks on 5 and 12 December, both Saturdays. A line chart shows that weekly rhythm at a glance; a table of 14 numbers doesn't.

> <font color="red">**🎯 Instructor Note**</font> A line chart's y-axis doesn't have to start at zero; the shape over time is the message. Bar charts do. Point out the difference.

> <font color='#b45309'>**Common mistake**</font> Plotting before converting dates. With text dates, the x-axis is just a list of labels: gaps between dates vanish, and orders from different months can sort in the wrong order.

### <font color='green'>Student try</font> `5 min`

Draw a line chart of **cold coffee** sold per day at **Aundh**, with a title and axis labels. Print the lowest and highest daily cold-coffee counts.

> <font color="red">**🎯 Instructor Note**</font> This checks VIZ-003: marked on the x-axis being real dates (`daily["date"]` was already converted above). If a learner restarted Colab, they must rerun the `pd.to_datetime` line first. Solution:

```python
aundh = daily[daily["stall"] == "Aundh"]
plt.figure(figsize=(9, 4))
plt.plot(aundh["date"], aundh["cold_coffee"], marker="o", color="#c2410c")
plt.title("Aundh: cold coffee per day")
plt.xlabel("Date")
plt.ylabel("Cold coffee sold")
plt.tight_layout()
plt.show()
print(aundh["cold_coffee"].min(), aundh["cold_coffee"].max())
```

**Output**

```
5 29
```

<p align="center"><img src="images/05_line_aundh_cold_coffee.png" alt="Line chart of Aundh cold coffee per day, swinging between 5 and 29" width="800"></p>

> <font color="red">**🎯 Instructor Note**</font> Cold coffee swings far more than chai, from 5 to 29. Ask, "What might drive that?" Then go to Topic 3.

### <font color='purple'>Quiz 2 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** After `pd.read_csv`, `df["date"].dtype` shows `object`. What should you do before drawing a line chart over time?

**Options:**
- A) Nothing; matplotlib understands dates in text
- B) `df["date"] = pd.to_datetime(df["date"])`
- C) `df["date"] = df["date"].astype(int)`
- D) Sort the column alphabetically

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: text dates are treated as labels, not as points in time.
- **B)** Correct: it converts the text into real dates.
- **C)** Wrong: "2026-12-01" can't become an integer.
- **D)** Wrong: alphabetical order isn't date order for every format, and the values would still be text.

---

## <font color='blue'>Topic 3: Look for a Relationship with a Scatter Plot</font> `16 min`

> **VIZ-006 · Level 3.** Every learner draws a scatter plot of two numeric columns with the independent variable on x and the dependent variable on y.

> <font color='purple'>**"Does weather matter?" Temperature and cups are both numbers. How do we see whether they move together?**</font>

### <font color='green'>Example: temperature vs chai at Kothrud</font>

**Predict before running: On hotter days, will Kothrud sell more chai or less?**

```python
plt.figure(figsize=(6, 4))
plt.scatter(kothrud["max_temp_c"], kothrud["cups"])
plt.title("Kothrud: hotter days, fewer cups of chai?")
plt.xlabel("Max temperature (°C)")
plt.ylabel("Cups of chai")
plt.show()
print(round(kothrud["max_temp_c"].corr(kothrud["cups"]), 2))
```

**Output**

```
-0.47
```

<p align="center"><img src="images/06_scatter_temp_chai.png" alt="Scatter plot of Kothrud max temperature against cups of chai, a loose downward pattern" width="500"></p>

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** `plt.scatter(x, y)`: one dot per day. Temperature goes on x because it's the thing that might **cause** a change; cups go on y because they **respond**.
- **Last line** A correlation of −0.47: a moderate downward pattern. (A brief mention; correlation is taught in Session 8.1.)

> <font color='green'>**Result**</font> There's a loose downward pattern: hotter days tend to sell somewhat fewer cups of chai. But it's loose, because Saturdays sell more whatever the weather.

> <font color='#b45309'>**Common mistake**</font> Swapping the axes. "Cups on x, temperature on y" suggests chai sales change the weather. Put the driver on x and the outcome on y.

### <font color='green'>Student try</font> `5 min`

Using all three stalls (`daily`), draw a scatter plot to check whether hotter days sell more **cold coffee**. Choose the axes carefully, and label both.

> <font color="red">**🎯 Instructor Note**</font> This checks VIZ-006: marked on the independent and dependent variables being the right way round (temperature on x, cold coffee on y). Solution:

```python
plt.figure(figsize=(6, 4))
plt.scatter(daily["max_temp_c"], daily["cold_coffee"], color="#7c3aed")
plt.title("All stalls: temperature vs cold coffee")
plt.xlabel("Max temperature (°C)")
plt.ylabel("Cold coffee sold")
plt.show()
print(round(daily["max_temp_c"].corr(daily["cold_coffee"]), 2))
```

**Output**

```
0.85
```

<p align="center"><img src="images/07_scatter_temp_cold_coffee.png" alt="Scatter plot of max temperature against cold coffee sold for all stalls, a clear upward pattern" width="500"></p>

> <font color="red">**🎯 Instructor Note**</font> A clear upward pattern (0.85): much stronger than chai's. But all three stalls are mixed together in one colour. Topic 4 separates them.

### <font color='purple'>Quiz 3 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** You want to see whether delivery distance affects delivery time. Which axes?

**Options:**
- A) x = delivery time, y = distance
- B) x = distance, y = delivery time
- C) Either; it never matters
- D) Both on the y-axis

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: that puts the outcome on x.
- **B)** Correct: distance is the driver (x); time responds (y).
- **C)** Wrong: the dots are the same, but readers expect x to be the cause, so swapping misleads.
- **D)** Wrong: a scatter plot needs one variable on each axis.

---

## <font color='blue'>Topic 4: Let Seaborn Map Columns to x, y and Colour</font> `20 min`

> **VIZ-011 · Level 3.** Every learner builds a Seaborn plot from the whole long-format DataFrame by naming the x, y and hue columns, without slicing the data per group.

> <font color='purple'>**"How do the three stalls compare over time?" With matplotlib, that's three filters and three `plt.plot` calls. Is there a shorter way?**</font>

### <font color='green'>Example: one call, three coloured lines</font>

**Predict before running: How many lines will one `sns.lineplot` call draw?**

```python
import seaborn as sns

print(daily.head(3))
plt.figure(figsize=(9, 4))
sns.lineplot(data=daily, x="date", y="cups", hue="stall", marker="o")
plt.title("Cups per day, by stall")
plt.tight_layout()
plt.show()
```

**Output**

```
        date    stall  cups  cold_coffee  max_temp_c
0 2026-12-01  Kothrud   236           26        29.5
1 2026-12-01    Baner   182           19        29.5
2 2026-12-01    Aundh   147           20        29.5
```

<p align="center"><img src="images/08_seaborn_line_by_stall.png" alt="Seaborn line chart of cups per day with three coloured lines for Kothrud, Baner and Aundh, and a legend" width="800"></p>

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Seaborn is a charting library built on matplotlib. `sns` is its usual alias.
- **Line 3** The data is **long format**: one row per date **and** stall, with the stall in its own column.
- **Line 5** `data=daily` passes the whole table. `x=`, `y=` and `hue=` **name** columns. `hue="stall"` gives each stall its own colour and adds a legend.

> <font color='green'>**Result**</font> One call drew three lines. The stalls mostly rise and fall together around the weekends, so the weekly rhythm is shared, while Kothrud stays well ahead every day.

> **Brief mention (1 min).** If data arrives **wide** (one column per stall), `pd.melt` turns it long. Not today's LO.

> <font color='#b45309'>**Common mistake**</font> Filtering each stall yourself and calling `sns.lineplot` three times. It works, but you lose the automatic colours and legend, and the mapping is hidden in your filters instead of declared in one line.

### <font color='green'>Student try</font> `6 min`

Redo Topic 3's cold-coffee scatter with Seaborn: temperature on x, cold coffee on y, and a different colour for each stall. Then print each stall's average cold coffee per day.

> <font color="red">**🎯 Instructor Note**</font> This checks VIZ-011: marked on the mapping being declared (`data=daily`, `x=`, `y=`, `hue=`) rather than the data being pre-sliced. Solution:

```python
plt.figure(figsize=(6, 4))
sns.scatterplot(data=daily, x="max_temp_c", y="cold_coffee", hue="stall")
plt.title("Temperature vs cold coffee, by stall")
plt.show()
print(daily.groupby("stall")["cold_coffee"].mean().round(1))
```

**Output**

```
stall
Aundh      16.5
Baner      19.3
Kothrud    25.1
Name: cold_coffee, dtype: float64
```

<p align="center"><img src="images/09_seaborn_scatter_by_stall.png" alt="Seaborn scatter plot of temperature against cold coffee, coloured by stall; all three stalls rise with temperature, Kothrud highest" width="500"></p>

> <font color="red">**🎯 Instructor Note**</font> Every stall rises with temperature; Kothrud's dots sit highest. Ask, "What would a bar chart of these three averages show, and what would it hide?" (It would show the averages but hide the link with temperature.)

### <font color='purple'>Quiz 4 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** In `sns.lineplot(data=daily, x="date", y="cups", hue="stall")`, what does `hue="stall"` do?

**Options:**
- A) Sorts the rows by stall
- B) Draws a separately coloured line for each stall, with a legend
- C) Keeps only the first stall
- D) Changes the background colour

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: hue groups by colour; it doesn't sort the table.
- **B)** Correct: each value in the `stall` column gets its own colour.
- **C)** Wrong: no rows are dropped.
- **D)** Wrong: hue colours the data, not the background.

---

## <font color='blue'>Topic 5: Ask AI for a Cleaning Plan</font> `18 min`

> **PROMPT-031 · Level 3.** Every learner writes a prompt that returns an **ordered** cleaning plan in which each step names the defect it fixes.

> <font color='purple'>**January's export from the billing app is messy. Before writing any code, can AI help us plan the cleaning?**</font>

### <font color='green'>Example: a vague prompt, then a specific one</font>

**Predict before running: Will "clean my data" give a plan you could follow step by step?**

> <font color="red">**🎯 Instructor Note**</font> Run both prompts yourself in ChatGPT, Claude or Gemini; learners only watch. Don't upload any real customer data; describe the file instead.

```text
Prompt A (vague):
Clean my chai shop sales data.
```

```text
Expected pattern:
Generic advice: "remove duplicates, handle missing values, standardise
formats, check outliers". Not tied to this file, not ordered, and no reason
for each step.
```

```text
Prompt B (specific):
I have a CSV export of daily chai stall sales with columns:
date, stall, cups, cold_coffee, max_temp_c (about 90 rows).
Problems I can see:
- dates come in two formats: 2027-01-03 and 03/01/2027
- the stall name is spelled "Kothrud", "kothrud " and "KOTHRUD"
- some rows appear twice, exactly
- 3 rows have a blank cups value
- one row has cups = -5
- max_temp_c is text like "29.5°C"
Give me a numbered cleaning plan in the order I should do it. For each step,
name the problem it fixes, the pandas method I'd use, and how I check it worked.
Do not write the full code. Ask me before deciding how to handle blanks.
```

```text
Sample response (wording will vary):
1. Standardise stall names: fixes "kothrud " / "KOTHRUD". Use
   .str.strip().str.title(). Check: .unique() shows 3 names.
2. Remove exact duplicates: fixes repeated rows. Use .drop_duplicates().
   Check: row count before and after.
3. Parse dates: fixes the two formats. Use pd.to_datetime with dayfirst=True
   for the dd/mm rows. Check: dtype is datetime64, no NaT.
4. Convert temperature: fixes "29.5°C" text. Strip "°C", then pd.to_numeric.
   Check: dtype is float.
5. Invalid cups: fixes cups = -5. Treat negative counts as missing.
   Check: no values below 0.
6. Blank cups: you need to decide. Options: drop these rows (report the
   loss) or leave them out of totals. Which do you prefer?
```

#### <font color='#c2410c'>Step Explanation</font>

- **Prompt B, lines 1–2** States the file's columns and size, so the plan fits this file.
- **Lines 3–9** Lists each **defect** seen. The AI can't open the file, so it only knows what we describe.
- **Lines 10–11** Asks for an **ordered**, numbered plan, with the defect, the method and a check for each step.
- **Lines 12** Keeps the human in charge of a judgement call (the blanks).

> <font color='green'>**Result**</font> Prompt B returns a plan you can follow and check. Order matters: names are fixed **before** duplicates are removed, because "Kothrud" and "kothrud " rows only become exact duplicates once the names match.

> <font color='#b45309'>**Common mistake**</font> Accepting a plan without checking its order or its claims. Read every step: does it name a defect that's really in your file? Would doing step 3 before step 1 change the result?

### <font color='green'>Student try</font> `6 min`

QuizWhiz's quiz export (from Session 6.1) has these problems: the separator is `;`, one score is the word `absent`, `city` has blanks, `Delhi` is also written `delhi` and `New Delhi`, a learner appears twice, and the columns are called `scr` and `hrs`. Write a prompt that returns an ordered cleaning plan, run it, and paste back both the prompt and the plan.

> <font color="red">**🎯 Instructor Note**</font> This checks PROMPT-031: marked on the plan being ordered, and on each step naming the defect it fixes. A strong prompt describes the columns, lists every defect, asks for a numbered order with the defect, method and check per step, and asks before deciding about `New Delhi` (the same city or not?). Sample strong prompt:

```text
I have a CSV of quiz results with columns id, name, city, batch, scr, hrs,
separated by ";". Problems: one score is "absent", some city cells are blank,
Delhi appears as "Delhi", "delhi" and "New Delhi", one learner appears twice,
and scr / hrs are unclear names. Give me a numbered cleaning plan in the order
I should do it. For each step: the problem it fixes, the pandas method, and a
check. Ask me before merging "New Delhi" with "Delhi".
```

> <font color="red">**🎯 Instructor Note**</font> Accept any sensible order, as long as reading the file with `sep=";"` comes first and city names are standardised before duplicates are checked. Reject a plan that silently drops every row with a blank.

### <font color='purple'>Quiz 5 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Why should a cleaning prompt list the actual defects in the file?

**Options:**
- A) It makes the prompt longer, which the AI prefers
- B) The AI can't see the file, so it can only plan for the problems you describe
- C) The AI will then write the code automatically
- D) It isn't needed; AI finds defects on its own

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: length alone doesn't help; specific details do.
- **B)** Correct: without the defects, you get generic advice that may not fit.
- **C)** Wrong: we asked for a plan, not code, and code still needs checking.
- **D)** Wrong: with only a description, there's nothing for it to inspect.

---

## <font color='blue'>Closing: Outcome & Summary</font> `12 min`

Back to the problem: which chart answers which of the investor's questions, and how do we keep each one honest? We answer it using each topic once.

> <font color='purple'>**1. What sells most, and which stall leads? (Topic 1)**</font>

A sorted bar chart from zero: Cutting chai (1,840 cups); Kothrud (3,414 cups).

> <font color='purple'>**2. How do sales move, and does weather matter? (Topics 2 and 3)**</font>

The line chart shows Saturday peaks. The scatter plots show cold coffee rising strongly with temperature (0.85), and chai falling a little (−0.47).

> <font color='purple'>**3. How do the stalls compare, and is next month's data ready? (Topics 4 and 5)**</font>

```python
summary = daily.groupby("stall").agg(total_cups=("cups", "sum"), best_day=("cups", "max")).sort_values("total_cups", ascending=False)
print(summary)
```

**Output**

```
         total_cups  best_day
stall                        
Kothrud        3414       260
Baner          2656       204
Aundh          2246       176
```

### <font color='green'>Outcome</font>

| Investor's question | Chart | The honest rule | Answer |
|:--|:--|:--|:--|
| What sells most? | Bar | Sorted, axis from zero | Cutting chai, about twice the next item |
| How do sales move? | Line | Real dates on x | Peaks every Saturday (5 and 12 Dec) |
| Does weather matter? | Scatter | Driver (temperature) on x | Cold coffee: strongly up. Chai: slightly down |
| How do stalls compare? | Seaborn with hue | Whole table, columns named | Kothrud leads daily; all three share the weekly rhythm |
| Is January's file ready? | Cleaning-plan prompt | Ordered steps, each naming its defect | Not yet: 6 ordered steps, with blanks left for Meera to decide |

> <font color='green'>**Therefore,**</font> each of the investor's questions has its own chart type, and each chart has one rule that keeps it honest. Bars start at zero, time is real dates, causes go on x, and groups get colours by name. Before January's numbers can be charted, an ordered cleaning plan comes first.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll next to the Outcome table: the answer was the scatter plot (two numeric columns, temperature on x).

### <font color='green'>Summary</font>

| Learning objective | Level | Takeaway |
|:--|:-:|:--|
| Bar chart (VIZ-002) | 3 | `sort_values` then `plt.bar`; `plt.ylim(0, …)` so bar length is honest |
| Line chart (VIZ-003) | 3 | `pd.to_datetime` first, then `plt.plot(dates, values)` |
| Scatter plot (VIZ-006) | 3 | `plt.scatter(driver, outcome)`: independent on x, dependent on y |
| Seaborn with hue (VIZ-011) | 3 | `sns.lineplot(data=df, x=..., y=..., hue=...)` on long data; name columns, don't slice |
| Cleaning-plan prompt (PROMPT-031) | 3 | Describe the columns and every defect; ask for numbered steps, each with its defect, method and check |
| **Practical value** | | Four honest charts answer an investor in one meeting, and a checked plan makes next month's data safe to chart |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
