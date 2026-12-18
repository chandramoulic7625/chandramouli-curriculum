# <font color='#1d4ed8'>Lecture Script: Your AI Toolkit: What to Use When</font>

---

## <font color='blue'>Topics and LO Levels</font>

> <font color="red">**🎯 Instructor Note**</font> The level of each LO comes from the LO bank. **Level 4 (Analyze)**: learners examine evidence themselves and reach a finding. **Level 2 (Understand)**: learners explain, compare or classify; no hands-on task. **Level 1 (Remember)**: you show it and check it with one line in the room.

| Topic | LO_ID | Learning objective | Level | Type |
|:-:|:--|:--|:-:|:-:|
| 1 | PROMPT-040 | Classify a work task into the AI tool category that suits it: writing, research, images, presentations or productivity | 2 | Understand |
| 2 | PROMPT-041 | Compare the output of one task run through three AI tools and name the trade-off of each | 2 | Understand |
| 3 | AIBIZ-018 | Classify an AI vendor's claim as backed by verifiable evidence or as an unverifiable superlative | 2 | Understand |
| 4 | PROMPT-003 | Compare zero-shot and few-shot prompting by the task types each suits | 2 | Understand |
| 5 | LLMEVAL-015 | Analyze a generated answer to identify hallucinated entities and citations | 4 | Analyze |
| 6 | ETHICS-040 | Identify information unsafe to paste into a public AI chatbot | 1 | Remember |

> <font color="red">**🎯 Instructor Note**</font> PROMPT-040, PROMPT-041, AIBIZ-018 and ETHICS-040 are new codes that are not in the LO bank yet. Their levels come from how the bank levels the same verb everywhere else: classify and compare are always level 2, and identify is always level 1.

Not today's LOs, so mention only briefly: training-data settings in each tool, image and slide tools beyond a one-line example, and role prompting (Session 2.1).

---

## <font color='blue'>Agenda</font>

The lecture runs as six topics. Each topic ends with an **optional** quiz, which is not counted in the planned minutes; use it if time allows. The content below is planned for 104 minutes (about 87%). The remaining 16 minutes are buffer time, so planned content plus buffer makes the full 120 minutes.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Pick the tool from the output you need | Classify a work task into the AI tool category that suits it | 14 |
| 2 | One task, three tools | Compare the output of one task run through three AI tools and name the trade-off of each | 16 |
| 3 | Reading a new tool's homepage | Classify an AI vendor's claim as backed by verifiable evidence or as an unverifiable superlative | 12 |
| 4 | Asking with or without examples | Compare zero-shot and few-shot prompting by the task types each suits | 16 |
| 5 | Catching made-up names and citations | Analyze a generated answer to identify hallucinated entities and citations | 26 |
| 6 | What never goes into a chatbot | Identify information unsafe to paste into a public AI chatbot | 8 |
| — | Closing: Outcome & Summary | | 12 |
| | **Planned content** | | **104** |
| — | Buffer: edge cases and doubts, picked by the IM | | 16 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: Topic 5 is the only level 4 LO, so it gets the most minutes and the only timed student try. Topics 1 to 4 are level 2: learners classify and compare, then explain. Topic 6 is level 1 and short on purpose. The 16-minute buffer has no set content. Use it for edge cases and doubts you choose, as they come up during the session. If it isn't needed, finish with open doubts.

---

## <font color='blue'>Scenario</font>

Meera, who runs Chai Adda (three chai stalls in Pune), now knows how an LLM works from last session. But she uses ChatGPT for everything, even for things it isn't good at.

| Today | Goal |
|:--|:--|
| One chatbot for every job, any new tool her nephew recommends, and copy-paste of whatever comes back | The right kind of tool for each job, a 5-minute test for any new tool, and a habit of checking names and sources before using them |

> <font color="red">**🎯 Instructor Note**</font> Last session ended with Meera's made-up poster citations. Reference next-token prediction and hallucination by name only; don't reteach them. Keep ChatGPT, Claude, Gemini and Perplexity (free plans) open in four tabs.

---

## <font color='blue'>Problem Statement</font>

Meera's nephew sends her a link: "BrewBot AI: the world's most accurate AI for cafés. Paste in your customer list and it writes personal offers for everyone!"

> <font color='purple'>**Should Meera sign up for BrewBot and paste in her customer list?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "Should Meera paste her 120-customer list (names and phone numbers) into BrewBot?" Options: Yes, it saves time / Yes, if it really is the most accurate / No. Give learners 30 seconds. Reveal in the Closing, after Topics 3 and 6.

---

## <font color='blue'>What We Will Use</font>

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | Perplexity, a six-task table | Choose the tool category from the output you need |
| 2 | ChatGPT, Claude and Gemini | One identical prompt, scored on the same five criteria |
| 3 | A list of BrewBot's homepage claims | Sort claims into "I can check this" and "marketing" |
| 4 | ChatGPT | The same feedback tagged with and without examples |
| 5 | Gemini, Perplexity, Google search | Underline every name, number, citation and link, and check each one |
| 6 | A "would you paste it?" poll | Spot data that must never go into a public chatbot |

> <font color='#b45309'>**Watch out for**</font>
> - The **output** you need picks the tool category, not the tab you happen to have open.
> - A tool comparison is only fair if every tool gets the **identical** prompt.
> - "Best", "most accurate" and "revolutionary" are not evidence. A number with a named source is.
> - Few-shot examples set the format, but an unclear case can still get the wrong label.
> - A link or citation is only checked once you have opened it and seen it says what was claimed.
> - Live outputs won't match the sample responses in this script word for word.

---

## <font color='blue'>How: Walking Through Meera's Toolkit</font>

```mermaid
flowchart LR
    A["Topic 1<br>Tool categories"] --> B["Topic 2<br>One task, three tools"]
    B --> C["Topic 3<br>Vendor claims"]
    C --> D["Topic 4<br>Zero-shot vs few-shot"]
    D --> E["Topic 5<br>Catch made-up items"]
    E --> G["Topic 6<br>Never paste this"]
    G --> F["Closing<br>Should Meera use BrewBot?"]
    style A fill:#fef3c7,stroke:#d97706
    style B fill:#fef3c7,stroke:#d97706
    style C fill:#fef3c7,stroke:#d97706
    style D fill:#fef3c7,stroke:#d97706
    style E fill:#dbeafe,stroke:#2563eb
    style G fill:#f3f4f6,stroke:#6b7280
    style F fill:#fee2e2,stroke:#dc2626
```

> <font color="red">**🎯 Instructor Note**</font> Amber boxes are level 2 topics, where learners classify, compare and explain. The blue box is level 4, where learners examine an answer themselves and find what's made up. The grey box is level 1.

---

## <font color='blue'>Topic 1: Pick the Tool from the Output You Need</font> `14 min`

> **PROMPT-040 · Level 2.** Learners must be able to place a work task in the right tool category and say which output decided it.

> <font color='purple'>**Last session we said every LLM is a next-token predictor. If they all work the same way, why are there hundreds of AI tools?**</font>

### <font color='green'>Example: six of Meera's tasks</font>

**Predict before revealing: Which of Meera's tasks needs a tool that searches the live web?**

> <font color="red">**🎯 Instructor Note**</font> Share the table with the last two columns hidden. Reveal one row at a time after learners answer in chat.

| Category | Typical job | Example tools (free tiers vary) |
|:--|:--|:--|
| Writing | Draft, rewrite, summarise, change tone | ChatGPT, Claude, Gemini |
| Research | Answers with linked sources from the live web | Perplexity, Gemini with Google Search |
| Images | Create or edit a picture from a description | ChatGPT image generation, Gemini, Canva AI |
| Presentations | Turn an outline into slides | Gamma, Canva |
| Productivity | AI inside your own email, docs and sheets | Gemini in Google Workspace, Copilot in Microsoft 365 |

| Meera's task | Best-fit category | What decided it |
|:--|:--|:--|
| Rewrite a sharp reply to an angry customer politely | Writing | Output is text she'll edit |
| Find this year's GST rate on packaged tea, with a source | Research | Needs a current fact and a link |
| Make a poster image for the new ginger chai | Images | Output is a picture |
| Turn her 1-page franchise plan into 8 slides | Presentations | Output is a slide deck |
| Summarise the last 20 supplier emails in her Gmail | Productivity | Needs access to her own inbox |
| Draft 5 interview questions for a new stall manager | Writing | Output is text she'll edit |

> <font color="red">**🎯 Instructor Note**</font> Run this yourself in Perplexity; learners only watch. Point at the numbered source links.

```text
Prompt:
What is the current GST rate on packaged tea in India? Give the source.
```

```text
Expected pattern:
A short answer with the rate and numbered source links beside or below it.
The exact rate depends on the current GST schedule.
```

> <font color='green'>**Result**</font> An **AI tool category** is a group of tools built for one kind of output. The output picks the category: words, sourced facts, a picture, slides, or help inside your own apps.

### <font color='green'>Say it in two sentences</font>

> <font color='green'>**The explanation learners should be able to give**</font> Many AI tools share similar models inside, but each is built and connected for a different output. So I start from the output I need (text, sourced facts, an image, slides or help in my own apps) and pick the category that makes it.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners to classify, with a reason: (a) a logo idea for Chai Adda, (b) a summary of today's Google Meet notes in Docs, (c) which phones launched in India last week, with links. Expected: (a) Images, (b) Productivity, (c) Research.

> <font color='#b45309'>**Common mistake**</font> Asking a writing chatbot for "the latest" numbers. Without live search it may answer from old training data, with no link to check.

### <font color='purple'>Quiz 1 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Meera wants a summary of the 15 supplier invoices sitting in her Google Drive. Which category fits best?

**Options:**
- A) Writing
- B) Research
- C) Images
- D) Productivity

**Correct Answer:** D

**Explanation:**
- **A)** Wrong: a writing chatbot can't see her Drive unless she uploads every file.
- **B)** Wrong: research tools search the public web, not her private files.
- **C)** Wrong: the output is a summary, not a picture.
- **D)** Correct: the task needs AI inside her own apps, with access to her own files.

---

## <font color='blue'>Topic 2: One Task, Three Tools</font> `16 min`

> **PROMPT-041 · Level 2.** Learners must be able to compare three outputs of one identical prompt and name one trade-off for each tool.

> <font color='purple'>**ChatGPT, Claude and Gemini all landed in the "Writing" row. Are they interchangeable?**</font>

### <font color='green'>Example: the late-delivery email</font>

**Predict before running: Will all three tools stay under 120 words?**

> <font color="red">**🎯 Instructor Note**</font> Run this yourself; learners only watch. Paste the identical prompt into all three tabs.

```text
Prompt (identical in all three tools):
Task: Write a polite email to a corporate client explaining that their order of
200 chai flasks for an office event will arrive 2 days late.
Context: The delay is due to a supplier strike. The client is a long-term customer.
Format: Subject line plus no more than 3 short paragraphs.
Constraints: Under 120 words. Offer a 5% discount on this order.
Don't name or blame the supplier.
```

> <font color="red">**🎯 Instructor Note**</font> Fill this table live with the class (1 = poor, 3 = good). The scores below are only an example; score what your own outputs show.

| Criterion | ChatGPT | Claude | Gemini |
|:--|:-:|:-:|:-:|
| Followed the format (subject + up to 3 paragraphs) | 3 | 3 | 2 |
| Under 120 words | 3 | 2 | 3 |
| Tone fits a long-term client | 2 | 3 | 2 |
| Included the 5% discount | 3 | 3 | 3 |
| Didn't name the supplier | 3 | 3 | 3 |
| **Trade-off in one line** | Short and direct, a bit formal | Warmest tone, a little long | Concise, drifted from the format |

> <font color='green'>**Result**</font> All three emails are usable, but each wins and loses on different criteria. The "best" tool is the one that wins on the criteria this task cares about, and that can change next month.

### <font color='green'>Say it in two sentences</font>

> <font color='green'>**The explanation learners should be able to give**</font> A fair comparison sends the identical prompt to each tool and scores every output on the same criteria. Then I can name each tool's trade-off, such as "warmest tone but over the word limit", instead of calling one tool simply "better".

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners, "A friend says Claude is better than ChatGPT after asking Claude for an email and ChatGPT for a poem. What's wrong with that comparison?" Expected: the prompts were different, so the outputs can't be compared.

> <font color='#b45309'>**Common mistake**</font> Judging a tool on one run. Outputs vary between runs (last session's temperature), so look for a pattern, not a single lucky answer.

### <font color='purple'>Quiz 2 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Which comparison of AI tools is fair?

**Options:**
- A) Each tool gets a different prompt suited to it
- B) The same prompt goes to each tool, and every output is scored on the same criteria
- C) Each tool is judged by how fast its homepage loads
- D) Only the first tool's output is scored carefully

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: different prompts make the outputs impossible to compare.
- **B)** Correct: identical input and identical criteria are what make the trade-offs visible.
- **C)** Wrong: homepage speed says nothing about the output.
- **D)** Wrong: every output needs the same scoring.

---

## <font color='blue'>Topic 3: Reading a New Tool's Homepage</font> `12 min`

> **AIBIZ-018 · Level 2.** Learners must be able to label a vendor claim as verifiable or as an unverifiable superlative, and say what they would check.

> <font color='purple'>**BrewBot calls itself "the world's most accurate AI for cafés". How would Meera check that?**</font>

### <font color='green'>Example: BrewBot's homepage</font>

**Predict before revealing: Which of these claims could Meera actually check?**

> <font color="red">**🎯 Instructor Note**</font> BrewBot is a made-up tool. Show one claim at a time and poll the room.

| Claim | Verifiable or superlative? | What you could check |
|:--|:--|:--|
| "The world's most accurate AI for cafés." | Unverifiable superlative | Nothing: no test is named |
| "Rated 4.4 / 5 from 1,850 reviews on G2 (Nov 2026)." | Verifiable | Open G2 and look up the rating and count |
| "Revolutionary results, guaranteed." | Unverifiable superlative | No result or measure is named |
| "Used by 3 named café chains in Pune; case studies linked." | Verifiable | Open the case studies; contact the chains |
| "Trusted by thousands of businesses." | Unverifiable (vague) | No names and no source for the count |
| "Your data is never used for training; see section 4 of our privacy policy." | Verifiable | Read section 4 of the privacy policy |

> <font color='green'>**Result**</font> A **verifiable claim** names something you can check: a number with a source, a named customer, a report or a policy section. An **unverifiable superlative** is praise like "best" or "most accurate" with nothing behind it.

### <font color='green'>Say it in two sentences</font>

```mermaid
flowchart LR
  C["Vendor claim"] --> Q{"Can I name what<br/>I would check?"}
  Q -- Yes --> V["Verifiable<br/>→ go check it"]
  Q -- No --> U["Unverifiable superlative<br/>→ ignore until tested"]
```

> <font color='green'>**The explanation learners should be able to give**</font> If a claim names evidence I can go and look at, it's verifiable, and I should check it. If I can't name what I'd check, it's a superlative, so I treat it as marketing until my own test proves otherwise.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners about "Our AI cuts menu-writing time by 40%, based on a study of 120 café owners, method linked." Expected: verifiable, because it names a number, a sample size and a method you can open.

> **Brief mention (1 min).** For any new tool, also check what the free plan limits, and whether the privacy policy lets it train on your data. These aren't today's LOs, so don't spend longer.

### <font color='purple'>Quiz 3 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Which claim is verifiable?

**Options:**
- A) "The smartest AI assistant on the planet"
- B) "10x better than every competitor"
- C) "SOC 2 Type II certified; report available on request"
- D) "Loved by users everywhere"

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: "smartest" names no test.
- **B)** Wrong: no task, measure or competitor is named.
- **C)** Correct: it names a specific certification and a report you can ask for.
- **D)** Wrong: no number, names or source.

---

## <font color='blue'>Topic 4: Asking With or Without Examples</font> `16 min`

> **PROMPT-003 · Level 2.** Learners must be able to compare zero-shot and few-shot prompting, and say which kind of task each suits.

> <font color='purple'>**Sometimes it's easier to *show* the model what you want than to describe it. When?**</font>

### <font color='green'>Example: tagging customer feedback</font>

**Predict before running: Without examples, will the model use Meera's own label names?**

> <font color="red">**🎯 Instructor Note**</font> Run both prompts yourself in ChatGPT; learners only watch.

```text
Zero-shot prompt:
Classify this customer feedback: "The QR code at the Kothrud stall never works,
so I had to pay cash."
```

```text
Sample response (wording will vary):
Category: Payment issue / Technical problem. Sentiment: Negative.
```

```text
Few-shot prompt:
Classify customer feedback using only these labels: SERVICE, PAYMENT, TASTE, PRAISE.
Answer with the label only.

Feedback: "Waited 20 minutes for one cup." -> SERVICE
Feedback: "Best cutting chai in Pune!" -> PRAISE
Feedback: "The chai was too sweet today." -> TASTE

Feedback: "The QR code at the Kothrud stall never works, so I had to pay cash." ->
```

```text
Expected:
PAYMENT
```

> <font color='green'>**Result**</font> Without examples, the model invents its own label names and layout. With three examples, it copies Meera's exact labels and answers with the label only.

### <font color='green'>Say it in two sentences</font>

| | Zero-shot | Few-shot |
|:--|:--|:--|
| What you give | Instruction only | Instruction + 2 to 5 worked examples |
| Best for | Common tasks: summarise, translate, explain, draft | Your own labels, a strict format, a house style |
| Effort | Low | Medium: you write the examples |
| Risk | The model guesses your format | The model may copy quirks of the examples too closely |

> <font color='green'>**The explanation learners should be able to give**</font> Zero-shot gives only an instruction, which works when the model already knows what a good answer looks like, like summarising or translating. Few-shot adds a few worked examples, which works when I need my own labels, format or style that the model can't guess.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners, "Meera wants 50 menu descriptions in her exact 3-line style, ending with the same tagline. Zero-shot or few-shot, and why?" Expected: few-shot, because a house format is easier to show than describe.

> <font color='#b45309'>**Common mistake**</font> Thinking examples guarantee the right label. Feedback that mentions two things ("the QR code was slow and the chai was cold") can still get either label. Add an example of that case, or a clear rule.

### <font color='purple'>Quiz 4 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Which task most needs few-shot prompting?

**Options:**
- A) Translate a menu into Hindi
- B) Summarise a news article
- C) Tag 200 reviews with Chai Adda's own five category codes
- D) Explain what GST is

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: translation is a common task the model already does well zero-shot.
- **B)** Wrong: summarising is common, so an instruction is usually enough.
- **C)** Correct: custom codes are a format the model can't guess, so examples help most.
- **D)** Wrong: explaining a well-known idea works zero-shot.

---

## <font color='blue'>Topic 5: Catching Made-Up Names and Citations</font> `26 min`

> **LLMEVAL-015 · Level 4.** By the end, every learner has examined an AI answer, marked each made-up name, citation or link, and stated how they found out.

> <font color='purple'>**Last session the model invented citations for Meera's poster. Today: given any answer, how do you find exactly which parts are made up?**</font>

### <font color='green'>Example: underline, then check</font>

**Predict before running: In a 4-sentence company profile, which part is most likely to be wrong?**

> <font color="red">**🎯 Instructor Note**</font> Run this yourself in Gemini or ChatGPT; learners only watch. Then work through the checklist on screen.

```text
Prompt:
Write a 4-sentence profile of Infosys, including when it was founded, by whom,
where it is headquartered, and one quote from its founder with the source.
```

```text
Expected pattern:
A fluent 4-sentence profile. Well-known facts are usually right: founded in 1981,
founders including N. R. Narayana Murthy, headquarters in Bengaluru. The quote and
its "source" are the high-risk items: they may be paraphrased, misattributed or invented.
```

```mermaid
flowchart LR
  A["AI answer"] --> U["Underline names, numbers,<br/>dates, quotes, citations, links"]
  U --> C["Check each against<br/>a trusted source"]
  C --> K["Keep: confirmed"]
  C --> X["Fix or remove:<br/>not found or doesn't match"]
```

| Item underlined | Trusted source to check | Typical result |
|:--|:--|:--|
| Founded 1981 | Infosys website, "About us" | Confirmed |
| Founders named | Infosys website or annual report | Confirm each name; remove any not listed |
| HQ Bengaluru | Infosys website | Confirmed |
| Founder quote and its source | Search the exact quote, in quotation marks, and open the named source | Often not found word for word → remove it |

> <font color='green'>**Result**</font> Checking for hallucinations means pulling out every checkable item and confirming each one against an original source. The famous facts survive; the quote and its source are where invention hides.

### <font color='green'>Extending it: a citation is only checked once you open it</font>

> <font color="red">**🎯 Instructor Note**</font> Ask Perplexity one of the underlined questions, then open its first source link live. Show that the page does (or doesn't) say what the answer claims. A link that exists but says something different is still a failed check.

> <font color='#b45309'>**Common mistake**</font> Seeing a link and counting the claim as checked. A real link can lead to a page that doesn't support the claim, or to a page that doesn't exist.

### <font color='green'>Student try</font> `8 min`

Here is an answer an AI tool gave Meera for a poster. Mark every name, number, citation and link. For each one, write **Confirmed**, **Not found** or **Doesn't match**, and how you found out.

```text
"India's tea industry is overseen by the Tea Board of India, set up in 1954 and
headquartered in Kolkata. Assam grows about half of India's tea. A 2021 study by
Dr Ritu Khanna in the Indian Journal of Beverage Science found that two cups of
masala chai a day improve memory by 23%. You can read it at
teaboardindia.org/chai-memory-study."
```

> <font color="red">**🎯 Instructor Note**</font> This checks LLMEVAL-015: learners must mark each made-up item **and** say how they found it. The Tea Board's own site is teaboard.gov.in. Answer:

| Item | Verdict | How to find out |
|:--|:--|:--|
| Tea Board of India, set up 1954 | Confirmed | Tea Board website (teaboard.gov.in): set up under the Tea Act, 1953 |
| Headquartered in Kolkata | Confirmed | Tea Board website |
| Assam grows about half of India's tea | Confirmed (approximately) | Tea Board production figures |
| Dr Ritu Khanna, 2021 study | Not found | No such author or study in a Google Scholar search |
| *Indian Journal of Beverage Science* | Not found | No journal of that name in a search |
| "Improves memory by 23%" | Not found | The claimed source doesn't exist, so nothing supports it |
| teaboardindia.org/chai-memory-study | Doesn't match | The real Tea Board site is teaboard.gov.in; this address doesn't belong to it |

> <font color="red">**🎯 Instructor Note**</font> Strong answers notice the pattern: the well-known facts are right, and everything specific about the "study" (the author, journal, number and link) is invented together. Accept "Assam grows about half" as confirmed if the learner found a figure near 50%.

### <font color='purple'>Quiz 5 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** An AI answer includes a citation with a working link. What must you do before you count it as checked?

**Options:**
- A) Nothing: a working link proves the citation is real
- B) Open the page and confirm it says what the answer claims
- C) Ask the same AI tool whether the link is correct
- D) Check that the link starts with https

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: a real page can still say something different from the claim.
- **B)** Correct: the check is whether the source supports the claim, not just whether it loads.
- **C)** Wrong: the same tool can confidently repeat its own mistake.
- **D)** Wrong: https is about a secure connection, not about the content.

---

## <font color='blue'>Topic 6: What Never Goes into a Chatbot</font> `8 min`

> **ETHICS-040 · Level 1.** Learners must be able to point out the items that must never be pasted into a public AI chatbot.

> <font color='purple'>**BrewBot wants Meera's customer list. What should never leave her phone?**</font>

### <font color='green'>Example: would you paste it?</font>

> <font color="red">**🎯 Instructor Note**</font> Poll each row (Yes / No) before revealing.

| Item | Safe to paste into a public chatbot? | Why |
|:--|:-:|:--|
| Meera's own draft Instagram caption | Yes | It will be public anyway |
| A customer's name, phone number and complaint | No | Someone else's personal data |
| Her UPI PIN, "to check it's strong" | No | Passwords, PINs and OTPs are never shared with any tool |
| Next month's unannounced price list | No | Confidential business information |
| A public FSSAI notice she wants summarised | Yes | Already public |
| Her Aadhaar or PAN number | No | Government ID: identity theft risk |

> <font color='green'>**Result**</font> Never paste anything you wouldn't post publicly. If you need help with a customer reply, replace the personal details with placeholders like [CUSTOMER] and [ORDER-ID], and fill them in yourself afterwards.

> <font color="red">**🎯 Instructor Note**</font> One-line check: "Name two kinds of information that must never go into a public chatbot." Expected: any two of passwords, PINs or OTPs, government IDs, bank details, other people's personal data, health records, confidential company information.

> **Brief mention (1 min).** Free chat tools may use conversations to improve their models, depending on your settings. An employer's AI policy always overrides personal preference.

### <font color='purple'>Quiz 6 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Which is safe to paste into a public chatbot?

**Options:**
- A) A customer's phone number, to draft a reply to them
- B) The text of a public government notice
- C) Your net-banking password
- D) Your company's unreleased sales numbers

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: it's someone else's personal data. Use a placeholder instead.
- **B)** Correct: it's already public.
- **C)** Wrong: credentials are never shared with any tool.
- **D)** Wrong: confidential company information.

---

## <font color='blue'>Closing: Outcome & Summary</font> `12 min`

Back to the problem: should Meera sign up for BrewBot and paste in her customer list? We answer it using each topic once.

> <font color='purple'>**1. Is BrewBot even the right kind of tool? (Topics 1 and 2)**</font>

Writing personal offers is a writing task. Meera can test BrewBot against ChatGPT, Claude and Gemini with one identical prompt before switching.

> <font color='purple'>**2. Is "the world's most accurate AI for cafés" a reason to trust it? (Topic 3)**</font>

No. It is an unverifiable superlative: no test, number or source is named.

> <font color='purple'>**3. Does she need examples to get her style? (Topic 4)**</font>

Yes. Her own offer style is best shown with 2 or 3 past offers (few-shot), not described.

> <font color='purple'>**4. What must she check, and what must she never paste? (Topics 5 and 6)**</font>

Every name, price and link in each offer before it goes out. And never the customer list itself: names and phone numbers are other people's personal data.

```text
Safer prompt Meera can use in any writing tool:
Task: Write a Diwali offer message for a regular customer.
Context: Chai Adda, Pune. Regulars get 1 free cutting chai with every 5.
Format: 3 short lines, like these two examples:
  "Hi [NAME]! Your 5th chai is on us this week. See you at Kothrud!"
  "Hi [NAME]! Rainy day? Your next cutting chai is free. Chai Adda"
Constraints: Keep [NAME] as a placeholder. Under 30 words. No prices.
```

### <font color='green'>Outcome</font>

| Question | Answer for Meera |
|:--|:--|
| Which tool category? | Writing, tested side by side on her real task |
| Trust the homepage? | Only the claims she can check |
| Zero-shot or few-shot? | Few-shot, with 2 of her past offers |
| What to check before sending? | Every name, number, price and link |
| Paste the customer list? | **No**: use a [NAME] placeholder and fill it in herself |

> <font color='green'>**Therefore,**</font> Meera doesn't need BrewBot to get personal offers. A writing tool she has already tested, a few-shot prompt with placeholders, and a quick check of every specific detail give her the same result without handing over 120 customers' phone numbers.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll next to the Outcome table: the right answer was "No". Ask anyone who chose "Yes, if it really is the most accurate" what evidence they would now ask BrewBot for.

### <font color='green'>Summary</font>

| Learning objective | Level | Takeaway |
|:--|:-:|:--|
| Tool categories (PROMPT-040) | 2 | The output you need picks the category: writing, research, images, presentations or productivity |
| One task, three tools (PROMPT-041) | 2 | Identical prompt, same criteria, then name each tool's trade-off |
| Vendor claims (AIBIZ-018) | 2 | If you can't name what you'd check, it's a superlative |
| Zero-shot vs few-shot (PROMPT-003) | 2 | Zero-shot for common tasks; few-shot for your own labels, format or style |
| Catching hallucinations (LLMEVAL-015) | 4 | Underline every name, number, citation and link; check each against an original source |
| Never paste (ETHICS-040) | 1 | Passwords, IDs, bank details, other people's data and confidential business information stay out |
| **Practical value** | | The right tool, a fair test and a 2-minute check turn AI from a risk into a time-saver |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
