## <span style="color:#2F7DDE">Variables and Condition Logic in Colab</span>

### <span style="color:#2F7DDE">Mental Map</span>

```mermaid
%%{init: {'flowchart': {'nodeSpacing': 45, 'rankSpacing': 55, 'padding': 20}}}%%
flowchart TB
  CUR["<b>Current Session</b><br/>Variables and Condition Logic in Colab"]
  Q["<b>The Big Question</b><br/><i>How can three lines of code make a decision the way you do?</i>"]
  CV["<b>Course use case</b><br/>Code a chai shop bill rule: bills of ₹500 or more get ₹50 off"]
  RL["<b>Real-world example</b><br/>An auto-rickshaw fare that adds a night charge after 11 pm"]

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

Have you ever wondered how a fare app knows to charge you more after 11 pm?

By the end of this session, you will be able to:

- <span style="color:#D9660B">**Name**</span> your values clearly, like the distance of a ride or the fare for each kilometre.
- <span style="color:#D9660B">**Classify**</span> values such as 4.5, "Swargate" and True as a whole number, a decimal, text or a yes-or-no.
- <span style="color:#D9660B">**Use**</span> a notebook cell to run your first lines of code, with notes beside them.
- <span style="color:#D9660B">**Demonstrate**</span> how the text "12" becomes the number 12 that you can add.
- <span style="color:#D9660B">**Calculate**</span> a fare with plus, minus, times and divide, including the change left over.
- <span style="color:#D9660B">**Write**</span> a fare rule that adds ₹20 only when a ride is late and longer than 2 km.

> <span style="color:#2F7DDE">**Topics you will meet:**</span> Colab cells, variables, data types, type conversion, arithmetic, comparison and logic, and if/else.
>
> Join the session to learn each of these in detail.

---

### <span style="color:#2F7DDE">Why You Are Learning This Topic</span>

You step out of Swargate bus stand at 11:30 pm. The auto driver checks the meter and says ₹117.50. You do the maths in your head. The ride was 4.5 km, at ₹30 to start and ₹15 a kilometre. That makes ₹97.50, so where did the extra ₹20 come from?

A <span style="color:#D9660B">**variable**</span> means a named box that holds one value, like the distance of a ride.

Every data task in this course starts with values stored and tested this way.

> <span style="color:#2F7DDE">**Think about it:**</span> What rule must the meter follow to decide when to add the extra ₹20?

---

### <span style="color:#2F7DDE">The Auto Fare Puzzle</span>

Here are four rides from one evening in Pune.

| Ride | Distance (km) | Start time |
|:----:|:----:|:----:|
| Swargate to FC Road | 4.5 | 11:30 pm |
| Station to Kothrud | 7.0 | 9:15 pm |
| Deccan to Shivajinagar | 1.8 | 11:50 pm |
| Baner to Aundh | 3.2 | 10:05 pm |

<span style="color:#D9660B">**What you want to happen:**</span>

- The fare is ₹30 plus ₹15 for each kilometre.
- Rides after 11 pm that are longer than 2 km pay ₹20 more.
- The computer works out all four fares at once.

Here is how it might start. You do not need to understand it yet.

```python
distance_km = 4.5
fare = 30 + 15 * distance_km
print(fare)
```

> <span style="color:#D9660B">**Wonder about this:**</span>
>
> - How does the code know that 11:50 pm counts as late?
> - Why does the Deccan ride skip the extra ₹20?

---

### <span style="color:#2F7DDE">Think It Through</span>

There is no wrong first try. Keep your guesses for the session.

**1. What fare should the Station to Kothrud ride pay?**
Hint: Start with ₹30, then add ₹15 for each of the 7 kilometres.

**2. Which rides must pay the extra ₹20?**
Hint: Check two facts for each ride: the time and the distance.

**3. If a passenger pays with a ₹200 note for a ₹117.50 fare, how much change comes back?**
Hint: Take the fare away from the note.

---

### <span style="color:#2F7DDE">One Question to Carry Into the Session</span>

> <span style="color:#2F7DDE">**How would you tell a computer to charge the extra ₹20 only when both rules are true?**</span>
>
> What should it do when only one of the two rules is true?
