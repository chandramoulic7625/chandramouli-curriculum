## <span style="color:#2F7DDE">Decision Trees & Random Forests</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Decision Trees &amp; Random Forests"]
  Q["<b>The Big Question</b><br/><i>Can a set of yes-or-no questions catch what a probability formula misses?</i>"]
  CV["<b>Course use case</b><br/>Flagging which of 120 Patna food orders will be cancelled, as a readable set of rules instead of a formula"]
  RL["<b>Real-world example</b><br/>A doctor's checklist of yes-or-no questions used to triage patients in a busy clinic"]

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

Have you ever wondered how a doctor's checklist decides, one question at a time, what to do next?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Build**</span> a model that makes decisions through a chain of yes-or-no questions.
- <span style="color:#D9660B">**Describe**</span> one of those decisions as a plain sentence a stranger could follow.
- <span style="color:#D9660B">**Apply**</span> a limit on how deep a chain of questions is allowed to go.
- <span style="color:#D9660B">**Examine**</span> whether a chain has memorised old cases instead of learning a pattern.
- <span style="color:#D9660B">**Demonstrate**</span> how a group of imperfect chains can out-vote a single chain's mistakes.
- <span style="color:#D9660B">**Determine**</span> which questions the group relied on most.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> decision trees, tree depth, overfitting, random forests, and feature importance.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

A busy clinic hands new patients a short checklist. Fever over 38°C, yes or no. Chest pain, yes or no. Each answer branches to the next question. A nurse can memorise every past patient's exact answers and recite them perfectly. She can still misjudge a brand-new patient whose answers never came up before.

A <span style="color:#D9660B">**decision tree**</span> is a model built the same way. It splits data by a chain of yes-or-no questions, one feature at a time, until it reaches a final call.

In your course, this same chain-of-questions idea will decide which delivery orders look likely to be cancelled. The result is a set of rules a manager can read aloud.

> <span style="color:#2F7DDE">**Think about it:**</span> could memorising every past patient's answers perfectly actually make a checklist worse at judging new ones?

---

### <span style="color:#2F7DDE">The Clinic Checklist Puzzle</span>

A clinic logs five patients against its intake checklist.

| Patient | Fever over 38°C | Chest pain | Sent to urgent care |
|:------:|:----------:|:----------:|:----------:|
| Patient 1 | Yes | Yes | Yes |
| Patient 2 | No | No | No |
| Patient 3 | Yes | No | No |
| Patient 4 | No | Yes | No |
| Patient 5 | Yes | Yes | Yes |

<span style="color:#D9660B">**What you want to happen:**</span>

- A chain of questions short enough that a nurse can follow it without notes.
- A chain that still works on the next new patient, not only these five.
- A way to tell whether one chain is trustworthy, or ten chains voting together are safer.

Here is how it might start. You do not need to understand it yet.

```python
answers = [("Yes", "Yes"), ("No", "No"), ("Yes", "No")]
print(len(answers))
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Could a checklist built from only 5 patients fail on a 6th with an unusual mix of answers?
> - Would ten nurses, each trained on a different set of patients, voting together help?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Why might a checklist with more and more branching questions eventually hurt, not help, new patients?**
Hint: think about how specific a chain of questions can get before it stops being general.

**2. How would you decide how deep a checklist's questions should be allowed to go?**
Hint: compare how well it works on patients it was built from versus patients it was not.

**3. If ten slightly different checklists disagree on one patient, how should their disagreement be resolved?**
Hint: think about counting votes rather than trusting a single checklist.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**Would you trust one deeply detailed checklist, or ten simpler ones voting together, with a decision that actually matters?**</span>
>
> And what would change your answer?
