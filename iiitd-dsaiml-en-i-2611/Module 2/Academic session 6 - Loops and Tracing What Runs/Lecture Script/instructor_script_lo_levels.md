# <font color='#1d4ed8'>Lecture Script: Loops and Tracing What Runs</font>

---

## <font color='blue'>Topics and LO Levels</font>

> <font color="red">**🎯 Instructor Note**</font> The level of each LO comes from the LO bank. **Level 3 (Apply)**: learners write and run the code themselves today. **Level 2 (Understand)**: learners predict or trace; no coding task. **Level 1 (Remember)**: you show it and check it with one line in the room.

| Topic | LO_ID | Learning objective | Level | Type |
|:-:|:--|:--|:-:|:-:|
| 1 | PY-013 | Write a for loop that iterates over a sequence | 3 | Apply |
| 2 | PY-012 | Predict which branch of a conditional executes for a given input | 2 | Understand |
| 2 | PY-018 | Trace the value of a variable through successive loop iterations | 2 | Understand |
| 3 | PY-014 | Write a while loop that terminates on a stated condition | 3 | Apply |
| 4 | PY-016 | Apply break and continue to exit or skip iterations in a loop | 3 | Apply |
| 5 | PY-028 | Identify the condition in a loop that prevents it from terminating | 1 | Remember |

Not today's LOs, so mention only briefly: `is None`, unpacking two values in a `for` line, and lists in depth (Session 4.2).

---

## <font color='blue'>Agenda</font>

The lecture runs as five topics. Each topic ends with an **optional** quiz, which is not counted in the planned minutes; use it if time allows. The content below is planned for 104 minutes (about 87%). The remaining 16 minutes are buffer time, so planned content plus buffer makes the full 120 minutes.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Do it for every order | Write a for loop that iterates over a sequence | 24 |
| 2 | Predict and trace before you run | Predict which branch of a conditional executes for a given input<br>Trace the value of a variable through successive loop iterations | 14 |
| 3 | Keep going until… | Write a while loop that terminates on a stated condition | 22 |
| 4 | Stop early, skip the bad ones | Apply break and continue to exit or skip iterations in a loop | 24 |
| 5 | The loop that never ends | Identify the condition in a loop that prevents it from terminating | 8 |
| — | Closing: Outcome & Summary | | 12 |
| | **Planned content** | | **104** |
| — | Buffer: edge cases and doubts, picked by the IM | | 16 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: Topics 2 and 5 are short on purpose, because learners only predict, trace or spot the problem. Topics 1, 3 and 4 are level 3 and each has a timed student try in Colab. The 16-minute buffer has no set content. Use it for edge cases and doubts you choose, as they come up during the session. If it isn't needed, finish with open doubts.

---

## <font color='blue'>Scenario</font>

Last session, Meera's Colab notebook handled **one** Chai Adda order at a time. But each stall takes hundreds of orders a day, and the evening cashier's notes have mistakes in them.

| Today | Goal |
|:--|:--|
| One order per cell; copying the same code for every order | One loop that handles every order, stops when it finds what it needs, and skips bad entries |

> <font color="red">**🎯 Instructor Note**</font> Learners know variables, conversion, operators and `if / elif / else` from Session 3.1. The discount rule (₹500+ gets ₹50 off, ₹300+ gets ₹20 off) and the free-bun rule (₹300+) come back today. A cutting chai is ₹15. All data is invented.

---

## <font color='blue'>Problem Statement</font>

The evening cashier at the Kothrud stall wrote down the cups in each of 8 orders: 3, 2, 0, 6, 4, −1, 8, 5. Two of those are obviously mistakes.

> <font color='purple'>**How many cups were really sold, and which order was the first one big enough for bulk pricing (over ₹100)?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "Ignoring the two mistakes, how many cups were sold?" Give learners 30 seconds to answer in chat. Reveal in the Closing (28 cups).

---

## <font color='blue'>What We Will Use</font>

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | `for x in list`, `range()`, a running total | Runs the same lines once for each item |
| 2 | Pen and paper, a trace table | Say what will happen before Python does |
| 3 | `while condition:` | Repeats until a condition stops being True |
| 4 | `break`, `continue` | Stop the loop early, or skip one item and carry on |
| 5 | A loop whose condition never changes | Spot the loop that would run forever |

> <font color='#b45309'>**Watch out for**</font>
> - The indented lines under `for` or `while` are the loop body. Anything not indented runs once, after the loop.
> - `range(1, 4)` gives 1, 2 and 3. It stops **before** the second number.
> - A running total must start at 0 **before** the loop, not inside it.
> - A `while` loop must change something its condition depends on, or it never stops.
> - `break` leaves the whole loop; `continue` only skips the rest of this one pass.

---

## <font color='blue'>How: Walking Through the Cashier's Notes</font>

```mermaid
flowchart LR
    A["Topic 1<br>for loops"] --> B["Topic 2<br>Predict and trace"]
    B --> C["Topic 3<br>while loops"]
    C --> D["Topic 4<br>break and continue"]
    D --> E["Topic 5<br>Infinite loop"]
    E --> F["Closing<br>How many cups, really?"]
    style A fill:#dcfce7,stroke:#16a34a
    style B fill:#fef3c7,stroke:#d97706
    style C fill:#dcfce7,stroke:#16a34a
    style D fill:#dcfce7,stroke:#16a34a
    style E fill:#f3f4f6,stroke:#6b7280
    style F fill:#fee2e2,stroke:#dc2626
```

> <font color="red">**🎯 Instructor Note**</font> Green boxes are level 3 topics, where learners write the loop themselves. The amber box is level 2 (predict and trace). The grey box is level 1 (spot it).

---

## <font color='blue'>Topic 1: Do It for Every Order</font> `24 min`

> **PY-013 · Level 3.** By the end, every learner has written a `for` loop that processes each item in a list and uses the loop variable correctly.

> <font color='purple'>**Last session, one order meant one cell. The morning has five batches of cups. Do we write five cells?**</font>

### <font color='green'>Example: one loop, five batches</font>

**Predict before running: How many lines will this print?**

```python
morning_cups = [42, 38, 55, 61, 47]
for cups in morning_cups:
    print(cups, "cups, Rs", cups * 15)
```

**Output**

```
42 cups, Rs 630
38 cups, Rs 570
55 cups, Rs 825
61 cups, Rs 915
47 cups, Rs 705
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** A **list** holds several values in square brackets, in order.
- **Line 2** `for cups in morning_cups:` takes each value in turn and calls it `cups`. The colon starts the loop body.
- **Line 3** The indented line runs once for each value. On the first pass `cups` is 42, then 38, and so on.

> <font color='green'>**Result**</font> A **for loop** runs the same lines once for each item in a sequence. Five values, five lines, one piece of code.

### <font color='green'>Extending it: ranges and strings are sequences too</font>

```python
for stall_no in range(1, 4):
    print("Stall", stall_no)
for letter in "CHAI":
    print(letter)
```

**Output**

```
Stall 1
Stall 2
Stall 3
C
H
A
I
```

> <font color='green'>**Result**</font> `range(1, 4)` gives 1, 2 and 3; it stops before 4. A string is a sequence of letters, so a loop visits each one.

### <font color='green'>Extending it: a running total</font>

**Predict before running: What is the morning's total?**

```python
total_cups = 0
for cups in morning_cups:
    total_cups = total_cups + cups
print(total_cups)
```

**Output**

```
243
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** The total starts at 0, **before** the loop.
- **Line 3** Each pass adds this batch to the total so far.
- **Line 4** Not indented, so it prints once, after the loop has finished.

> <font color='#b45309'>**Common mistake**</font> Putting `total_cups = 0` inside the loop. It resets on every pass, and the "total" ends up being just the last batch, 47.

### <font color='green'>Student try</font> `8 min`

Here are six order totals from the Baner stall: 120, 340, 75, 560, 210 and 610. Write a `for` loop that prints each total with "free bun" if it is ₹300 or more, or "no bun" otherwise. After the loop, print how many orders got a free bun.

> <font color="red">**🎯 Instructor Note**</font> This checks PY-013: the loop processes each item in the list and uses the loop variable, not a hard-coded number. Solution:

```python
order_totals = [120, 340, 75, 560, 210, 610]
big_orders = 0
for total in order_totals:
    if total >= 300:
        print(total, "free bun")
        big_orders = big_orders + 1
    else:
        print(total, "no bun")
print("Orders of Rs 300 or more:", big_orders)
```

**Output**

```
120 no bun
340 free bun
75 no bun
560 free bun
210 no bun
610 free bun
Orders of Rs 300 or more: 3
```

> <font color="red">**🎯 Instructor Note**</font> Check the indentation: the `if / else` sits inside the loop (4 spaces), and its own lines sit inside that (8 spaces). The final `print` has no indent.

### <font color='purple'>Quiz 1 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** What does `for n in range(2, 5): print(n)` print?

**Options:**
- A) 2 3 4 5
- B) 2 3 4
- C) 3 4 5
- D) 0 1 2 3 4

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: `range` stops **before** its second number, so 5 isn't included.
- **B)** Correct: it starts at 2 and stops before 5.
- **C)** Wrong: it starts at the first number, 2.
- **D)** Wrong: that would be `range(5)`.

---

## <font color='blue'>Topic 2: Predict and Trace Before You Run</font> `14 min`

> **PY-012 and PY-018 · Level 2.** Learners must be able to say, before running, which branch an input takes and what a variable holds after each pass of a loop. They don't write new code here.

> <font color='purple'>**If you can't say what a loop will do before you run it, how will you spot it doing the wrong thing?**</font>

### <font color='green'>Example: which branch?</font>

**Predict before running: What discount do ₹299, ₹300 and ₹560 get?**

> <font color="red">**🎯 Instructor Note**</font> Put the code on screen and collect a prediction for each input in chat. Then run it yourself; learners only watch.

```python
for order_total in [299, 300, 560]:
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
560 50
```

> <font color='green'>**Result**</font> ₹299 fails both checks and falls to `else`. ₹300 fails the first check and stops at the `elif`. ₹560 stops at the very first check.

### <font color='green'>Extending it: trace a running total</font>

**Predict before running: What is `running_total` after the 2nd pass? After the 4th?**

```python
running_total = 0
for cups in morning_cups:
    running_total = running_total + cups
    print(cups, running_total)
```

**Output**

```
42 42
38 80
55 135
61 196
47 243
```

### <font color='green'>Say it in two sentences</font>

| Pass | `cups` | `running_total` before | `running_total` after |
|:-:|:-:|:-:|:-:|
| 1 | 42 | 0 | 42 |
| 2 | 38 | 42 | 80 |
| 3 | 55 | 80 | 135 |
| 4 | 61 | 135 | 196 |

> <font color='green'>**The explanation learners should be able to give**</font> Python checks the conditions from the top and runs the first branch that is True, so I can say which branch an input takes by checking each condition in order. In a loop, I trace by writing down what each variable holds after every pass, starting from its value before the loop.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners to trace `stock = 20`, then `for sold in [6, 5, 4, 3]: stock = stock - sold`. They say the value after each pass. Expected: 14, 9, 5, 2.

### <font color='purple'>Quiz 2 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** `total = 10`, then `for x in [1, 2, 3]: total = total + x`. What is `total` after the second pass?

**Options:**
- A) 3
- B) 11
- C) 13
- D) 16

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: that ignores the starting value of 10.
- **B)** Wrong: that's after the first pass only (10 + 1).
- **C)** Correct: 10 + 1 = 11, then 11 + 2 = 13.
- **D)** Wrong: that's after all three passes.

---

## <font color='blue'>Topic 3: Keep Going Until…</font> `22 min`

> **PY-014 · Level 3.** Every learner writes a `while` loop with a stated stopping condition, and shows that it actually stops.

> <font color='purple'>**Meera doesn't know in advance how many batches of chai her milk will make. A `for` loop needs a list. What do we use instead?**</font>

### <font color='green'>Example: batches until the milk runs out</font>

**Predict before running: 10 litres of milk, 1.5 litres per batch. How many full batches?**

```python
milk_litres = 10.0
batches = 0
while milk_litres >= 1.5:
    milk_litres = milk_litres - 1.5
    batches = batches + 1
print(batches, milk_litres)
```

**Output**

```
6 1.0
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** `while` checks the condition **before** every pass. While it's True, the body runs again.
- **Line 4** Each pass uses 1.5 litres, so the condition moves towards False.
- **Line 5** Counts the batches made.
- **Line 6** Runs once, after the condition becomes False (1.0 litre is less than 1.5).

> <font color='green'>**Result**</font> A **while loop** repeats as long as its condition is True. Meera gets 6 batches, with 1 litre left over.

### <font color='green'>Extending it: a savings target</font>

**Predict before running: Saving ₹8,000 a month, how many months to reach ₹50,000 for a new chai urn?**

```python
savings = 0
months = 0
while savings < 50000:
    savings = savings + 8000
    months = months + 1
print(months, savings)
```

**Output**

```
7 56000
```

> <font color='green'>**Result**</font> After 6 months she has ₹48,000, still under the target, so the loop runs a 7th time. Use `while` when you know the stopping condition but not the number of passes.

> <font color='#b45309'>**Common mistake**</font> Forgetting the line that changes the condition's variable (here, `savings = savings + 8000`). The condition never becomes False. Topic 5 looks at exactly this.

### <font color='green'>Student try</font> `7 min`

A chai urn holds 40 cups. Each office customer takes 3 cups. Write a `while` loop that serves customers until there aren't 3 cups left. Print how many customers were served and how many cups are left over.

> <font color="red">**🎯 Instructor Note**</font> This checks PY-014: the loop must stop on the stated condition (fewer than 3 cups left), and the variable in the condition must change on every pass. Solution:

```python
cups_left = 40
customers = 0
while cups_left >= 3:
    cups_left = cups_left - 3
    customers = customers + 1
print(customers, cups_left)
```

**Output**

```
13 1
```

> <font color="red">**🎯 Instructor Note**</font> A learner who writes `while cups_left > 0:` serves a 14th customer with only 1 cup, ending at −2. Ask: "What did the rule say had to be true before serving?"

### <font color='purple'>Quiz 3 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** When does a `while` loop check its condition?

**Options:**
- A) Only once, before the first pass
- B) Before every pass
- C) Only after the last pass
- D) In the middle of each pass

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: that would make it run either once or not at all.
- **B)** Correct: it checks before each pass and stops the moment the condition is False.
- **C)** Wrong: it checks first; a False condition at the start means the body never runs.
- **D)** Wrong: the check happens at the top of the loop.

---

## <font color='blue'>Topic 4: Stop Early, Skip the Bad Ones</font> `24 min`

> **PY-016 · Level 3.** Every learner uses `break` to stop a search at the first match, and `continue` to skip invalid items in a filter loop.

> <font color='purple'>**Meera only needs the *first* order over ₹500. Why check the rest?**</font>

### <font color='green'>Example: break at the first match</font>

**Predict before running: Which totals get checked before the loop stops?**

```python
order_totals = [120, 340, 75, 560, 210, 610]
for total in order_totals:
    if total > 500:
        print("First big order:", total)
        break
    print("checked", total)
```

**Output**

```
checked 120
checked 340
checked 75
First big order: 560
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** The Baner totals from Topic 1's student try.
- **Line 3–5** When a total is over 500, print it and `break`: leave the loop immediately.
- **Line 6** Runs only for totals that didn't trigger the `break`.

> <font color='green'>**Result**</font> `break` ends the whole loop. 610 is never checked, because the search already found its answer at 560.

### <font color='green'>Extending it: continue past bad entries</font>

**Predict before running: The cashier wrote 3, −2, 5, 0 and 4 cups. How many valid cups?**

```python
cups_entered = [3, -2, 5, 0, 4]
valid_cups = 0
for cups in cups_entered:
    if cups <= 0:
        print("skipping", cups)
        continue
    valid_cups = valid_cups + cups
print("Valid cups:", valid_cups)
```

**Output**

```
skipping -2
skipping 0
Valid cups: 12
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 4–6** A count of 0 or below is a mistake: print it, then `continue`, which jumps straight to the next item.
- **Line 7** Only reached for valid counts.

> <font color='green'>**Result**</font> `continue` skips the rest of **this** pass and moves on to the next item. The loop itself keeps going.

> <font color='#b45309'>**Common mistake**</font> Using `break` where `continue` was meant. The loop would stop at −2 and never add the 5 and the 4.

### <font color='green'>Student try</font> `8 min`

1. Each stall's stock of tea packets is listed below. Find the **first** stall with fewer than 5 packets, print it, and stop.
2. Hourly sales for the day are listed below; `None` means the cashier forgot to record that hour. Add up the recorded hours, skipping the missing ones.

```text
stall_stock = [("Kothrud", 18), ("Baner", 4), ("Aundh", 2), ("Kalyani", 30)]
hourly_sales = [450, None, 620, 380, None, 710]
```

> <font color="red">**🎯 Instructor Note**</font> This checks PY-016: a search loop that stops at the first match, and a filter loop that skips invalid rows. Give learners the two lists. `for stall, packets in stall_stock:` and `is None` are new; show them as brief mentions while learners start. Solution:

```python
stall_stock = [("Kothrud", 18), ("Baner", 4), ("Aundh", 2), ("Kalyani", 30)]
for stall, packets in stall_stock:
    if packets < 5:
        print("Restock first:", stall, packets)
        break
```

**Output**

```
Restock first: Baner 4
```

```python
hourly_sales = [450, None, 620, 380, None, 710]
day_sales = 0
for sale in hourly_sales:
    if sale is None:
        continue
    day_sales = day_sales + sale
print(day_sales)
```

**Output**

```
2160
```

> <font color="red">**🎯 Instructor Note**</font> Aundh (2 packets) is lower than Baner, but Baner comes first, and the task asked for the first. That's exactly what `break` gives you.

### <font color='purple'>Quiz 4 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** What is the difference between `break` and `continue`?

**Options:**
- A) They do the same thing
- B) `break` leaves the loop; `continue` skips to the next item
- C) `continue` leaves the loop; `break` skips to the next item
- D) `break` restarts the loop from the first item

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: one ends the loop, the other keeps it going.
- **B)** Correct: `break` stops the whole loop; `continue` skips the rest of this pass only.
- **C)** Wrong: this is the other way round.
- **D)** Wrong: nothing restarts the loop.

---

## <font color='blue'>Topic 5: The Loop That Never Ends</font> `8 min`

> **PY-028 · Level 1.** Learners must be able to point to the loop that never stops, and name the condition that never becomes False.

> <font color='purple'>**What happens if a `while` condition can never become False?**</font>

### <font color='green'>Example: which of these never stops?</font>

> <font color="red">**🎯 Instructor Note**</font> **Don't run these.** Show them on screen and ask the room which one never ends. If a learner runs an infinite loop in Colab, click the stop (■) button beside the cell.

```text
Loop A                      Loop B                      Loop C
cups_left = 40              cups_left = 40              cups_left = 40
while cups_left >= 3:       while cups_left >= 3:       while cups_left >= 3:
    cups_left = cups_left - 3   print(cups_left)            cups_left = cups_left - 3
                                                        print("done")
```

> <font color='green'>**Result**</font> Loop B never stops. Its condition is `cups_left >= 3`, but nothing in its body changes `cups_left`, so it stays 40 and the condition stays True forever. Loops A and C both subtract 3 each pass, so they stop.

> <font color="red">**🎯 Instructor Note**</font> One-line check: "In Loop B, which condition never becomes False, and why?" Expected: `cups_left >= 3`, because `cups_left` never changes inside the loop.

### <font color='purple'>Quiz 5 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** `count = 0`, then `while count < 5: print(count)`. Why does it never stop?

**Options:**
- A) `print` is not allowed inside a loop
- B) `count` never changes, so `count < 5` is always True
- C) 5 is too big a number
- D) It does stop after 5 passes

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: `print` works fine inside loops.
- **B)** Correct: nothing increases `count`, so the condition never becomes False.
- **C)** Wrong: the size of the number isn't the problem.
- **D)** Wrong: without `count = count + 1`, there is no fifth pass that ends it.

---

## <font color='blue'>Closing: Outcome & Summary</font> `12 min`

Back to the problem: from the cashier's 8 orders (3, 2, 0, 6, 4, −1, 8, 5 cups), how many cups were really sold, and which was the first order over ₹100? We answer it using each topic once.

> <font color='purple'>**1. How do we look at all 8 orders without 8 cells? (Topic 1)**</font>

A `for` loop over the list.

> <font color='purple'>**2. How do we ignore the 0 and the −1? (Topic 4)**</font>

`continue` past any count of 0 or below.

> <font color='purple'>**3. How do we find the first big order, and be sure the answer is right? (Topics 2, 4 and 5)**</font>

Check each valid order and keep only the first one over ₹100. Trace the total on paper first, and make sure the loop has a natural end: a `for` loop over a list always does.

```python
day_orders = [3, 2, 0, 6, 4, -1, 8, 5]
prices = 15
total_cups = 0
first_big = None
for cups in day_orders:
    if cups <= 0:
        continue
    total_cups = total_cups + cups
    if first_big is None and cups * prices > 100:
        first_big = cups
print(total_cups, total_cups * prices, first_big)
```

**Output**

```
28 420 8
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 6–7** Skips the two mistaken entries.
- **Line 8** Running total of valid cups.
- **Line 9–10** Saves the first order worth over ₹100, and only the first: once `first_big` is set, it is no longer `None`.
- **Line 11** Total cups, takings at ₹15 a cup, and the first big order.

### <font color='green'>Outcome</font>

| Question | Answer |
|:--|:-:|
| Valid orders | 6 of 8 |
| Cups really sold | 28 |
| Takings at ₹15 a cup | ₹420 |
| First order over ₹100 | 8 cups (₹120) |

> <font color='green'>**Therefore,**</font> the Kothrud stall sold 28 cups (₹420) in its evening orders, not the 27 you'd get by adding every number, mistakes and all. The first order big enough for bulk pricing was the 8-cup order. One loop with `continue` handles 8 orders or 800 the same way.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll next to the Outcome table: the answer was 28. Learners who said 27 added the −1 and the 0; that's the mistake `continue` fixes.

### <font color='green'>Summary</font>

| Learning objective | Level | Takeaway |
|:--|:-:|:--|
| for loop (PY-013) | 3 | `for item in sequence:` runs the indented body once per item; start totals at 0 before the loop |
| Predict a branch (PY-012) | 2 | Check the conditions top-down; the first True one is the branch that runs |
| Trace a loop (PY-018) | 2 | Write each variable's value after every pass, starting from its value before the loop |
| while loop (PY-014) | 3 | `while condition:` repeats until it's False, so the body must move the condition towards False |
| break and continue (PY-016) | 3 | `break` stops the search at the first match; `continue` skips a bad item and carries on |
| Infinite loop (PY-028) | 1 | If nothing in the body changes the condition's variable, the loop never ends |
| **Practical value** | | One loop handles every order, stops when it has its answer, and ignores bad data, however long the list |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
