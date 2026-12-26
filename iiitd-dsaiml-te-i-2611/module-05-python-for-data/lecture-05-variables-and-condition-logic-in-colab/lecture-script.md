# <font color='#1d4ed8'>Lecture Script: Variables and Condition Logic in Colab</font>

---

## <font color='blue'>Topics and LO Levels</font>

> <font color="red">**🎯 Instructor Note**</font> The level of each LO comes from the LO bank. **Level 3 (Apply)**: learners write and run the code themselves today. **Level 2 (Understand)**: learners explain or classify; no coding task.

| Topic | LO_ID | Learning objective | Level | Type |
|:-:|:--|:--|:-:|:-:|
| 1 | CLI-037 | Write and run code in a notebook cell, separating code cells from markdown cells | 3 | Apply |
| 2 | PY-001 | Write a script that stores values in named variables following Python naming conventions | 3 | Apply |
| 2 | PY-002 | Classify a value as int, float, str or bool | 2 | Understand |
| 3 | PY-003 | Convert a value between string, integer and float types | 3 | Apply |
| 4 | PY-005 | Compute a result using arithmetic operators, including integer division and modulo | 3 | Apply |
| 4 | PY-007 | Construct a boolean expression using comparison and logical operators | 3 | Apply |
| 5 | PY-011 | Implement branching logic for a stated business rule using if/elif/else | 3 | Apply |

Not today's LOs, so mention only briefly: `round()`, f-strings, and loops (next session, which repeats today's logic over many values).

---

## <font color='blue'>Agenda</font>

The lecture runs as five topics. Each topic ends with an **optional** quiz, which is not counted in the planned minutes; use it if time allows. The content below is planned for 104 minutes (about 87%). The remaining 16 minutes are buffer time, so planned content plus buffer makes the full 120 minutes.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Your first Colab notebook | Write and run code in a notebook cell, separating code cells from markdown cells | 12 |
| 2 | Name it, store it, know its type | Write a script that stores values in named variables following Python naming conventions<br>Classify a value as int, float, str or bool | 18 |
| 3 | When "3" isn't 3 | Convert a value between string, integer and float types | 16 |
| 4 | Calculate, then ask yes or no | Compute a result using arithmetic operators, including integer division and modulo<br>Construct a boolean expression using comparison and logical operators | 22 |
| 5 | One rule, the right branch | Implement branching logic for a stated business rule using if/elif/else | 24 |
| — | Closing: Outcome & Summary | | 12 |
| | **Planned content** | | **104** |
| — | Buffer: edge cases and doubts, picked by the IM | | 16 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: today is the first time learners write Python. Every topic except the type classification in Topic 2 is level 3, so each has a timed student try in Colab. Keep the level 2 part of Topic 2 to a few minutes. The 16-minute buffer has no set content. Use it for edge cases and doubts you choose, as they come up during the session. If it isn't needed, finish with open doubts.

---

## <font color='blue'>Scenario</font>

Chai Adda, Meera's three chai stalls in Pune, now wants to stop working out each bill by hand. Every order has a customer, a stall, a number of cups and a price, and a discount rule Meera keeps forgetting.

| Today | Goal |
|:--|:--|
| Bills are worked out on a calculator, and the discount depends on who's at the counter | A Colab notebook that stores one order, calculates its bill, and applies the discount rule the same way every time |

> <font color="red">**🎯 Instructor Note**</font> Last session (2.2) was the last one using only AI chat tools. Today learners open Google Colab (colab.research.google.com, signed in with any Google account) and write code for the first time. All order data is invented. A cutting chai costs ₹15.

---

## <font color='blue'>Problem Statement</font>

Meera's discount rule: orders of ₹500 or more get ₹50 off, orders of ₹300 or more get ₹20 off, and smaller orders get nothing. Last Sunday, two cashiers gave three different discounts on a ₹500 order.

> <font color='purple'>**Can we write the rule once, so a ₹500 order gets the same discount every time?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "Under Meera's rule, what discount does an order of exactly ₹500 get?" Options: ₹0 / ₹20 / ₹50. Give learners 30 seconds. Reveal in the Closing (₹50), where the code tests the boundary values.

---

## <font color='blue'>What We Will Use</font>

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | Code cell, markdown cell, `print()`, Shift+Enter | Code cells run; markdown cells only display notes |
| 2 | `=`, `type()` | A name points to a value, and Python gives the value a type |
| 3 | `int()`, `float()`, `str()` | Change "3" (text) into 3 (a number) before doing maths |
| 4 | `+ - * / // %`, `== != >= <`, `and or not` | Calculate a bill, then turn a condition into True or False |
| 5 | `if`, `elif`, `else` | Run exactly one branch: the first condition that is True |

> <font color='#b45309'>**Watch out for**</font>
> - Python is case-sensitive: `True` works, `true` raises an error.
> - Anything in quotes is a `str`, even `"3"`.
> - `int(8.99)` is `8`: `int()` chops off the decimals, it doesn't round.
> - `=` stores a value; `==` compares two values.
> - In an `if / elif` chain, Python stops at the **first** True condition, so put the highest threshold first.
> - Indentation (4 spaces) is part of the code. It tells Python which lines belong to which branch.

---

## <font color='blue'>How: Walking Through One Chai Adda Order</font>

```mermaid
flowchart LR
    A["Topic 1<br>First notebook"] --> B["Topic 2<br>Variables and types"]
    B --> C["Topic 3<br>Type conversion"]
    C --> D["Topic 4<br>Operators"]
    D --> E["Topic 5<br>if / elif / else"]
    E --> F["Closing<br>Same discount every time?"]
    style A fill:#dcfce7,stroke:#16a34a
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#dcfce7,stroke:#16a34a
    style D fill:#dcfce7,stroke:#16a34a
    style E fill:#dcfce7,stroke:#16a34a
    style F fill:#fee2e2,stroke:#dc2626
```

> <font color="red">**🎯 Instructor Note**</font> Every box is green because each topic has a level 3 LO that learners code themselves. Topic 2 also has one level 2 LO (classifying types), which learners only explain.

---

## <font color='blue'>Topic 1: Your First Colab Notebook</font> `12 min`

> **CLI-037 · Level 3.** By the end, every learner has a notebook with a titled markdown cell and a code cell whose output appears underneath it.

> <font color='purple'>**Every tool so far was a box you typed a prompt into. What's different about a notebook where you write code?**</font>

### <font color='green'>Example: one code cell, one markdown cell</font>

**Predict before running: When you press Shift+Enter, which cell shows an output line?**

> <font color="red">**🎯 Instructor Note**</font> Share your screen in Colab. Click **+ Code**, type the code, press Shift+Enter. Then click **+ Text**, type the markdown, press Shift+Enter.

```python
print("Chai Adda: today's first order")
```

**Output**

```
Chai Adda: today's first order
```

```markdown
# Chai Adda Billing
This notebook works out the bill for one order.
```

#### <font color='#c2410c'>Code Explanation</font>

- **Code cell, line 1** `print()` shows whatever is inside the brackets. Text goes in quotes.
- **Markdown cell** A line starting with `#` becomes a heading. Nothing runs; it only displays as formatted text.

> <font color='green'>**Result**</font> The code cell shows an output line underneath. The markdown cell just becomes a formatted heading and a sentence. A **notebook** is built from these two kinds of cell: code that runs, and notes that explain it.

### <font color='green'>Extending it: a cell can do more than one thing</font>

```python
print("Kothrud stall")
print(240 * 3)
```

**Output**

```
Kothrud stall
720
```

> <font color='green'>**Result**</font> Lines in a cell run from top to bottom. Numbers without quotes are calculated: 240 cups a day for 3 days is 720.

> <font color='#b45309'>**Common mistake**</font> Writing a long explanation as `#` comments at the top of a code cell. Put explanations in a markdown cell above it, so the notebook reads like notes plus steps.

### <font color='green'>Student try</font> `4 min`

Create a new notebook. Add a markdown cell with a title for today's work, then a code cell that prints your name and the stall you'd like to open.

> <font color="red">**🎯 Instructor Note**</font> This checks CLI-037: a titled markdown cell, and a code cell with its output showing underneath. Solution:

```markdown
# My First Notebook
```

```python
print("Anita")
print("Dream stall: Baner")
```

**Output**

```
Anita
Dream stall: Baner
```

### <font color='purple'>Quiz 1 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** You want a note explaining why the next three cells exist, without it being run as code. Which cell do you use?

**Options:**
- A) A code cell with `print()`
- B) A markdown (text) cell
- C) A code cell with no brackets
- D) Any cell; Colab works it out

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: `print()` runs code and shows output; it isn't a note.
- **B)** Correct: a markdown cell displays formatted text and never runs.
- **C)** Wrong: plain words in a code cell cause an error when run.
- **D)** Wrong: you choose the cell type with **+ Code** or **+ Text**.

---

## <font color='blue'>Topic 2: Name It, Store It, Know Its Type</font> `18 min`

> **PY-001 · Level 3 and PY-002 · Level 2.** Every learner writes at least three clearly named variables. Learners must also be able to say whether a value is int, float, str or bool.

> <font color='purple'>**How do we make Python remember Rohan's order, so we can use it two cells later?**</font>

### <font color='green'>Example: one order in five variables</font>

**Predict before running: Will `print` show the quotes around "Rohan"?**

```python
customer_name = "Rohan"
stall = "Kothrud"
cups = 3
price_per_cup = 15.0
is_regular = True
print(customer_name, stall, cups, price_per_cup, is_regular)
```

**Output**

```
Rohan Kothrud 3 15.0 True
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1–5** `=` stores the value on the right under the name on the left. A **variable** is that name.
- **Line 1** Names use lowercase words joined by underscores (`customer_name`), called snake_case.
- **Line 6** `print` shows the values, not the quotes. Commas put a space between them.

> <font color='green'>**Result**</font> Each name says exactly what it holds. Anyone reading `price_per_cup` knows what it is; `x` or `p` would make them guess.

> <font color='#b45309'>**Common mistake**</font> Using a name Python already uses, like `print = 5` or `type = "chai"`. It works at first, then `print(...)` stops working later in the notebook. Choose your own descriptive name.

### <font color='green'>Extending it: what type did Python give each value?</font>

> <font color="red">**🎯 Instructor Note**</font> This part is PY-002, level 2. Run it yourself; learners only watch and predict.

**Predict before running: What type is `15.0`? And `True`?**

```python
print(type(customer_name))
print(type(cups))
print(type(price_per_cup))
print(type(is_regular))
```

**Output**

```
<class 'str'>
<class 'int'>
<class 'float'>
<class 'bool'>
```

```python
print(type(3), type(3.0), type("3"), type(True))
```

**Output**

```
<class 'int'> <class 'float'> <class 'str'> <class 'bool'>
```

> <font color='green'>**Result**</font> Python picks the type from how the value is written. Nobody wrote "this is a string" anywhere.

### <font color='green'>Say it in two sentences</font>

| Written as | Type | Means |
|:--|:-:|:--|
| `3` | int | A whole number |
| `3.0` | float | A number with a decimal point |
| `"3"` | str | Text, because it's in quotes |
| `True` / `False` | bool | Yes or no |

> <font color='green'>**The explanation learners should be able to give**</font> Python decides a value's type from how it is written: a whole number is an int, a number with a decimal point is a float, anything in quotes is a str, and True or False is a bool. So 3, 3.0 and "3" look alike but are three different types.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners to classify `"Baner"`, `40`, `12.5`, `False` and `"40"`. Expected: str, int, float, bool, str. The last one is the one to listen for.

### <font color='green'>Student try</font> `5 min`

Chai Adda also sells bun maska for ₹40. Store a snack name, its price, and how many a customer bought, in three well-named variables. Print the snack name and the total price.

> <font color="red">**🎯 Instructor Note**</font> This checks PY-001: at least three variables in snake_case, with descriptive names and no built-in names. Solution:

```python
snack_item = "bun maska"
snack_price = 40
snacks_bought = 2
print(snack_item, snack_price * snacks_bought)
```

**Output**

```
bun maska 80
```

### <font color='purple'>Quiz 2 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Which is the best variable name for the number of cups in an order?

**Options:**
- A) `x`
- B) `Cups Ordered`
- C) `cups_ordered`
- D) `3cups`

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: it works, but tells the reader nothing.
- **B)** Wrong: a name can't contain a space.
- **C)** Correct: lowercase words joined by an underscore, and it says what it holds.
- **D)** Wrong: a name can't start with a digit.

---

## <font color='blue'>Topic 3: When "3" Isn't 3</font> `16 min`

> **PY-003 · Level 3.** Every learner converts text to a number **before** doing maths with it, and sees what happens if they don't.

> <font color='purple'>**A customer types "3" into an order form. Python reads it as text. What happens if we multiply it?**</font>

### <font color='green'>Example: text times 2, number times 2</font>

**Predict before running: What will `"3" * 2` print?**

```python
cups_text = "3"
print(cups_text * 2)
cups_number = int(cups_text)
print(cups_number * 2)
```

**Output**

```
33
6
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** Multiplying text repeats it: `"3"` twice is `"33"`. No error, just a wrong answer.
- **Line 3** `int()` converts the text `"3"` into the whole number `3`.
- **Line 4** Now the maths is real: 3 × 2 = 6.

> <font color='green'>**Result**</font> **Type conversion** changes a value from one type to another with `int()`, `float()` or `str()`. Convert first, then calculate.

### <font color='green'>Extending it: the other conversions</font>

**Predict before running: Will `int(8.99)` give 8 or 9?**

```python
rating_text = "4.5"
rating = float(rating_text)
print(rating, type(rating))
print(int(8.99), round(8.99))
print("Bill: Rs " + str(45))
```

**Output**

```
4.5 <class 'float'>
8 9
Bill: Rs 45
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** `float()` turns decimal text into a decimal number.
- **Line 4** `int()` chops off everything after the decimal point. `round()` rounds to the nearest whole number.
- **Line 5** `str()` turns a number into text, so it can be joined to other text with `+`.

> **Brief mention (1 min).** `round()` isn't one of today's LOs. Show it only so learners don't expect `int()` to round.

> <font color='#b45309'>**Common mistake**</font> Writing `"Bill: Rs " + 45`. Python can't join text and a number with `+`, and raises a `TypeError`. Convert the number with `str()` first.

### <font color='green'>Student try</font> `5 min`

In Colab, `input()` always returns text. Write a cell that asks for the number of cups and the price per cup, then prints the bill.

```text
In Colab (interactive):
qty_text = input("How many cups? ")
price_text = input("Price per cup? ")
```

> <font color="red">**🎯 Instructor Note**</font> This checks PY-003: the conversion must happen **before** the multiplication. Learners use `input()` in Colab. The solution below fixes the two answers as text ("4" and "15") so the output is always the same. Solution:

```python
qty_text = "4"
price_text = "15"
bill = int(qty_text) * int(price_text)
print(bill, type(bill))
```

**Output**

```
60 <class 'int'>
```

> <font color="red">**🎯 Instructor Note**</font> A learner who writes `qty_text * price_text` gets a `TypeError` (text can't be multiplied by text). Let them see the error, then fix it.

### <font color='purple'>Quiz 3 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** What does `print(int(19.9))` show?

**Options:**
- A) `20`
- B) `19`
- C) `19.9`
- D) An error

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: that would be rounding; `int()` doesn't round.
- **B)** Correct: `int()` drops the decimal part.
- **C)** Wrong: `int()` always gives a whole number.
- **D)** Wrong: converting a float to an int is allowed.

---

## <font color='blue'>Topic 4: Calculate, Then Ask Yes or No</font> `22 min`

> **PY-005 and PY-007 · Level 3.** Every learner uses `//` and `%` correctly, and writes a condition that is True only for a stated range, checked at its edges.

> <font color='purple'>**A group hands Meera ₹340 for cutting chai at ₹15 a cup. How many full cups is that, and how much change?**</font>

### <font color='green'>Example: three kinds of division</font>

**Predict before running: Which line gives the number of whole cups?**

```python
order_total = 340
glass_size = 15
print(order_total / glass_size)
print(order_total // glass_size)
print(order_total % glass_size)
```

**Output**

```
22.666666666666668
22
10
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** `/` is ordinary division and always gives a float.
- **Line 4** `//` (floor division) keeps only the whole part: 22 full cups.
- **Line 5** `%` (modulo) gives the remainder: ₹10 change.

> <font color='green'>**Result**</font> `/` answers "exactly how much?", `//` answers "how many whole ones?", and `%` answers "what's left over?".

> **Brief mention (1 min).** With negative numbers, `//` rounds **down**, so `-7 // 2` is `-4`, and `-7 % 3` is `2`. Show it once if a learner asks; don't spend longer.

```python
print(7 // 2, -7 // 2, -7 % 3)
```

**Output**

```
3 -4 2
```

### <font color='green'>Extending it: turn a condition into True or False</font>

> <font color='purple'>**Regulars who spend ₹300 or more get a free bun maska. Does Rohan get one?**</font>

**Predict before running: Rohan spent ₹340 and is a regular. True or False?**

```python
bill_amount = 340
is_regular = True
free_bun = (bill_amount >= 300) and is_regular
print(free_bun)
print(bill_amount == 300, bill_amount != 300)
print((bill_amount >= 500) or is_regular, not is_regular)
```

**Output**

```
True
False True
True False
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** `>=` compares two values. `and` is True only when both sides are True.
- **Line 5** `==` asks "equal?" and `!=` asks "not equal?". A single `=` would store a value instead.
- **Line 6** `or` is True when at least one side is True; `not` flips True and False.

> <font color='green'>**Result**</font> A **boolean expression** turns a question into True or False. That True or False is what Topic 5 uses to choose a branch.

### <font color='green'>Extending it: check the edges</font>

**Predict before running: Morning rush is from 7 am up to, but not including, 11 am. Is 11 in the rush?**

```python
for hour in [6, 7, 10, 11, 12]:
    is_morning_rush = (hour >= 7) and (hour < 11)
    print(hour, is_morning_rush)
```

**Output**

```
6 False
7 True
10 True
11 False
12 False
```

> <font color="red">**🎯 Instructor Note**</font> The `for` line just tests five hours in one go. Loops are next session; tell learners to read the indented line as "do this for each hour".

> <font color='green'>**Result**</font> Testing the values right at the edges (7 and 11) shows whether you need `>=` or `>`. Errors in conditions almost always sit at the boundary.

> <font color='#b45309'>**Common mistake**</font> Writing `if bill_amount = 300:`. A single `=` stores a value, so Python raises a `SyntaxError`. Use `==` to compare.

### <font color='green'>Student try</font> `7 min`

1. A day's sales are ₹3,400 from 240 cups. One loyalty point is earned for every full ₹100. Calculate the points, and the average price per cup.
2. Bulk-order pricing applies to bills of ₹200 or more but under ₹1,000. Write the condition, and test it with 199, 200, 999 and 1000.

> <font color="red">**🎯 Instructor Note**</font> Part 1 checks PY-005 (`//` for whole points, not `/`). Part 2 checks PY-007: True only inside the range, with both edges right. Solution:

```python
day_total = 3400
cups_sold = 240
loyalty_points = day_total // 100
print(loyalty_points)
print(day_total / cups_sold, round(day_total / cups_sold, 2))
```

**Output**

```
34
14.166666666666666 14.17
```

```python
for amount in [199, 200, 999, 1000]:
    print(amount, amount >= 200 and amount < 1000)
```

**Output**

```
199 False
200 True
999 True
1000 False
```

> <font color="red">**🎯 Instructor Note**</font> The average price per cup is below ₹15 because some cups were sold at a discount. If a learner's condition gives True for 1000, they used `<=`; ask them to reread "under ₹1,000".

### <font color='purple'>Quiz 4 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** What does `print(340 % 15)` show?

**Options:**
- A) `22`
- B) `22.67`
- C) `10`
- D) `0`

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: 22 is `340 // 15`, the whole number of cups.
- **B)** Wrong: that's `340 / 15`, rounded.
- **C)** Correct: 22 cups cost ₹330, leaving ₹10 over.
- **D)** Wrong: 0 would mean 15 divides 340 exactly.

---

## <font color='blue'>Topic 5: One Rule, the Right Branch</font> `24 min`

> **PY-011 · Level 3.** Every learner implements a rule written in plain English with `if / elif / else`, and proves it at the boundary values.

> <font color='purple'>**A boolean tells us True or False. How does the program *do* something different for each?**</font>

### <font color='green'>Example: Meera's discount rule in code</font>

**Predict before running: Rohan's order is ₹340. Which line sets his discount?**

```python
order_total = 340
if order_total >= 500:
    discount = 50
elif order_total >= 300:
    discount = 20
else:
    discount = 0
print(discount, order_total - discount)
```

**Output**

```
20 320
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2** `if` checks the first condition: is 340 at least 500? False, so line 3 is skipped.
- **Line 4** `elif` ("else if") checks the next one: is 340 at least 300? True, so line 5 runs.
- **Line 6–7** `else` runs only if nothing above was True. Here it is skipped.
- **Line 3, 5, 7** The 4-space indent marks which line belongs to which branch.

> <font color='green'>**Result**</font> Python checks conditions top to bottom and runs **only the first** branch that is True. Rohan gets ₹20 off and pays ₹320.

### <font color='green'>Extending it: test the boundaries</font>

**Predict before running: What do ₹299, ₹300, ₹499 and ₹500 each get?**

```python
for order_total in [299, 300, 499, 500]:
    if order_total >= 500:
        discount = 50
    elif order_total >= 300:
        discount = 20
    else:
        discount = 0
    print(order_total, discount)
```

**Output**

```
299 0
300 20
499 20
500 50
```

> <font color='green'>**Result**</font> Every boundary lands in the right band: ₹300 gets ₹20 and ₹500 gets ₹50. This is how you prove a rule works.

### <font color='green'>Extending it: the wrong order</font>

**Predict before running: The same rule with the ₹300 check first. What does a ₹520 order get?**

```python
order_total = 520
if order_total >= 300:
    discount = 20
elif order_total >= 500:
    discount = 50
else:
    discount = 0
print(discount)
```

**Output**

```
20
```

> <font color='green'>**Result**</font> ₹520 is at least ₹300, so Python stops at the first branch and never reaches the ₹50 one. No error is shown, just the wrong discount.

> <font color='#b45309'>**Common mistake**</font> Ordering `elif` conditions from lowest threshold to highest. With `>=` rules, always check the **highest** threshold first.

### <font color='green'>Student try</font> `8 min`

Kalyani Tech Park pays a delivery fee by order size: 50 cups or more is free, 10 to 49 cups costs ₹30, and fewer than 10 cups costs ₹60. Write it with `if / elif / else`, and test it with 9, 10, 49, 50 and 51 cups.

> <font color="red">**🎯 Instructor Note**</font> This checks PY-011: the prose rule must be implemented correctly at every boundary value. Solution:

```python
for cups_ordered in [9, 10, 49, 50, 51]:
    if cups_ordered >= 50:
        delivery_fee = 0
    elif cups_ordered >= 10:
        delivery_fee = 30
    else:
        delivery_fee = 60
    print(cups_ordered, delivery_fee)
```

**Output**

```
9 60
10 30
49 30
50 0
51 0
```

> <font color="red">**🎯 Instructor Note**</font> Learners may test one value at a time instead of using the `for` line. That's fine; check that 10 and 50 are both right. If 50 gives ₹30, they wrote `> 50` instead of `>= 50`.

### <font color='purple'>Quiz 5 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** A grading rule is written as `if score >= 60: grade = "C"`, then `elif score >= 90: grade = "A"`, then `elif score >= 75: grade = "B"`. What grade does a score of 95 get?

**Options:**
- A) A
- B) B
- C) C
- D) An error

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: the `>= 90` branch is never reached.
- **B)** Wrong: the `>= 75` branch is never reached either.
- **C)** Correct: `95 >= 60` is checked first and is True, so Python stops there.
- **D)** Wrong: the code runs; it just gives the wrong answer.

---

## <font color='blue'>Closing: Outcome & Summary</font> `12 min`

Back to the problem: can we write Meera's discount rule once, so a ₹500 order always gets the same discount? We answer it using each topic once.

> <font color='purple'>**1. Where does the rule live? (Topic 1)**</font>

In a Colab notebook: a markdown cell explaining the rule, and a code cell that runs it.

> <font color='purple'>**2. What does the program need to know about each order? (Topics 2 and 3)**</font>

The customer, the total and whether they're a regular, stored in named variables. Any value typed in as text is converted with `int()` before the maths.

> <font color='purple'>**3. How does it decide? (Topics 4 and 5)**</font>

```python
orders = [("Rohan", 340, True), ("Priya", 180, False), ("Kabir", 560, False)]
for name, total, regular in orders:
    if total >= 500:
        discount = 50
    elif total >= 300:
        discount = 20
    else:
        discount = 0
    free_bun = total >= 300 and regular
    print(name, total, discount, total - discount, free_bun)
```

**Output**

```
Rohan 340 20 320 True
Priya 180 0 180 False
Kabir 560 50 510 False
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** Three orders, each with a name, a total and whether the customer is a regular.
- **Line 2** Runs the same rule for each order. (Loops are next session.)
- **Line 3–8** The discount rule from Topic 5, highest threshold first.
- **Line 9** The free-bun condition from Topic 4.

### <font color='green'>Outcome</font>

| Order | Total (₹) | Discount (₹) | Pays (₹) | Free bun maska? |
|:--|:-:|:-:|:-:|:-:|
| Rohan (regular) | 340 | 20 | 320 | Yes |
| Priya | 180 | 0 | 180 | No |
| Kabir | 560 | 50 | 510 | No (not a regular) |
| Any order of exactly ₹500 | 500 | **50** | 450 | Only if a regular |

> <font color='green'>**Therefore,**</font> yes. Written once with the highest threshold first and tested at ₹299, ₹300, ₹499 and ₹500, the rule gives the same discount every time, whoever is at the counter. A ₹500 order always gets ₹50 off.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll next to the Outcome table: the right answer was ₹50. Ask anyone who chose ₹20 what wording in the rule decided it ("₹500 **or more**").

### <font color='green'>Summary</font>

| Learning objective | Level | Takeaway |
|:--|:-:|:--|
| Notebook cells (CLI-037) | 3 | Code cells run and show output; markdown cells only display notes |
| Named variables (PY-001) | 3 | `=` stores a value; use descriptive snake_case names, never built-in names |
| Classify a value (PY-002) | 2 | `3` int, `3.0` float, `"3"` str, `True` bool: the way it's written decides the type |
| Type conversion (PY-003) | 3 | `int()`, `float()`, `str()` before the maths; `int()` drops decimals |
| Arithmetic operators (PY-005) | 3 | `/` exact, `//` whole part, `%` remainder |
| Boolean expressions (PY-007) | 3 | `==` compares, `=` stores; test the condition at its edges |
| if / elif / else (PY-011) | 3 | Only the first True branch runs, so check the highest threshold first |
| **Practical value** | | A business rule written once and tested at its boundaries gives the same answer every time |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
