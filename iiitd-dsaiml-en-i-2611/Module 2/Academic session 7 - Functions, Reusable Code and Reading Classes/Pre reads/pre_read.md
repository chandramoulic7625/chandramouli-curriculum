## <span style="color:#2F7DDE">Functions, Reusable Code and Reading Classes</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Functions, Reusable Code and Reading Classes"]
  Q["<b>The Big Question</b><br/><i>How do you write a rule once and reuse it for every order?</i>"]
  CV["<b>Course use case</b><br/>One grading rule reused for all 400 quiz learners in a Colab notebook"]
  RL["<b>Real-world example</b><br/>Running a fresh-juice stall with one recipe card for every glass"]

  CUR ==> Q
  Q ==>|&nbsp;Used in the course&nbsp;| CV
  Q ==>|&nbsp;Seen in real life&nbsp;| RL

  classDef currSes fill:#ffe0b2,stroke:#ef6c00,color:#4e342e,stroke-width:3px
  classDef ask fill:#e3f2fd,stroke:#1565c0,color:#0d47a1,stroke-width:3px
  classDef val fill:#e8f5e9,stroke:#2e7d32,color:#1b5e20

  class CUR currSes
  class Q ask
  class CV,RL val

  linkStyle default stroke-width:3px
```

---

### <span style="color:#2F7DDE">What You'll Learn</span>

Have you ever wondered how a juice stall makes 200 glasses a day without rewriting the recipe?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Explain**</span> why the juicer's private notes stay inside the kitchen and never reach the customer.
- <span style="color:#D9660B">**Describe**</span> how one blank loyalty-card design differs from Meera's filled-in card.
- <span style="color:#D9660B">**Use**</span> an order like "mango, large" or "size large, fruit mango" and get the same glass.
- <span style="color:#D9660B">**Write**</span> a recipe that takes a fruit and a size and hands back the price.
- <span style="color:#D9660B">**Build**</span> a recipe where "regular" size is chosen when the customer says nothing.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> def and return, positional and keyword arguments, default values, variable scope, and reading a class.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

You run a fresh-juice stall near a college. Every order follows the same recipe card. Only the fruit and the size change.

You never rewrite the card for each customer. You follow it with new inputs and hand back one glass.

A <span style="color:#D9660B">**function**</span> means a named set of steps that takes inputs and hands back one result.

In your course, you will write one grading function and reuse it for every learner's quiz.

> <span style="color:#2F7DDE">**Think about it:**</span> What would happen if you had to rewrite the recipe for each of 200 customers?

---

### <span style="color:#2F7DDE">The Juice Stall Puzzle</span>

Here are 4 orders from this morning.

| Customer | Fruit | Size asked for | Price |
|:--------:|:-----:|:--------------:|:-----:|
| Meera | Mango | Large | Rs 90 |
| Arjun | Orange | Not said | Rs 60 |
| Kabir | Watermelon | Regular | Rs 60 |
| Riya | Mango | Not said | Rs 60 |

<span style="color:#D9660B">**What you want to happen:**</span>

- One recipe card prices every order.
- A missing size becomes "regular" on its own.
- Each loyalty card keeps its own stamps.

Here is how it might start. You do not need to understand it yet.

```python
def glass_price(price_per_glass, glasses):
    return price_per_glass * glasses
print(glass_price(60, 3))
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - What number do you think the last line prints?
> - Why might "size large, fruit mango" work as well as "mango, large"?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. What 2 inputs does the recipe card need for every order?**
Hint: Look at the columns that change between customers.

**2. Arjun and Riya said nothing about size. How did they still get a price?**
Hint: Think about what the stall assumes when a customer is silent.

**3. Meera and Arjun both have loyalty cards. Why do their stamps not mix?**
Hint: Picture one printed design and two filled-in copies.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**How can one set of steps serve every customer without ever being rewritten?**</span>
>
> And what stays private inside those steps?
