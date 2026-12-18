# <font color='#1d4ed8'>Lecture Script: Prompting Patterns: Chaining, Critique and Personas</font>

---

## <font color='blue'>Topics and LO Levels</font>

> <font color="red">**🎯 Instructor Note**</font> The level of each LO comes from the LO bank. **Level 3 (Apply)**: learners do it themselves today, in their own AI tool.

| Topic | LO_ID | Learning objective | Level | Type |
|:-:|:--|:--|:-:|:-:|
| 1 | PROMPT-008 | Apply role prompting to set the vocabulary and depth of an answer | 3 | Apply |
| 2 | PROMPT-013 | Apply self-correction by asking the model to critique and revise its own output | 3 | Apply |
| 3 | PROMPT-023 | Apply prompt chaining so one prompt's output becomes the next prompt's input | 3 | Apply |
| 4 | PROMPT-017 | Build a reusable prompt template with named placeholders for the variable inputs | 3 | Apply |

Not today's LOs, so mention only briefly: combining all four patterns on one job (shown once in the Closing), and grounding a prompt in a pasted document (Session 2.2).

---

## <font color='blue'>Agenda</font>

The lecture runs as four topics. Each topic ends with an **optional** quiz, which is not counted in the planned minutes; use it if time allows. The content below is planned for 104 minutes (about 87%). The remaining 16 minutes are buffer time, so planned content plus buffer makes the full 120 minutes.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Tell the AI who it is and who it's talking to | Apply role prompting to set the vocabulary and depth of an answer | 22 |
| 2 | Make it check its own work | Apply self-correction by asking the model to critique and revise its own output | 22 |
| 3 | Pass one answer into the next prompt | Apply prompt chaining so one prompt's output becomes the next prompt's input | 24 |
| 4 | Freeze your best prompt as a template | Build a reusable prompt template with named placeholders for the variable inputs | 24 |
| — | Closing: Outcome & Summary | | 12 |
| | **Planned content** | | **104** |
| — | Buffer: edge cases and doubts, picked by the IM | | 16 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: every LO today is level 3, so each topic has a timed student try in the learner's own tool. Chaining and templates get slightly more time because learners run two prompts or three fills. The 16-minute buffer has no set content. Use it for edge cases and doubts you choose, as they come up during the session. If it isn't needed, finish with open doubts.

---

## <font color='blue'>Scenario</font>

Meera, who runs Chai Adda (three chai stalls in Pune), can now write a four-part prompt and pick the right tool. But every Monday she still writes the same kinds of messages from scratch, and accepts whatever the first answer is.

| Today | Goal |
|:--|:--|
| Monday mornings go on retyping prompts for a client update, a supplier order and a social post, then fixing the first draft by hand | Four repeatable patterns: a persona for the right voice, a self-check against her own rules, a chain for multi-step jobs, and a template she fills in each week |

> <font color="red">**🎯 Instructor Note**</font> Learners know the four prompt elements (Session 1.1) and zero-shot vs few-shot (Session 1.2). Reference them by name; don't reteach. All outputs vary between runs, so narrate the pattern, not the exact words.

---

## <font color='blue'>Problem Statement</font>

Chai Adda now supplies chai to a corporate client, Kalyani Tech Park's cafeteria. After every Monday meeting, Meera writes a follow-up email from her rough notes. It takes her 40 minutes, and last week she sent the wrong delivery date.

> <font color='purple'>**Can Meera get that weekly email right, in her own voice, in under 5 minutes?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "Which single pattern would save Meera the most time on a message she writes every week?" Options: A persona / A self-check / A chain / A template. Give learners 30 seconds. Reveal in the Closing: all four help, but a template is what makes it repeatable.

---

## <font color='blue'>What We Will Use</font>

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | ChatGPT, a persona line | Same question, two roles, two very different answers |
| 2 | Claude, a numbered standard | Draft → critique against named rules → revise |
| 3 | Gemini, then Claude | Step 1's output becomes step 2's input, with a check in between |
| 4 | A template with [PLACEHOLDERS] | Fixed instructions; only the bracketed values change |

> <font color='#b45309'>**Watch out for**</font>
> - A persona line needs two parts: **who the AI is** and **who it's talking to**.
> - "Critique it" on its own gets vague praise. Name the standard, point by point.
> - In a chain, check each output before you paste it into the next prompt. An error in step 1 carries forward.
> - A template has no use if a placeholder is left unfilled. Search for "[" before sending.
> - Self-critique catches format and rule slips. It doesn't replace checking facts (Session 1.2).

---

## <font color='blue'>How: Walking Through Meera's Monday Messages</font>

```mermaid
flowchart LR
    A["Topic 1<br>Persona"] --> B["Topic 2<br>Self-critique"]
    B --> C["Topic 3<br>Chaining"]
    C --> D["Topic 4<br>Template"]
    D --> F["Closing<br>The 5-minute weekly email"]
    style A fill:#dcfce7,stroke:#16a34a
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#dcfce7,stroke:#16a34a
    style D fill:#dcfce7,stroke:#16a34a
    style F fill:#fee2e2,stroke:#dc2626
```

> <font color="red">**🎯 Instructor Note**</font> All four boxes are green because every topic is level 3: learners run the pattern themselves in their own tool.

---

## <font color='blue'>Topic 1: Tell the AI Who It Is and Who It's Talking To</font> `22 min`

> **PROMPT-008 · Level 3.** By the end, every learner has asked one question under two roles and can point to a real difference in vocabulary or depth.

> <font color='purple'>**Last session, few-shot examples showed the model *what* format to copy. What changes if you tell it *who* to be?**</font>

### <font color='green'>Example: GST input tax credit, two ways</font>

**Predict before running: Which answer will Meera understand on the first read?**

> <font color="red">**🎯 Instructor Note**</font> Run both prompts yourself in ChatGPT; learners only watch. Ask learners in chat afterwards: "Which words appeared in A but not in B?"

```text
Prompt A:
You are a senior tax lawyer writing for other tax professionals.
Explain GST input tax credit in 4 sentences.
```

```text
Expected pattern:
A dense 4-sentence answer with terms like "inward supplies", "eligible ITC",
"Section 16 of the CGST Act" and the conditions for claiming credit.
```

```text
Prompt B:
You are a friendly chartered accountant talking to the owner of a small chai
stall who has just registered for GST. Explain GST input tax credit in
4 sentences with one rupee example.
```

```text
Expected pattern:
Plain words and an example such as: "If you paid ₹180 GST when buying tea and
milk, and collected ₹300 GST from customers, you pay only the ₹120 difference."
Few or no section numbers.
```

> <font color='green'>**Result**</font> **Role-based prompting** (a persona) tells the model which expert to act as and who the audience is, so it sets the vocabulary and depth to match. The question never changed; only the persona line did.

> <font color='#b45309'>**Common mistake**</font> Writing only the role ("You are an expert accountant"). Without the audience, the model still guesses how deep to go. Always add "…talking to [who]".

### <font color='green'>Student try</font> `6 min`

Pick one idea from Meera's world, or from your own job: "profit margin", "EMI", "FSSAI licence" or "UPI settlement". Ask any AI tool to explain it twice in 3 sentences: once as an expert to other experts, once as a mentor to a first-time stall owner. Post both persona lines and one difference you noticed.

> <font color="red">**🎯 Instructor Note**</font> This checks PROMPT-008: one question under two roles, and the learner must name a concrete difference. Sample solution:

```text
Persona 1: You are a bank loan officer writing for other loan officers.
           Explain EMI in 3 sentences.
Persona 2: You are a patient mentor talking to a first-time chai stall owner
           taking a ₹2,00,000 loan. Explain EMI in 3 sentences with a rupee example.
```

```text
Difference to look for:
Persona 1 uses words like "amortisation", "principal component" and "reducing balance".
Persona 2 uses "fixed monthly payment" and a rupee example, with no jargon.
```

> <font color="red">**🎯 Instructor Note**</font> Reject "the second one was better" as the difference. Ask for a word or an idea that appears in one answer and not the other.

### <font color='purple'>Quiz 1 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Which persona line is strongest for explaining a refund policy to elderly customers new to online ordering?

**Options:**
- A) "You are an expert."
- B) "You are a customer-support lead."
- C) "You are a patient customer-support lead explaining to an elderly customer who has never ordered online."
- D) "Explain the refund policy simply."

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: no role detail and no audience.
- **B)** Wrong: it has a role but no audience, so the depth is still a guess.
- **C)** Correct: it names both who the AI is and who it is talking to.
- **D)** Wrong: this is a task with a constraint, not a persona.

---

## <font color='blue'>Topic 2: Make It Check Its Own Work</font> `22 min`

> **PROMPT-013 · Level 3.** Every learner produces a first answer, a critique turn against named rules, and a revised answer that fixes what the critique found.

> <font color='purple'>**In Session 1.2, first answers overran the word limit and drifted from the format. What if the model checked its own draft before you read it?**</font>

### <font color='green'>Example: the new-outlet announcement</font>

**Predict before running: Will the first draft be under 120 words with at most 3 hashtags?**

> <font color="red">**🎯 Instructor Note**</font> Run this yourself in Claude; learners only watch. Keep both steps in the same chat.

```text
Step 1 (draft):
Write an Instagram post announcing that Chai Adda is opening its fourth outlet,
near Kalyani Tech Park in Pune, on 5 January.
```

```text
Expected pattern:
150 to 250 words, often 6 or more hashtags, phrases like "thrilled to announce"
or "game-changer", and no concrete reason to visit.
```

```text
Step 2 (critique, then revise):
Critique your post against this standard:
1. Under 120 words.
2. Includes the date and the location.
3. Gives one concrete reason to visit (use a placeholder like [OFFER] if you don't know it).
4. No more than 3 hashtags.
5. No phrases like "thrilled to announce" or "game-changer".
List each point as PASS or FAIL with a reason. Then write a revised post that passes all five.
```

```text
Expected pattern:
A 5-line PASS / FAIL list (usually FAIL on length, hashtags and clichés), then a
shorter post under 120 words with the date, the location, an [OFFER] placeholder
and at most 3 hashtags.
```

```mermaid
flowchart LR
  D["1. Draft"] --> C["2. Critique against<br/>named rules"]
  C --> R["3. Revised version"]
  R -. "optional second pass" .-> C
```

> <font color='green'>**Result**</font> The **self-critique pattern** asks the model to review its own output against an explicit standard, mark each point PASS or FAIL, and then revise. It caught its own clichés only because the standard named them.

> <font color='#b45309'>**Common mistake**</font> Typing "make it better". With no standard, the model returns mild praise and a near-identical draft. Number the rules so each one can PASS or FAIL.

> **Brief mention (1 min).** Self-critique catches format and rule slips. It can still miss a wrong fact, so Session 1.2's fact-check stays your job.

### <font color='green'>Student try</font> `6 min`

Ask any tool for a 3-line message telling Chai Adda's regulars that the Kothrud stall will be closed on Sunday. Then, in the same chat, ask it to critique the message against 3 rules of your choice and revise. For example: says which stall and which day, names the nearest open stall, under 40 words.

> <font color="red">**🎯 Instructor Note**</font> This checks PROMPT-013: the learner must show the first answer, the critique turn and a revised answer that fixes each FAIL. Sample critique prompt:

```text
Critique your message against:
1. Names the stall (Kothrud) and the day (Sunday).
2. Names the nearest open stall (Baner).
3. Under 40 words.
Mark each PASS or FAIL with a reason, then give a revised message that passes all three.
```

```text
Expected pattern:
Rule 2 usually FAILs on the first draft, because the nearest stall wasn't in the
original request. The revised message adds "Our Baner stall is open as usual"
and stays under 40 words.
```

> <font color="red">**🎯 Instructor Note**</font> If a learner's revision still fails a rule, that's a useful teaching moment: run a second critique pass, as the dotted arrow shows.

### <font color='purple'>Quiz 2 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Why does a self-critique prompt list numbered rules instead of saying "improve this"?

**Options:**
- A) Numbered lists use fewer tokens
- B) The model can only check against what it's told, so named rules become specific PASS / FAIL checks
- C) The model refuses to revise without a list
- D) Numbered rules make the model fact-check against the internet

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: token count isn't the reason.
- **B)** Correct: explicit rules turn a vague request into checks it can mark and fix.
- **C)** Wrong: it will revise anyway, just vaguely.
- **D)** Wrong: self-critique checks against your rules, not against outside sources.

---

## <font color='blue'>Topic 3: Pass One Answer into the Next Prompt</font> `24 min`

> **PROMPT-023 · Level 3.** Every learner runs a two-step chain in which step 2 uses step 1's output as its input, and checks that output in between.

> <font color='purple'>**Meera's follow-up email has two jobs: pull the facts out of messy notes, then write a polite email. Should one prompt do both?**</font>

### <font color='green'>Example: meeting notes → facts → client email</font>

**Predict before running: If step 1 gets a date wrong and nobody checks, what happens in step 2?**

> <font color="red">**🎯 Instructor Note**</font> Run step 1 in Gemini and step 2 in Claude yourself; learners only watch. Stop between the steps and check step 1's output against the notes on screen. That pause is the point.

```text
Step 1 (Gemini): extract
From these meeting notes, list the decisions and the action items (with owner and
date) as two bullet lists. Don't add anything that isn't in the notes.

Notes: met Kalyani Tech Park cafeteria team 15 Dec. agreed daily supply goes up
from 300 to 400 cups from 5 Jan. Meera to send revised price sheet by 19 Dec.
client to confirm new delivery gate by 22 Dec. billing stays monthly.
```

```text
Expected output 1:
Decisions: daily supply rises from 300 to 400 cups from 5 Jan; billing stays monthly.
Action items: Meera: send revised price sheet by 19 Dec;
              Client: confirm new delivery gate by 22 Dec.
```

```text
Step 2 (Claude): write, using only output 1
You are a small-business owner writing to a corporate client. Using only the
decisions and action items below, write a follow-up email to the Kalyani Tech Park
cafeteria team. Subject line, under 150 words, action items as a short list.

[paste output 1 here]
```

```text
Expected pattern:
A short email with a subject like "Summary and next steps: 15 Dec meeting",
the 400-cup change from 5 Jan, monthly billing, and a two-item action list
with owners and dates.
```

```mermaid
flowchart LR
  P1["Prompt 1: extract<br/>facts"] --> O1["Output 1:<br/>bullet lists"]
  O1 --> CK{"Check against<br/>the notes"}
  CK --> P2["Prompt 2: write<br/>the email"]
  P2 --> O2["Final email"]
```

> <font color='green'>**Result**</font> **Prompt chaining** splits a job into smaller prompts, where one prompt's output is pasted in as the next prompt's input. Each step is small enough to check, and each step can use a different tool.

> <font color='#b45309'>**Common mistake**</font> Pasting step 1's output into step 2 without reading it. If step 1 says "500 cups", the email says 500 cups. The check between steps is what makes chaining safer than one giant prompt.

> **Brief mention (1 min).** One giant prompt ("read my notes and write the email") often mixes discussion with decisions, drops a date or invents an owner, and gives you no checkpoint to catch it. Mention this; don't run it.

### <font color='green'>Student try</font> `8 min`

Build a two-step chain about something you know well.
- Step 1: ask any tool for "5 key points about [your topic] for a complete beginner". Read the 5 points and fix any that are wrong.
- Step 2: in a **new** prompt, paste those 5 points and ask: "Turn these 5 points into a 3-question quiz with answers. Use only these points."

Post step 1's output and step 2's quiz.

> <font color="red">**🎯 Instructor Note**</font> This checks PROMPT-023: step 2's quiz must be built only from step 1's 5 points. Sample solution, on "making cutting chai":

```text
Step 1 output (checked):
1. Boil water and milk in roughly equal parts.
2. Add tea leaves once it boils.
3. Crush ginger or cardamom for flavour.
4. Add sugar to taste while it simmers.
5. Strain and serve in small glasses ("cutting").
```

```text
Step 2 output (pattern):
Q1. When do you add the tea leaves? A: Once the water and milk boil.
Q2. Name one spice you can crush for flavour. A: Ginger or cardamom.
Q3. Why is it called "cutting" chai? A: It's served in small glasses.
```

> <font color="red">**🎯 Instructor Note**</font> If a quiz question isn't in the 5 points, the learner wrote one prompt with two jobs, or let step 2 add new content. Ask them to point to the step-1 line each question came from.

### <font color='purple'>Quiz 3 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** In a chain, step 1 lists the wrong delivery date and you don't notice. What happens in step 2?

**Options:**
- A) Step 2 spots and fixes it automatically
- B) The wrong date carries into the final email
- C) Step 2 refuses to run
- D) Nothing; step 2 ignores dates

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: step 2 treats its input as correct, especially when told "use only the items below".
- **B)** Correct: each output becomes the next input, so errors flow forward unless you check in between.
- **C)** Wrong: it runs normally, with the wrong date.
- **D)** Wrong: it uses the dates it is given.

---

## <font color='blue'>Topic 4: Freeze Your Best Prompt as a Template</font> `24 min`

> **PROMPT-017 · Level 3.** Every learner builds a template with named placeholders and fills it with three different sets of values, with no placeholder left unfilled.

> <font color='purple'>**Next Monday there will be new notes and maybe a new client. Should Meera retype the step-2 prompt from memory?**</font>

### <font color='green'>Example: the weekly follow-up template</font>

**Predict before running: Which parts of the step-2 prompt change each week, and which never change?**

> <font color="red">**🎯 Instructor Note**</font> Show the template on screen, then fill it yourself in ChatGPT; learners only watch.

```text
You are a small-business owner writing to a corporate client.

Task: Write a meeting follow-up email to [CLIENT_NAME].
Context: The meeting was on [MEETING_DATE]. Use only the decisions and action
items below. Don't add anything else.
[DECISIONS_AND_ACTIONS]
Format: Subject line, a 2-sentence summary, then action items as a list with
owner and due date.
Constraints: Under [WORD_LIMIT] words. Tone: [TONE].
Before answering, check that every date and owner matches the input exactly.
```

| Placeholder | This week's value |
|:--|:--|
| [CLIENT_NAME] | Kalyani Tech Park cafeteria team |
| [MEETING_DATE] | 15 Dec |
| [DECISIONS_AND_ACTIONS] | The checked output 1 from Topic 3 |
| [WORD_LIMIT] | 120 |
| [TONE] | warm and professional |

```text
Expected pattern:
A follow-up email under 120 words, with the subject line, the 400-cup change
from 5 Jan, and the two action items with the right owners and dates.
```

| Template part | Comes from |
|:--|:--|
| Persona line | Topic 1 |
| Task, context, format, constraints | Session 1.1 |
| Named [PLACEHOLDERS] | This topic |
| "Before answering, check…" line | Topic 2 |

> <font color='green'>**Result**</font> A **reusable prompt template** is a tested prompt with fixed instructions and named placeholders in square brackets, which you replace with new values each time. Rules that apply every week stay fixed; only what changes becomes a placeholder.

> <font color='#b45309'>**Common mistake**</font> Leaving a placeholder unfilled. The model may write "[CLIENT_NAME]" into the email, or invent a name. Use UPPERCASE_WITH_UNDERSCORES so placeholders stand out, and search for "[" before sending.

### <font color='green'>Student try</font> `8 min`

Write a template for a message you send again and again: a supplier order, a weekly status update, a leave request or a customer reply. It must have at least 3 named placeholders. Fill it with **three different sets of values**, run each one, and post the template plus one of the outputs.

> <font color="red">**🎯 Instructor Note**</font> This checks PROMPT-017: the template is rendered with three different inputs, and every placeholder is filled each time. Sample solution:

```text
You are Chai Adda's owner writing to a supplier on WhatsApp.
Task: Place this week's order with [SUPPLIER_NAME].
Context: Deliver to the [STALL_NAME] stall by [DELIVERY_DAY].
Order: [ITEMS_AND_QUANTITIES]
Format: 3 short lines, ending with "Please confirm."
Constraints: Under 50 words. Polite. No prices.
```

| Fill | [SUPPLIER_NAME] | [STALL_NAME] | [DELIVERY_DAY] | [ITEMS_AND_QUANTITIES] |
|:-:|:--|:--|:--|:--|
| 1 | Shree Dairy | Kothrud | Monday | 60 litres of milk |
| 2 | Assam Leaf Traders | Baner | Wednesday | 8 kg of CTC tea |
| 3 | Pune Packaging Co. | Kalyani Tech Park | Friday | 2,000 paper cups |

> <font color="red">**🎯 Instructor Note**</font> Check two things: each of the three outputs has no leftover "[", and the fixed rules (under 50 words, no prices, "Please confirm.") hold in all three. If a learner's template only works for one fill, a value is probably hard-coded in the fixed text.

### <font color='purple'>Quiz 4 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** In the follow-up template, why is [TONE] a placeholder while "Use only the decisions and action items below" is fixed text?

**Options:**
- A) Placeholders must always be about style
- B) Tone can change from client to client, but "use only the input" is a rule for every email
- C) Fixed text is ignored by the model
- D) There is no reason; either would work

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: placeholders can be any value that changes: names, dates, quantities.
- **B)** Correct: what changes becomes a placeholder; what must always hold stays fixed.
- **C)** Wrong: the fixed instructions are what give every output the same quality.
- **D)** Wrong: making the rule a placeholder would let someone leave it out.

---

## <font color='blue'>Closing: Outcome & Summary</font> `12 min`

Back to the problem: can Meera get her weekly client email right, in her own voice, in under 5 minutes? We answer it using each topic once.

> <font color='purple'>**1. How does she get her voice, not a lawyer's? (Topic 1)**</font>

The persona line: "a small-business owner writing to a corporate client".

> <font color='purple'>**2. How does she stop a wrong date going out again? (Topics 2 and 3)**</font>

Split the job into a chain (extract, then write), check step 1 against the notes, and end the prompt with a self-check line: "check that every date and owner matches the input exactly."

> <font color='purple'>**3. How does she avoid retyping it every week? (Topic 4)**</font>

She saves the step-2 prompt as a template and fills five placeholders each Monday.

| Monday task | Before | With the patterns |
|:--|:--|:--|
| Pull facts from the notes | Mixed into one long prompt | Step 1 of a chain, checked against the notes |
| Write the email | Retyped from memory | Template with 5 placeholders |
| Voice | Generic | Persona line in the template |
| Wrong-date risk | Found by the client | Caught at the check between steps, and by the self-check line |
| Time | 40 minutes | About 5 minutes: paste notes, check, fill, send |

### <font color='green'>Outcome</font>

> <font color='green'>**Therefore,**</font> yes. A two-step chain with a check in between catches the wrong date. A template with a persona line and a self-check line gives Meera her own voice every week. And filling five placeholders replaces 40 minutes of retyping. No single pattern does it alone; together they turn a weekly chore into a routine.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll: most learners usually pick the template. Point out that the template works because it already contains the persona and the self-check, and because the chain's step 1 feeds it checked facts.

> **Brief mention (1 min).** Pick patterns by need: persona for voice, chaining for multi-step work, self-critique for a quality bar, templates for repetition.

### <font color='green'>Summary</font>

| Learning objective | Level | Takeaway |
|:--|:-:|:--|
| Role prompting (PROMPT-008) | 3 | Name who the AI is **and** who it's talking to; that one line sets vocabulary and depth |
| Self-critique (PROMPT-013) | 3 | Draft, critique against numbered rules (PASS / FAIL), then revise |
| Prompt chaining (PROMPT-023) | 3 | Each output becomes the next input; check it in between |
| Reusable template (PROMPT-017) | 3 | Fixed instructions plus [NAMED_PLACEHOLDERS]; fill them all, every time |
| **Practical value** | | A tested template with a persona and a self-check turns a repeated task into a 5-minute job with the same quality every time |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
