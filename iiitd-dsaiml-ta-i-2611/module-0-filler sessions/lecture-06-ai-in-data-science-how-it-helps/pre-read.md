## <span style="color:#2F7DDE">AI in Data Science: How It Helps</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>AI in Data Science: How It Helps"]
  Q["<b>The Big Question</b><br/><i>How can a computer learn what normal looks like for you?</i>"]
  CV["<b>Course use case</b><br/>Asking a chatbot to explain a store's ₹79,100 week of sales, then checking its maths"]
  RL["<b>Real-world example</b><br/>A bank texting you about a ₹48,000 card payment you never made"]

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

Have you ever wondered how your bank spots a strange payment before you do?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Identify**</span> 3 jobs a chat assistant can do with a table of your card payments.
- <span style="color:#D9660B">**List**</span> 3 ways a computer's alert can go wrong, from wrong numbers to leaked details.
- <span style="color:#D9660B">**Explain**</span> how a bank learns your usual spending from 6 months of past payments.
- <span style="color:#D9660B">**Describe**</span> where a computer helps at each step, from collecting payments to sending the alert.
- <span style="color:#D9660B">**Classify**</span> 3 bank jobs: spotting odd payments, guessing next month's cash, and grouping customers.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> AI in the pipeline, machine learning, AI assistants, fraud detection, forecasting, customer segmentation and AI limits.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

It is 2:15 am. Your phone buzzes with a text from your bank.

"Did you make a payment of ₹48,000 in Dubai? Reply YES or NO." You are asleep in Pune.

No person at the bank saw that payment. A computer flagged it in under a second.

<span style="color:#D9660B">**Machine learning**</span> means a program that learns patterns from past data to predict new cases.

In your course, you will ask a chatbot about shop sales and check every number it gives.

> <span style="color:#2F7DDE">**Think about it:**</span> How did the bank know this payment did not look like you?

---

### <span style="color:#2F7DDE">The Bank Alert Puzzle</span>

Here are your last 4 card payments.

| Date | Shop | Amount | City |
|:----:|:----:|:------:|:----:|
| 3 Dec | Grocery store | ₹850 | Pune |
| 5 Dec | Petrol pump | ₹1,200 | Pune |
| 8 Dec | Pharmacy | ₹430 | Pune |
| 9 Dec, 2:10 am | Electronics store | ₹48,000 | Dubai |

<span style="color:#D9660B">**What you want to happen:**</span>

- An odd payment is stopped before the money leaves.
- Your genuine payments are never blocked.
- Your card details stay private.

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - What if you were in Dubai that night?
> - Who should make the final call: the computer or you?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. What makes the last payment stand out from the other 3?**
Hint: Compare the amount, the time and the city.

**2. Why does the bank ask you instead of deciding on its own?**
Hint: Think about who knows where you are tonight.

**3. What could go wrong if the bank blocked every payment above ₹10,000?**
Hint: Think about paying a college fee.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**Where can a computer's guesses help with data, and where must a person check them?**</span>
>
> And what should you never share with a chatbot?
