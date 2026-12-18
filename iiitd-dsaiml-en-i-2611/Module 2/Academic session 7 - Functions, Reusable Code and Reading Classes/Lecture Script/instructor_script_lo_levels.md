# <font color='#1d4ed8'>Lecture Script: Functions for Reusable Code and Reading Classes</font>

---

## <font color='blue'>Topics and LO Levels</font>

> <font color="red">**🎯 Instructor Note**</font> The level of each LO comes from the LO bank. **Level 3 (Apply)**: learners write and run the code themselves today. **Level 2 (Understand)**: learners explain it; no coding task.

| Topic | LO_ID | Learning objective | Level | Type |
|:-:|:--|:--|:-:|:-:|
| 1 | PY-019 | Write a function that takes arguments and returns a computed value | 3 | Apply |
| 2 | PY-020 | Call a function using positional and keyword arguments | 3 | Apply |
| 3 | PY-021 | Write a function with default parameter values | 3 | Apply |
| 4 | PY-022 | Explain why a variable defined inside a function is not visible outside it | 2 | Understand |
| 5 | PYOOP-002 | Explain the difference between a class definition and an instance created from it | 2 | Understand |

Not today's LOs, so mention only briefly: writing your own classes, `global`, and `*args` / `**kwargs`.

---

## <font color='blue'>Agenda</font>

The lecture runs as five topics. Each topic ends with an **optional** quiz, which is not counted in the planned minutes; use it if time allows. The content below is planned for 104 minutes (about 87%). The remaining 16 minutes are buffer time, so planned content plus buffer makes the full 120 minutes.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Write the rule once: `def` and `return` | Write a function that takes arguments and returns a computed value | 26 |
| 2 | Call it by position or by name | Call a function using positional and keyword arguments | 20 |
| 3 | Sensible defaults | Write a function with default parameter values | 22 |
| 4 | What stays inside a function | Explain why a variable defined inside a function is not visible outside it | 12 |
| 5 | Reading a class: the plan and the copies | Explain the difference between a class definition and an instance created from it | 12 |
| — | Closing: Outcome & Summary | | 12 |
| | **Planned content** | | **104** |
| — | Buffer: edge cases and doubts, picked by the IM | | 16 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: Topics 4 and 5 are short on purpose, because learners only need to explain scope and read a class, not write one. Topics 1 to 3 are level 3 and each has a timed student try in Colab. The 16-minute buffer has no set content. Use it for edge cases and doubts you choose, as they come up during the session. If it isn't needed, finish with open doubts.

---

## <font color='blue'>Scenario</font>

Meera's Chai Adda notebook now has the discount rule (Session 3.1) and loops over orders (Session 3.2). But the same bill, discount and delivery-fee lines are copied into six different cells.

| Today | Goal |
|:--|:--|
| The same rule pasted in six places; one change means six edits | Each rule written once as a function, called by name wherever it's needed |

> <font color="red">**🎯 Instructor Note**</font> Learners know variables, `if / elif / else` and loops. Rules reused from earlier sessions: discount (₹500+ gets ₹50 off, ₹300+ gets ₹20 off) and delivery fee (50+ cups free, 10 to 49 cups ₹30, under 10 cups ₹60). A cutting chai is ₹15. All data is invented.

---

## <font color='blue'>Problem Statement</font>

Last week Meera changed the discount rule. She updated it in five of the six cells and missed one, so the Kalyani Tech Park invoice went out with the old discount.

> <font color='purple'>**How do we write each rule in exactly one place, so a change is made once and used everywhere?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "Final bill for Kalyani Tech Park's 400-cup order, after the discount, with free delivery: what do you expect?" Give learners 30 seconds to answer in chat. Reveal in the Closing (₹5,950).

---

## <font color='blue'>What We Will Use</font>

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | `def`, parameters, `return` | Package a calculation under a name and hand back its result |
| 2 | Positional and keyword arguments | Pass values by order, or by name in any order |
| 3 | `parameter=default` | Make an argument optional |
| 4 | A variable inside a function, `NameError` | What a function keeps to itself |
| 5 | `class`, `__init__`, `self`, an instance | Read a class as a plan and its objects as copies made from it |

> <font color='#b45309'>**Watch out for**</font>
> - `print` inside a function only shows a value. `return` hands it back so you can use it.
> - A function does nothing until it is **called** with brackets: `order_bill(4, 15)`.
> - Positional arguments are matched by order, so a swap gives a wrong answer with no error.
> - Parameters with defaults must come **after** those without.
> - Variables created inside a function disappear when it finishes.

---

## <font color='blue'>How: Walking Through Meera's Billing Rules</font>

```mermaid
flowchart LR
    A["Topic 1<br>def and return"] --> B["Topic 2<br>Positional and keyword"]
    B --> C["Topic 3<br>Default values"]
    C --> D["Topic 4<br>Variable scope"]
    D --> E["Topic 5<br>Reading a class"]
    E --> F["Closing<br>Change once, used everywhere"]
    style A fill:#dcfce7,stroke:#16a34a
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#dcfce7,stroke:#16a34a
    style D fill:#fef3c7,stroke:#d97706
    style E fill:#fef3c7,stroke:#d97706
    style F fill:#fee2e2,stroke:#dc2626
```

> <font color="red">**🎯 Instructor Note**</font> Green boxes are level 3 topics, where learners write the function themselves. Amber boxes are level 2, where learners only explain.

---

## <font color='blue'>Topic 1: Write the Rule Once: `def` and `return`</font> `26 min`

> **PY-019 · Level 3.** By the end, every learner has written a named function with at least one parameter and an explicit `return`, and used its result.

> <font color='purple'>**The bill is "cups × price" in six cells. What if it had a name we could call?**</font>

### <font color='green'>Example: the bill as a function</font>

**Predict before running: What does the last line print?**

```python
def order_bill(cups, price_per_cup):
    total = cups * price_per_cup
    return total

bill = order_bill(4, 15)
print(bill)
print(order_bill(10, 15) + order_bill(2, 40))
```

**Output**

```
60
230
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `def` creates a **function** called `order_bill`. `cups` and `price_per_cup` are its **parameters**: names for the values it will be given.
- **Line 2–3** The indented body calculates the total, and `return` hands it back.
- **Line 5** Calling `order_bill(4, 15)` runs the body with cups = 4 and price = 15. The returned 60 is stored in `bill`.
- **Line 7** Returned values can be used like any number: 10 chai (₹150) plus 2 bun maska (₹80) is ₹230.

> <font color='green'>**Result**</font> A function is a named block of code you write once and call as often as you like. The values you pass in are **arguments**; the value it gives back is its **return value**.

### <font color='green'>Extending it: print is not return</font>

**Predict before running: What will `result` hold?**

```python
def show_bill(cups, price_per_cup):
    print(cups * price_per_cup)

result = show_bill(4, 15)
print(result)
```

**Output**

```
60
None
```

> <font color='green'>**Result**</font> `show_bill` displays 60, but it returns nothing, so `result` is `None`. You can't add, compare or store a printed value. That's why functions `return`.

> <font color='#b45309'>**Common mistake**</font> Using `print` instead of `return` inside a function, then trying `total = show_bill(4, 15) + 10`. Python raises a `TypeError`, because `None + 10` has no meaning.

### <font color='green'>Extending it: Meera's discount rule, once</font>

```python
def discount_for(total):
    if total >= 500:
        return 50
    elif total >= 300:
        return 20
    return 0

for t in [299, 300, 560]:
    print(t, discount_for(t), t - discount_for(t))
```

**Output**

```
299 0 299
300 20 280
560 50 510
```

> <font color='green'>**Result**</font> The rule from Session 3.1 now lives in one place. `return` also ends the function, so once a branch returns, nothing below it runs.

### <font color='green'>Student try</font> `8 min`

Turn the delivery-fee rule into a function called `delivery_fee(cups)`: 50 cups or more is free, 10 to 49 cups is ₹30, fewer than 10 is ₹60. Test it with 9, 10 and 50 cups. Then use it with `order_bill` to print the total cost of a 12-cup order.

> <font color="red">**🎯 Instructor Note**</font> This checks PY-019: a named function with a parameter and an explicit `return` (not `print`), and its result used in a calculation. Keep `delivery_fee`, because the Closing uses it. Solution:

```python
def delivery_fee(cups):
    if cups >= 50:
        return 0
    elif cups >= 10:
        return 30
    return 60

for cups in [9, 10, 50]:
    print(cups, delivery_fee(cups))
print(order_bill(12, 15) + delivery_fee(12))
```

**Output**

```
9 60
10 30
50 0
210
```

> <font color="red">**🎯 Instructor Note**</font> 12 cups cost ₹180, plus a ₹30 fee, so ₹210. If a learner's last line errors, check that their function uses `return`, not `print`.

### <font color='purple'>Quiz 1 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** `def double(n): print(n * 2)`. What is stored in `x` after `x = double(5)`?

**Options:**
- A) `10`
- B) `"10"`
- C) `None`
- D) `5`

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: 10 is printed, but it isn't returned.
- **B)** Wrong: nothing is returned, as text or as a number.
- **C)** Correct: a function without `return` gives back `None`.
- **D)** Wrong: the argument isn't returned either.

---

## <font color='blue'>Topic 2: Call It by Position or by Name</font> `20 min`

> **PY-020 · Level 3.** Every learner calls one function both ways, and shows that keyword order doesn't matter.

> <font color='purple'>**A receipt function needs a customer, a number of cups and a price. What happens if the values arrive in the wrong order?**</font>

### <font color='green'>Example: three calls, one result</font>

**Predict before running: Will all three lines print the same receipt?**

```python
def make_receipt(customer, cups, price_per_cup):
    return customer + ": " + str(cups) + " cups, Rs " + str(cups * price_per_cup)

print(make_receipt("Rohan", 3, 15))
print(make_receipt(cups=3, price_per_cup=15, customer="Rohan"))
print(make_receipt("Rohan", price_per_cup=15, cups=3))
```

**Output**

```
Rohan: 3 cups, Rs 45
Rohan: 3 cups, Rs 45
Rohan: 3 cups, Rs 45
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 4** **Positional arguments**: matched to parameters by order: first to `customer`, second to `cups`, third to `price_per_cup`.
- **Line 5** **Keyword arguments**: matched by name, so their order doesn't matter.
- **Line 6** Mixed: positional ones first, then keywords.

> <font color='green'>**Result**</font> All three give the same receipt. With keywords, each value says which parameter it's for.

### <font color='green'>Extending it: the silent swap</font>

**Predict before running: What if the price and the cups are swapped by position?**

```python
print(make_receipt("Rohan", 15, 3))
```

**Output**

```
Rohan: 15 cups, Rs 45
```

> <font color='green'>**Result**</font> No error, and even the total is right, but the receipt now says 15 cups. Positional arguments trust the order completely. Keywords make a call like this impossible to misread.

> <font color='#b45309'>**Common mistake**</font> Putting a positional argument after a keyword one: `make_receipt(customer="Rohan", 3, 15)`. Python raises a `SyntaxError`. Positional arguments always come first.

### <font color='green'>Student try</font> `7 min`

Here is a function Meera's supplier uses:

```text
def delivery_slot(stall, day, time):
    return stall + " delivery on " + day + " at " + time
```

Call it three times for the Baner stall, Monday, 7:30 am: once with positional arguments only, and twice with keyword arguments in two **different** orders. All three should print the same line.

> <font color="red">**🎯 Instructor Note**</font> This checks PY-020: the same function called both ways, showing that keyword order doesn't matter. Solution:

```python
def delivery_slot(stall, day, time):
    return stall + " delivery on " + day + " at " + time

print(delivery_slot("Baner", "Monday", "7:30 am"))
print(delivery_slot(time="7:30 am", stall="Baner", day="Monday"))
print(delivery_slot(day="Monday", time="7:30 am", stall="Baner"))
```

**Output**

```
Baner delivery on Monday at 7:30 am
Baner delivery on Monday at 7:30 am
Baner delivery on Monday at 7:30 am
```

### <font color='purple'>Quiz 2 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** For `def make_receipt(customer, cups, price_per_cup)`, which call is **invalid**?

**Options:**
- A) `make_receipt("Priya", 2, 15)`
- B) `make_receipt(price_per_cup=15, customer="Priya", cups=2)`
- C) `make_receipt("Priya", cups=2, price_per_cup=15)`
- D) `make_receipt(customer="Priya", 2, 15)`

**Correct Answer:** D

**Explanation:**
- **A)** Wrong: all positional, in the right order.
- **B)** Wrong: all keywords, so any order works.
- **C)** Wrong: positional first, then keywords. That's allowed.
- **D)** Correct: positional arguments can't come after a keyword argument.

---

## <font color='blue'>Topic 3: Sensible Defaults</font> `22 min`

> **PY-021 · Level 3.** Every learner writes a function with a default value and calls it both with and without the optional argument.

> <font color='purple'>**Almost every order is cutting chai at ₹15 with no discount. Why type 15 and 0 every time?**</font>

### <font color='green'>Example: an order total with defaults</font>

**Predict before running: What does `order_total(4)` return?**

```python
def order_total(cups, price_per_cup=15, discount=0):
    return cups * price_per_cup - discount

print(order_total(4))
print(order_total(4, 20))
print(order_total(30, discount=50))
```

**Output**

```
60
80
400
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `price_per_cup=15` and `discount=0` are **default values**, used when the caller leaves them out.
- **Line 4** Only `cups` is given, so price is 15 and discount is 0: 4 × 15 = 60.
- **Line 5** The price is given (₹20 ginger chai), so the default is replaced: 4 × 20 = 80.
- **Line 6** Skips the price but sets the discount by name: 30 × 15 − 50 = 400.

> <font color='green'>**Result**</font> Defaults make the common case short and the unusual case still possible. Keyword arguments (Topic 2) let you skip one default and set another.

> <font color='#b45309'>**Common mistake**</font> Putting a parameter with a default before one without: `def order_total(price_per_cup=15, cups):`. Python refuses with `SyntaxError: parameter without a default follows parameter with a default`. Required parameters always come first.

### <font color='green'>Student try</font> `8 min`

Write `welcome_message(name, stall="Kothrud")` that returns "Welcome <name>, see you at our <stall> stall!". Call it once without a stall, once with "Baner" by position, and once with "Aundh" by keyword.

> <font color="red">**🎯 Instructor Note**</font> This checks PY-021: one function that works with and without the optional argument, with the default applied when it's left out. Solution:

```python
def welcome_message(name, stall="Kothrud"):
    return "Welcome " + name + ", see you at our " + stall + " stall!"

print(welcome_message("Priya"))
print(welcome_message("Kabir", "Baner"))
print(welcome_message("Anil", stall="Aundh"))
```

**Output**

```
Welcome Priya, see you at our Kothrud stall!
Welcome Kabir, see you at our Baner stall!
Welcome Anil, see you at our Aundh stall!
```

### <font color='purple'>Quiz 3 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** With `def order_total(cups, price_per_cup=15, discount=0)`, what does `order_total(10, discount=20)` return?

**Options:**
- A) 130
- B) 150
- C) 200
- D) An error

**Correct Answer:** A

**Explanation:**
- **A)** Correct: price defaults to 15, so 10 × 15 − 20 = 130.
- **B)** Wrong: that ignores the discount.
- **C)** Wrong: 20 is the discount, not the price per cup.
- **D)** Wrong: skipping a default and naming a later one is allowed.

---

## <font color='blue'>Topic 4: What Stays Inside a Function</font> `12 min`

> **PY-022 · Level 2.** Learners must be able to explain, in two sentences, why a variable created inside a function can't be used outside it.

> <font color='purple'>**A function works out the GST in a variable called `gst`. Can the rest of the notebook use `gst`?**</font>

**Predict before running: After calling `add_gst(200)`, will `print(gst)` work?**

> <font color="red">**🎯 Instructor Note**</font> Run this yourself; learners only watch.

```python
def add_gst(amount):
    gst = amount * 5 / 100
    return amount + gst

print(add_gst(200))
```

**Output**

```
210.0
```

> <font color="red">**🎯 Instructor Note**</font> Now type `print(gst)` in a new cell and run it, so learners see the real error.

```text
print(gst)

NameError: name 'gst' is not defined
```

> <font color='green'>**Result**</font> Inside the function, `gst` was 10.0. Once the function returned, `gst` was gone. Only the returned value, 210.0, came out.

### <font color='green'>Say it in two sentences</font>

| Variable | Created where | Visible where |
|:--|:--|:--|
| `amount`, `gst` | Inside `add_gst` (a parameter and a local variable) | Only inside `add_gst`, while it runs |
| The returned 210.0 | Handed back by `return` | Wherever you store or print it |

> <font color='green'>**The explanation learners should be able to give**</font> A variable created inside a function is **local**: it exists only while that function runs, so it disappears when the function finishes. To use a result outside, the function has to `return` it, and the caller stores it in its own variable.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners, "Meera's function `day_summary()` creates `total_cups` inside it. Her next cell does `print(total_cups)` and gets a NameError. Why, and what's the fix?" Expected: it's local to the function; return it and store the result, e.g. `total_cups = day_summary()`.

> **Brief mention (1 min).** `global` can change this, but it makes code hard to follow. Don't teach it; returning values is the habit to build.

### <font color='purple'>Quiz 4 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Why does `print(gst)` fail after `add_gst(200)` has run?

**Options:**
- A) `gst` was never calculated
- B) `gst` is local to `add_gst`, so it disappeared when the function finished
- C) `print` can't show decimal numbers
- D) The function needs to be called twice

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: it was calculated (10.0), but only inside the function.
- **B)** Correct: local variables exist only while their function runs.
- **C)** Wrong: `print` shows decimals fine.
- **D)** Wrong: calling it again creates and discards `gst` again.

---

## <font color='blue'>Topic 5: Reading a Class: the Plan and the Copies</font> `12 min`

> **PYOOP-002 · Level 2.** Learners must be able to point to the class and to an instance in given code, and explain the difference in two sentences. They don't write classes today.

> <font color='purple'>**Meera has three stalls. Each has a name and a daily cup count. Is there a way to describe "a stall" once and make three?**</font>

**Predict before running: What will `kothrud.daily_takings(15)` return?**

> <font color="red">**🎯 Instructor Note**</font> Run this yourself; learners only read and watch. Learners will meet classes in libraries like pandas, so the goal is reading, not writing.

```python
class Stall:
    def __init__(self, name, cups_per_day):
        self.name = name
        self.cups_per_day = cups_per_day

    def daily_takings(self, price_per_cup):
        return self.cups_per_day * price_per_cup

kothrud = Stall("Kothrud", 240)
baner = Stall("Baner", 180)
print(kothrud.name, kothrud.daily_takings(15))
print(baner.name, baner.daily_takings(15))
```

**Output**

```
Kothrud 3600
Baner 2700
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** `class Stall:` is the **class**: the plan for what every stall has and can do.
- **Line 2–4** `__init__` runs when a new stall is made, and stores its own name and cup count. `self` means "this particular stall".
- **Line 6–7** `daily_takings` is a function that belongs to the class, called a **method**. It uses this stall's own cup count.
- **Line 9–10** `kothrud` and `baner` are **instances**: two separate stalls made from the same plan, each with its own data.

> <font color='green'>**Result**</font> One plan, two stalls. Kothrud's 240 cups earn ₹3,600 and Baner's 180 cups earn ₹2,700, from the same method.

### <font color='green'>Say it in two sentences</font>

| In the code | What it is | Everyday picture |
|:--|:--|:--|
| `class Stall:` | The class (definition) | The plan for a chai stall |
| `kothrud = Stall("Kothrud", 240)` | An instance (object) | One real stall built from the plan |
| `kothrud.cups_per_day` | That instance's own data | This stall's cup count |
| `kothrud.daily_takings(15)` | A method called on that instance | Asking this stall for its takings |

> <font color='green'>**The explanation learners should be able to give**</font> A class is a plan that says what every object of that kind holds and can do, like `Stall`. An instance is one actual object made from the plan, like `kothrud`, with its own values, so two instances of the same class can hold different data.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners to point to the class, the two instances and one method in the code above, and say what `baner.cups_per_day` holds. Expected: 180.

### <font color='purple'>Quiz 5 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** In `aundh = Stall("Aundh", 150)`, what is `aundh`?

**Options:**
- A) The class
- B) An instance of the `Stall` class
- C) A method
- D) A parameter

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: the class is `Stall`, the plan.
- **B)** Correct: `aundh` is one object made from the `Stall` plan, with its own name and cup count.
- **C)** Wrong: a method is a function inside the class, like `daily_takings`.
- **D)** Wrong: parameters are the names in `__init__`, like `name` and `cups_per_day`.

---

## <font color='blue'>Closing: Outcome & Summary</font> `12 min`

Back to the problem: how does Meera write each rule once, so one change is used everywhere? We answer it using each topic once.

> <font color='purple'>**1. Where does each rule live now? (Topic 1)**</font>

In one function each: `order_total`, `discount_for` and `delivery_fee`, all returning values.

> <font color='purple'>**2. How do other cells use them safely? (Topics 2 and 3)**</font>

They call by name, use keywords where a swap could mislead, and leave out defaults (₹15 a cup, no discount) in the common case.

> <font color='purple'>**3. Why can't one cell accidentally change another's numbers? (Topics 4 and 5)**</font>

Variables inside each function stay local. Only returned values come out, just as each `Stall` instance keeps its own data.

```python
orders = [("Rohan", 4), ("Kalyani Tech Park", 400), ("Priya", 25)]
for name, cups in orders:
    total = order_total(cups)
    final = total - discount_for(total) + delivery_fee(cups)
    print(name, total, discount_for(total), delivery_fee(cups), final)
```

**Output**

```
Rohan 60 0 60 120
Kalyani Tech Park 6000 50 0 5950
Priya 375 20 30 385
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** `order_total` uses its default price of ₹15.
- **Line 4** Subtracts the discount and adds the delivery fee, each from its own function.
- **Line 5** Prints the total, discount, fee and final bill for each order.

### <font color='green'>Outcome</font>

| Customer | Cups | Order total (₹) | Discount (₹) | Delivery (₹) | Final (₹) |
|:--|:-:|:-:|:-:|:-:|:-:|
| Rohan | 4 | 60 | 0 | 60 | 120 |
| Kalyani Tech Park | 400 | 6,000 | 50 | 0 | **5,950** |
| Priya | 25 | 375 | 20 | 30 | 385 |

> <font color='green'>**Therefore,**</font> with each rule written once as a function, Kalyani Tech Park's bill comes to ₹5,950. When Meera changes the discount rule next month, she edits `discount_for` in one place, and every invoice uses the new rule. The missed-cell mistake can't happen again.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll next to the Outcome table: the answer was ₹5,950. Then change one line live, for example `return 75` instead of `return 50`, rerun, and show all three bills update.

### <font color='green'>Summary</font>

| Learning objective | Level | Takeaway |
|:--|:-:|:--|
| def and return (PY-019) | 3 | Parameters in, `return` out; `print` shows a value but returns `None` |
| Positional and keyword arguments (PY-020) | 3 | Positional by order, keyword by name in any order; positional ones come first |
| Default values (PY-021) | 3 | `param=default` makes it optional; required parameters come first |
| Variable scope (PY-022) | 2 | Variables made inside a function are local and vanish when it ends; return what you need |
| Class vs instance (PYOOP-002) | 2 | The class is the plan; each instance is one object made from it, with its own data |
| **Practical value** | | One rule, one function, one place to change it, and every bill stays consistent |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
