## <span style="color:#2F7DDE">Logistic Regression & Classification Metrics</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Logistic Regression &amp; Classification Metrics"]
  Q["<b>The Big Question</b><br/><i>How do you catch a rare true alarm without drowning in false ones?</i>"]
  CV["<b>Course use case</b><br/>Flagging which of 120 Patna food orders will be cancelled, when only 12 are"]
  RL["<b>Real-world example</b><br/>A smoke detector that must catch a real fire without crying wolf on burnt toast"]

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

Have you ever wondered why a smoke detector sometimes goes off over burnt toast?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Describe**</span> how a yes-or-no model first outputs a probability, then becomes a flag.
- <span style="color:#D9660B">**Calculate**</span> the count of false alarms and real catches a warning system produces.
- <span style="color:#D9660B">**Compare**</span> catching every real case against never crying wolf, when you can rarely have both.
- <span style="color:#D9660B">**Examine**</span> one curve that shows every sensitivity setting a detector could use.
- <span style="color:#D9660B">**Judge**</span> whether a system that is almost always "right" is actually catching anything rare.
- <span style="color:#D9660B">**Justify**</span> a chosen sensitivity level, knowing exactly what it will miss.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> logistic regression, confusion matrices, precision and recall, ROC curves and AUC, and threshold tuning.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

A smoke detector has one job: warn before a fire spreads. Set it too sensitive and it screams over a slice of burnt toast. Set it too relaxed and it stays silent during a real fire. Somewhere between those two mistakes sits a sensitivity setting that genuinely helps.

<span style="color:#D9660B">**Logistic regression**</span> is a model that outputs a probability for a yes-or-no outcome. A chosen threshold then turns that probability into a flag.

In your course, that same probability-then-threshold idea decides which food orders get flagged as likely to cancel.

> <span style="color:#2F7DDE">**Think about it:**</span> would a detector that never goes off, ever, score well on "percentage of days it was right"?

---

### <span style="color:#2F7DDE">The Smoke Detector Puzzle</span>

A building logs 100 detector checks from one busy month.

| Check | Detector said | What actually happened |
|:------:|:----------:|:----------------:|
| Check 12 | No alarm | No fire |
| Check 47 | Alarm | Burnt toast, no fire |
| Check 61 | No alarm | Small real fire |
| Check 88 | Alarm | Small real fire |
| Check 93 | No alarm | No fire |

<span style="color:#D9660B">**What you want to happen:**</span>

- Catch every real fire, even if fires are rare in the log.
- Keep false alarms low enough that people still trust the alarm.
- Pick one sensitivity setting and know exactly what trade it makes.

Here is how it might start. You do not need to understand it yet.

```python
checks = ["no_fire", "no_fire", "fire", "no_fire", "fire"]
print(checks.count("fire"))
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - If fires are rare, could "never alarm" already score high on plain percentage-correct?
> - Does catching Check 61's fire always cost you a few extra false alarms elsewhere?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. If 96 of 100 checks are "no fire," what percentage-correct does "never alarm" already reach?**
Hint: count only the no-fire checks the detector got right.

**2. Why might catching Check 61's real fire also mean a few more false alarms elsewhere?**
Hint: think about what happens to borderline readings once the detector is tuned more sensitive.

**3. How would you compare two detectors if one catches more fires but also triggers more false alarms?**
Hint: a single percentage-correct number cannot show both sides at once.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**What sensitivity would you choose if missing one real fire cost far more than ten false alarms?**</span>
>
> And how would you prove your choice beats always staying silent?
