# In-Class Practice Pack: Functions, Reusable Code and Reading Classes

**Batch:** IIITD-DSAIML-EN-I-2611 | **Module:** 5 — Python for Data (Week 4) | **Session date:** 2026-12-08
**Delivery:** ILVT (Instructor-Led Virtual Training) | **Session length:** 120–180 min | **Quiz time:** 10–20 min
**Level:** Beginner. Learners can use variables, if/else and for/while loops (previous session: *Loops and Tracing What Runs*). Lists and string methods come **next** session, so no activity depends on them.
**Tools:** Zoom (polls, breakout rooms, chat), Google Colab

---

## 0. The Master Scenario: "Lakshmi Aunty's Ghar Ka Khana Tiffin Service"

> Every activity and question in this pack comes from this one story. Tell it once at the start of class (2 min), and keep coming back to it.

**The story**

Lakshmi Aunty runs **Ghar Ka Khana**, a home tiffin service in **Pune**. She delivers lunch tiffins to IT employees in Hinjewadi, college students in Kothrud, and a few retired families. For years she calculated every monthly bill by hand in a notebook, and every month someone argued about their bill on WhatsApp.

Her nephew **Rohan**, a DSAIML student (just like you), has offered to move her billing into Google Colab. He's good with loops and if/else, but he has been **copy-pasting the same billing code for every customer**. Today, Rohan learns to do it properly.

**Aunty's rate card** (the rules every question uses)

| Rule | Value |
|---|---|
| Regular veg tiffin | **₹80** per tiffin (most customers) |
| Special thali (paneer + sweet) | **₹120** per tiffin (only a few customers) |
| Loyalty discount | **10% off** the month's bill if a customer takes **20 or more** tiffins that month |
| Delivery | **₹10 per km** (used in the exit ticket) |

**The customers**

| Customer | Who they are | Area | Plan | Tiffins this month |
|---|---|---|---|---|
| Priya | Software engineer | Hinjewadi | Veg ₹80 | 22 |
| Arjun | Engineering student | Kothrud | Veg ₹80 | 20 |
| Mr. Kulkarni | Retired bank manager | Aundh | Special thali ₹120 | 18 (first version: 20) |

**What each LO means in Aunty's kitchen**

| LO | In the story |
|---|---|
| PY-019 Functions with `return` | One billing "recipe" that hands back the bill, instead of a pasted block per customer |
| PY-020 Positional vs keyword arguments | Making sure 18 tiffins at ₹120 isn't mixed up with 120 tiffins at ₹18 |
| PY-021 Default values | ₹80 is used automatically; ₹120 is given only for special-thali customers |
| PY-022 Scope | The discount worked out *inside* the function isn't visible in Aunty's register unless the function returns it |
| PYOOP-002 Class vs instance | `Customer` is the blank register page; Priya, Arjun and Mr. Kulkarni are each a filled-in page |

> **Scenario variations used in this pack** (same story, small twists for a question): Mr. Kulkarni takes 20 tiffins in the PBL opener and 18 in the case activity. Q6 adds a **Navratri special** at ₹100. The role-play adds a new **Jain thali** at ₹100.

---

## 1. LO Coverage Map

| LO_ID | Learning Objective | PBL | SJQ | Case | Role-play | Exit |
|---|---|---|---|---|---|---|
| PY-019 | Write a function that takes arguments and returns a computed value | ✓ | Q1 | ✓ | | Q1 |
| PY-020 | Call a function using positional and keyword arguments | | Q2 | ✓ | | Q1 |
| PY-021 | Write a function with default parameter values | ✓ | Q3 | ✓ | ✓ | Q1 |
| PY-022 | Explain why a variable defined inside a function is not visible outside it | | Q4, Q6 | ✓ | ✓ | Q2 |
| PYOOP-002 | Explain the difference between a class definition and an instance created from it | | Q5 | | ✓ | Q3 |

## 2. Run Plan

| Activity | Format | When | 120-min session | 150–180-min session |
|---|---|---|---|---|
| Scenario intro | Story + rate card on screen | Start of class | 2 min | 2 min |
| A. Arjun's Missing Discount | PBL opener | Before Segment 1 | 5 min (whole class) | 10 min (breakouts) |
| B. Situational Judgement Questions | Zoom polls | After each segment | 6 × 1.5 min = 9 min | 9 min |
| C. Month-End Billing Crash | Case-based activity | After Segment 4 | Replaces the Segment 3 and 4 student tries (6 → 12 min) | 15 min (breakouts) |
| D. Rohan Explains It to Aunty | Role-play | After Segment 5 | Optional (skip) | 12 min (breakout pairs) |
| E. Exit Ticket | Form / poll | Last 5 min | 5 min | 5 min |
| **Total quiz time (B + E)** | | | **14 min** | **14 min** |

> **ILVT tips:** Keep the rate card pinned (slide or chat) for the whole session. Paste each code block in chat **and** in a shared view-only Colab notebook (learners make a copy). Use breakouts of 3–4 with one "driver" who shares their screen. Broadcast a 2-minute warning before closing rooms.

---

## 3. Activity A — PBL Opener: "Arjun's Missing Discount"

**Format:** Problem-based learning | **Time:** 5–10 min | **LOs:** PY-019, PY-021
**Goal:** Learners feel the pain of copy-pasted code *before* they're taught functions.

### Problem (share in chat)

Rohan copy-pasted the same billing block once for each customer. On the 1st of the month, Arjun messages Aunty on WhatsApp:

> *"Aunty, I took exactly 20 tiffins. Why didn't I get the 10% discount? Priya didi got it!"*

```python
# --- Priya's bill (pasted copy 1) ---
tiffins, rate = 22, 80
amount = tiffins * rate
if tiffins >= 20:
    amount = amount - amount * 10 / 100
print("Priya:", amount)

# --- Arjun's bill (pasted copy 2) ---
tiffins, rate = 20, 80
amount = tiffins * rate
if tiffins > 20:
    amount = amount - amount * 10 / 100
print("Arjun:", amount)

# --- Mr. Kulkarni's bill (pasted copy 3) ---
tiffins, rate = 20, 120
amount = tiffins * rate
if tiffins >= 20:
    amount = amount - amount * 10 / 100
print("Kulkarni ji:", amount)
```

Output:
```
Priya: 1584.0
Arjun: 1600
Kulkarni ji: 2160.0
```

### Driving questions (chat waterfall: everyone types, nobody sends until "Go")
1. Is Arjun right? Which character in which copy caused the problem?
2. Aunty has **60 customers**. If she changes the discount to 15% for Diwali, how many places must Rohan edit?
3. If you designed one "billing machine" for Aunty, what would you feed **in**, and what should come **out**?
4. Most customers pay ₹80. How could the machine use ₹80 automatically, but accept ₹120 for Mr. Kulkarni?

### Debrief (what to draw out)
- Arjun is right. Copy 2 uses `>` instead of `>=`, so exactly 20 tiffins misses the discount (he should pay ₹1,440, not ₹1,600). The bug lives in **one copy only**. That's why copies are dangerous.
- Question 3's answer: inputs (tiffins, rate) → output (the bill). **That's a function** (Segment 1).
- Question 4's answer: "use ₹80 unless told otherwise". **That's a default value** (Segment 3).
- Bridge line: *"Let's build Aunty's billing machine properly, so Arjun never has to complain again."*

---

## 4. Activity B — Situational Judgement Questions (Zoom Polls)

**Format:** Single-choice poll, 60 sec to answer + 30 sec reveal | **Time:** ~9 min total
**How to run:** Launch each poll after its segment (in place of, or right after, the room check). Reveal results, then ask one learner who chose the most popular *wrong* option to explain their thinking.

### Q1 — after Segment 1 (PY-019)
Rohan writes his first billing function. Running `bill(22)` shows `1760` on screen. But when he adds ₹30 for Priya's delivery, `total = bill(22) + 30` crashes with a `TypeError`.
```python
def bill(tiffins, rate=80):
    print(tiffins * rate)
```
**What is the best fix?**
- A. Change `print(...)` to `return ...` ✅
- B. Wrap the call in `str()`: `str(bill(22)) + 30`
- C. Call `bill(22)` twice
- D. Add `print(total)` after the call

**Why:** Without `return`, the function hands back `None`, and `None + 30` fails. B turns `None` into the text `"None"`, which still can't be added to 30. C and D don't change what comes back.

### Q2 — after Segment 2 (PY-020)
Rohan writes a function that prints the line Aunty sends on WhatsApp:
```python
def invoice(name, tiffins, rate):
    return f"{name}: {tiffins} tiffins @ ₹{rate}"
```
Rohan's cousin Sneha helps him and calls `invoice(22, 80, "Priya")`. It prints `22: 80 tiffins @ ₹Priya`, with **no error**, and Aunty almost forwards it to Priya.
**What's the best habit for Rohan and Sneha?**
- A. Always pass arguments positionally, in a careful order
- B. Use keyword arguments: `invoice(name="Priya", tiffins=22, rate=80)` ✅
- C. Rename the parameters to `a`, `b`, `c`
- D. Write a comment above every call listing the order

**Why:** Keyword arguments match by **name**, so a wrong order can't silently produce a wrong message. A and D still rely on memory; C makes it worse.

### Q3 — after Segment 3 (PY-021)
57 of Aunty's 60 customers take the ₹80 veg tiffin. Only 3 (including Mr. Kulkarni) take the ₹120 special thali. Aunty wants **one** billing function.
**Which design is best?**
- A. Write two functions: `veg_bill()` and `thali_bill()`
- B. `def final_bill(tiffins, rate=80)`, and pass `rate=120` only for thali customers ✅
- C. `def final_bill(tiffins, rate=120)`, and pass `rate=80` for everyone else
- D. Make Rohan type the rate in every single call

**Why:** The default should match the **common** case, so 57 calls stay short. C works, but makes 57 calls longer. A duplicates logic, which is the problem from Activity A.

### Q4 — after Segment 4 (PY-022)
Rohan's function works out the discount inside it. Aunty asks: *"Write the discount amount in my register too."* Rohan types `print(discount)` in a new cell and gets `NameError`. He messages: *"Colab is broken!"*
**What is the best advice?**
- A. "Restart the runtime and run it again."
- B. "`discount` is local to the function. Have the function return it, and store the result in a variable outside." ✅
- C. "Rename `discount` to something unique."
- D. "Type `discount = 176.0` outside the function."

**Why:** Local variables vanish when the function returns. Only `return` gets a value out. A and C change nothing. D hard-codes Priya's number, which is wrong for every other customer.

### Q5 — after Segment 5 (PYOOP-002)
Rohan creates a `Customer` class, the blank page of Aunty's register:
```python
class Customer:
    def __init__(self, name, area):
        self.name = name
        self.area = area
        self.tiffins = 0

    def add_tiffins(self, count):
        self.tiffins = self.tiffins + count

priya = Customer("Priya", "Hinjewadi")
arjun = Customer("Arjun", "Kothrud")
priya.add_tiffins(22)
```
Aunty asks: *"I added Priya's 22 tiffins. Will Arjun's count also become 22?"*
- A. Yes, both were made from the same `Customer` class
- B. No, each instance keeps its own data: `priya.tiffins` is `22` and `arjun.tiffins` is `0` ✅
- C. Yes, because they both take the veg tiffin
- D. It depends on who was added first

**Why:** The class is the blank register page (the blueprint). Each instance is a separate filled-in page with its own values.

### Q6 — Recap (PY-022, prediction) · *Scenario variation: Navratri*
During Navratri, Aunty sells a special vrat thali for ₹100. Rohan writes:
```python
rate = 80

def navratri_special():
    rate = 100
    return rate

navratri_special()
print(rate)
```
**What prints?**
- A. `100`
- B. `80` ✅
- C. `180`
- D. `NameError`

**Why:** The `rate` inside `navratri_special()` is a new **local** variable. The regular `rate` outside is never touched, which is good, because Navratri pricing shouldn't change everyone's bill.

---

## 5. Activity C — Case-Based Activity: "Month-End Billing Crash"

**Format:** Case study + debugging, breakout rooms of 3–4 | **Time:** 12–15 min | **LOs:** PY-019, PY-020, PY-021, PY-022
*Scenario variation: this month Mr. Kulkarni took 18 special thalis.*

### Case brief (share in chat)

> **WhatsApp from Lakshmi Aunty, 30th night, 10:47 PM** 📱
>
> *Rohan beta, tomorrow is the 1st and all customers want their bills. Your Colab code is showing some red error and nothing is coming. Please check:*
> *1. Priya: 22 veg tiffins*
> *2. Kulkarni ji: 18 special thalis at ₹120*
> *3. Arjun: 20 veg tiffins (he will fight again if the discount is not there 😅)*
> *Also write Priya's amount before discount in my register. Thank you beta 🙏*

You're Rohan's study group. Fix the code before morning.

### Starter code (paste into Colab)

```python
RATE = 80

def base_amount(tiffins, rate):
    amount = tiffins * rate
    print(amount)

def final_bill(tiffins, rate):
    total = base_amount(tiffins, rate)
    if tiffins >= 20:
        total = total - total * 10 / 100
    return total

print(final_bill(22, RATE))      # Priya
print(final_bill(120, 18))       # Mr. Kulkarni: 18 special thalis at ₹120
print(amount)                    # Priya's base amount for Aunty's register
```

What learners will see when they run it:
```
1760
TypeError: unsupported operand type(s) for *: 'NoneType' and 'int'
```

### Team tasks
1. **Diagnose (5 min):** Find the **4 problems**. For each one, write one line: *what's wrong → which concept fixes it*.
2. **Fix (6 min):** Rewrite the cell so Aunty gets everything she asked for. Requirements:
   - ₹80 is applied automatically; ₹120 only when given
   - Mr. Kulkarni's call can't be broken by argument order
   - Arjun's bill is included
   - Priya's base amount is stored in a variable named `priya_base`
3. **Report (2 min):** The driver posts the 4 one-liners in main-room chat.

### Answer key

| # | Problem | Concept that fixes it |
|---|---|---|
| 1 | `base_amount` uses `print`, so it returns `None` → `TypeError` | `return` (PY-019) |
| 2 | `final_bill(120, 18)` swaps the arguments → 120 tiffins at ₹18 → wrongly gets the discount (₹1,944 instead of ₹2,160) | Keyword arguments (PY-020) |
| 3 | The rate must be typed in every call, though most customers pay ₹80 | Default parameter `rate=80` (PY-021) |
| 4 | `print(amount)`: `amount` is local to `base_amount` → `NameError` | Scope: capture the return value (PY-022) |

**Model solution:**
```python
def base_amount(tiffins, rate=80):
    amount = tiffins * rate
    return amount

def final_bill(tiffins, rate=80):
    total = base_amount(tiffins, rate)
    if tiffins >= 20:
        total = total - total * 10 / 100
    return total

print(final_bill(22))                     # Priya
print(final_bill(tiffins=18, rate=120))   # Mr. Kulkarni
print(final_bill(20))                     # Arjun
priya_base = base_amount(22)
print(priya_base)
```
Expected:
```
1584.0
2160
1440.0
1760
```

> **Debrief talking point:** Bug 2 is the scariest one. Once bug 1 is fixed, the swapped call doesn't crash. It quietly bills Mr. Kulkarni ₹1,944 instead of ₹2,160, and Aunty loses ₹216 without anyone noticing.

### Quick rubric (for debrief)
| Level | Evidence |
|---|---|
| Got it | All 4 problems named with the right concept; output matches exactly |
| Almost | Code runs, but still passes `rate=80` everywhere or calls Mr. Kulkarni positionally |
| Not yet | Still uses `print` in `base_amount`, or tries `print(amount)` |

**Extension (fast teams):** Make `final_bill` add a ₹30 delivery charge with a default (`delivery=30`), and give Arjun `delivery=0` because he picks his tiffin up himself.

---

## 6. Activity D — Role-Play / Simulation: "Rohan Explains It to Aunty"

**Format:** Breakout pairs (or trios with an observer) | **Time:** 12 min (2 rounds × 5 min + 2 min debrief) | **LOs:** PY-021, PY-022, PYOOP-002
**Goal:** Learners explain today's concepts in plain language to a non-technical person, a core skill for data and AI roles.
*Scenario variation: Aunty is launching a new Jain thali at ₹100.*

### Role card — Rohan, the developer (Learner A)
You've built Aunty's billing functions and the `Customer` class. She's sitting next to you with her chai and her register, asking questions. Answer **without jargon**, using examples from her own kitchen. You may show code if it helps.

### Role card — Lakshmi Aunty (Learner B)
You've run your tiffin service for 15 years and you don't trust "computer things" easily. Ask these questions in order, and push back once on each ("But beta, why?"):
1. *"I'm starting a Jain thali at ₹100. Just copy the old code and change 80 to 100, no?"*
2. *"Your function calculated the discount. Then why can't I see that number afterwards?"*
3. *"I have 60 customers. Will you write 60 classes? That much work?"*

### Observer checklist (Learner C, or Aunty fills it in after)
- [ ] Used an example from Aunty's kitchen or register at least once
- [ ] Q1: Recommended reusing the function with `rate=100`, not copying the code
- [ ] Q2: Explained that the inside variable disappears, and only the returned value comes out
- [ ] Q3: Said "one class (the blank register page), 60 instances (one filled page per customer)"
- [ ] Didn't use unexplained jargon

**Swap roles** for round 2.

### Model answers (instructor)
1. "No copying, Aunty. Remember how Arjun's bill went wrong because one copy was different? The billing machine already takes the rate as an input. It uses ₹80 by default, and for the Jain thali we just tell it ₹100. If the discount rule changes, I fix it in one place."
2. "The function works like your rough paper for calculations. Once the bill is done, you throw the rough paper away and only write the final amount in the register. If you want the discount in the register too, I'll make the function hand it back."
3. "Just one class, Aunty. It's like the blank page format of your register. Each of the 60 customers gets their own filled-in page, called an instance, with their own name, area and tiffin count."

---

## 7. Activity E — Exit Ticket

**Format:** Google Form or 3-question Zoom poll + 1 chat reply | **Time:** 5 min | **LOs:** all

**Q1 (PY-019, 020, 021):** Aunty now charges delivery at ₹10 per km. In the rain, she pays the delivery boy ₹15 per km. What two lines print?
```python
def delivery(km, per_km=10):
    return km * per_km

print(delivery(3))
print(delivery(per_km=15, km=3))
```
- A. `30` and `45` ✅
- B. `30` and `30`
- C. `13` and `18`
- D. Error, because the keyword arguments are in the wrong order

**Q2 (PY-022): One sentence in chat.** After running `base_amount(22)`, why does `print(amount)` fail?
*Look for:* "`amount` is local to the function and disappears after it returns; store the return value in a variable instead."

**Q3 (PYOOP-002):** A new customer joins: `rohit = Customer("Rohit", "Baner")`. Which is the **class** and which is the **instance**?
- A. `rohit` is the class; `Customer` is the instance
- B. `Customer` is the class; `rohit` is the instance ✅
- C. Both are classes
- D. Both are instances

**Q4 (confidence, 1–5):** How confident are you writing a function with a default value on your own?

**Instructor follow-up:**
- If fewer than 70% get Q1 right, open next session with a 3-minute warm-up on defaults and keyword calls.
- If more than a third rate their confidence 2 or lower, share the Activity C model solution as revision.
- **Bridge to next session (Lists and String Handling):** *"Aunty wants all 60 customers' tiffin counts in one place, and their names are typed messily on WhatsApp ('  PRIYA ', 'arjun'). Next class: lists and string cleaning."*

---

## 8. Instructor Checklist
- [ ] Master scenario and rate card on a slide, ready to pin
- [ ] Polls Q1–Q6 and the Exit Ticket loaded in Zoom before class
- [ ] Activity A and C code saved in a chat-ready notes file
- [ ] Shared Colab "4.1 Practice Pack" (view-only) linked in chat
- [ ] Breakout rooms pre-assigned (3–4 per room; pairs for Activity D)
- [ ] Role cards for Activity D ready to paste into each breakout
