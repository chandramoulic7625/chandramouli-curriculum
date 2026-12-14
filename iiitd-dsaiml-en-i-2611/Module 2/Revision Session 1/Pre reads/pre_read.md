## <span style="color:#2F7DDE">Revision Session 1: Python Sessions 5 to 10</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Revision Session 1: Python Sessions 5 to 10"]
  Q["<b>The Big Question</b><br/><i>Can you say what a piece of code prints before you run it?</i>"]
  CV["<b>Course use case</b><br/>Turning raw QuizWhiz entries into a clean result for every learner</br>"]
  RL["<b>Real-world example</b><br/>A driver who checks the route before starting, not after getting lost</br>"]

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

### <span style="color:#2F7DDE">What You'll Revise</span>

Have you ever understood every line in class, then got stuck on a blank notebook at home?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Predict**</span> which branch of a condition runs.
- <span style="color:#D9660B">**Trace**</span> a loop by hand, one pass at a time.
- <span style="color:#D9660B">**Explain**</span> what a function gives back, and what stays inside it.
- <span style="color:#D9660B">**Use**</span> slices and text methods to pick out and clean values.
- <span style="color:#D9660B">**Choose**</span> between a list, a dictionary, a tuple and a set.
- <span style="color:#D9660B">**Decide**</span> whether two NumPy arrays can be combined.

> <span style="color:#2F7DDE">**Topics you will revisit:**</span> variables and conditions, loops, functions and classes, lists and strings, dictionaries, tuples, sets, JSON, and NumPy.
>
> There is nothing new to learn in this session. Bring your doubts.

---

### <span style="color:#2F7DDE">Why This Session Matters</span>

Reading notes again feels useful, but it mostly shows you what you already recognise. Trying to answer first, and then checking, shows you what you actually know.

That is how this session works. You will see a short piece of code, <span style="color:#D9660B">**predict**</span> what it prints, and only then run it. Each wrong guess points to something worth practising before Evaluation I.

> <span style="color:#2F7DDE">**Think about it:**</span> which would help you more before a cricket match: watching highlights, or facing 20 balls in the nets?

---

### <span style="color:#2F7DDE">Find Your Weak Spot</span>

Give yourself one minute for each row. Answer without running any code.

| Session | Quick check | Confident? |
|:------:|:----------|:----------:|
| 5 | What is the difference between `/` and `//`? | Yes / Not yet |
| 6 | What is the difference between `break` and `continue`? | Yes / Not yet |
| 7 | What is the difference between `print` and `return`? | Yes / Not yet |
| 8 | Which items does `scores[1:4]` pick? | Yes / Not yet |
| 9 | What does `in` check in a dictionary? | Yes / Not yet |
| 10 | Can you add arrays of shape `(3, 2)` and `(2,)`? | Yes / Not yet |

Then try this one. It uses ideas from three sessions.

```python
names = [" riya ", "ARJUN", "Riya"]
clean = []
for n in names:
    clean.append(n.strip().title())
print(len(set(clean)))
```

> <span style="color:#D9660B">**Write down your answer:**</span>
>
> - What does the last line print?
> - Which line did you have to read twice?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. A learner with 90% gets "Pass" instead of "Distinction". What might be wrong in the code?**
Hint: think about the order in which Python checks conditions.

**2. A loop never stops. What is the first thing you would look for?**
Hint: find the value in the condition, then check whether it ever changes.

**3. You have 500 learner IDs and some are repeated. What would you use to count the different ones?**
Hint: think about a collection that keeps each value only once.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**Which of the six sessions would you least like to be tested on tomorrow?**</span>
>
> Bring one doubt from that session, with the code that confused you.
