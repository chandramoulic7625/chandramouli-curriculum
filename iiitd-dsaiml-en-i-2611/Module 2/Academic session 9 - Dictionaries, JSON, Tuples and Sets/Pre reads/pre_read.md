## <span style="color:#2F7DDE">Dictionaries, JSON, Tuples and Sets</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Dictionaries, JSON, Tuples and Sets"]
  Q["<b>The Big Question</b><br/><i>If you already know what you're looking for, why search through everything else first?</i>"]
  CV["<b>Course use case</b><br/>Looking a QuizWhiz learner's score up by ID instead of scanning all 500 scores</br>"]
  RL["<b>Real-world example</b><br/>Finding a word in a phone contact list by typing its first few letters instead of scrolling</br>"]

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

Have you ever wondered why your phone contacts app never scrolls through every name to find one?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Build**</span> a way to look a value up directly by its label, instead of scanning everything.
- <span style="color:#D9660B">**Apply**</span> a safe lookup that never breaks on a label that does not exist.
- <span style="color:#D9660B">**Check**</span> whether something is present, on both a plain list and a labelled lookup.
- <span style="color:#D9660B">**Design**</span> a single bundle from related values, then split it apart by name.
- <span style="color:#D9660B">**Write**</span> a collection that keeps only the unique entries from a duplicated list.
- <span style="color:#D9660B">**Classify**</span> the plain Python values hidden inside a block of JSON text.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> dictionaries, safe lookups, membership tests, tuples and unpacking, sets, and JSON.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

A phone's contacts app holds thousands of names. Type the first three letters of a name, and the right contact appears instantly. The app never checks every single contact one by one to find it.

A <span style="color:#D9660B">**dictionary**</span> is what makes that possible in code. It is a collection that stores each value under its own label. That label pulls the value out directly, with no searching needed.

In your course, this same labelled-lookup idea applies directly. You will pull one learner's score out of hundreds, instantly, by their ID.

> <span style="color:#2F7DDE">**Think about it:**</span> if every contact had to be checked one by one, how much slower would typing a name feel?

---

### <span style="color:#2F7DDE">The Contact Book Puzzle</span>

A phone stores four saved contacts.

| Saved as | Phone number |
|:------:|:----------:|
| Priya | 98214-xxxxx |
| Dev | 99001-xxxxx |
| Zara | 90112-xxxxx |
| Arjun | 97765-xxxxx |

<span style="color:#D9660B">**What you want to happen:**</span>

- Typing "Zara" pulls up her number directly, without checking Priya, Dev, or Arjun first.
- Typing a name that was never saved shows "not found," instead of crashing the app.
- Two accidental duplicate entries for the same person collapse into one.

Here is how it might start. You do not need to understand it yet.

```python
contacts = {"Priya": "98214", "Dev": "99001"}
print(contacts["Dev"])
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - Could checking "is Zara saved?" be answered without reading every other name first?
> - If "Priya" were saved twice by mistake, how would the phone know to keep only one?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. Why is looking a contact up by name faster than checking every saved contact in order?**
Hint: think about what a label-based lookup skips entirely.

**2. What should happen when someone types a name that was never saved?**
Hint: consider what a safe lookup should return instead of crashing.

**3. If a contact list has the same name saved twice, how would you reduce it to one entry?**
Hint: think about a collection that only ever keeps unique values.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**What everyday app on your phone is secretly built on looking values up by label instead of scrolling?**</span>
>
> And what would break if it had to scan everything instead?
