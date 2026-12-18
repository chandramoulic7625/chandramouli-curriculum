# <font color='#1d4ed8'>Lecture Script: How AI and LLMs Work with Prompts</font>

---

## <font color='blue'>Topics and LO Levels</font>

> <font color="red">**🎯 Instructor Note**</font> The level of each LO comes from the LO bank. **Level 2 (Understand)**: learners explain or predict it; no hands-on task. **Level 1 (Remember)**: you show it and check it with one line in the room.

| Topic | LO_ID | Learning objective | Level | Type |
|:-:|:--|:--|:-:|:-:|
| 1 | MLFOUND-001 | Compare AI, machine learning and generative AI by what each term covers | 2 | Understand |
| 2 | LLM-001 | Describe next-token prediction as the mechanism that produces an LLM response | 2 | Understand |
| 2 | LLM-011 | Predict how raising temperature changes the variability of an output | 2 | Understand |
| 3 | LLM-003 | Describe how a tokenizer splits text into subword tokens | 2 | Understand |
| 3 | LLM-006 | Explain what a context window limits and what counts against it | 2 | Understand |
| 4 | LLM-029 | Explain why a model can produce fluent text that is factually wrong | 2 | Understand |
| 5 | PROMPT-001 | State the four elements of a well-formed prompt: task, context, format and constraints | 1 | Remember |

Not today's LOs, so mention only briefly: setting temperature through an API, how models are trained, and checking an answer against a trusted source (Session 1.2's LO).

---

## <font color='blue'>Agenda</font>

The lecture runs as five topics. Each topic ends with an **optional** quiz, which is not counted in the planned minutes; use it if time allows. The content below is planned for 104 minutes (about 87%). The remaining 16 minutes are buffer time, so planned content plus buffer makes the full 120 minutes.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Which box is it in? AI, ML or GenAI | Compare AI, machine learning and generative AI by what each term covers | 18 |
| 2 | One token at a time, and the temperature dial | Describe next-token prediction as the mechanism that produces an LLM response<br>Predict how raising temperature changes the variability of an output | 22 |
| 3 | Tokens and the context window | Describe how a tokenizer splits text into subword tokens<br>Explain what a context window limits and what counts against it | 22 |
| 4 | Fluent but wrong | Explain why a model can produce fluent text that is factually wrong | 18 |
| 5 | The four parts of a good prompt | State the four elements of a well-formed prompt: task, context, format and constraints | 12 |
| — | Closing: Outcome & Summary | | 12 |
| | **Planned content** | | **104** |
| — | Buffer: edge cases and doubts, picked by the IM | | 16 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: every LO today is level 1 or 2, so there are no timed student tries. Learners predict, explain and label. The minutes go to live demos in ChatGPT, Claude and Gemini, and to room checks where 2 or 3 learners explain in their own words. Topic 5 is short on purpose, because learners only need to state the four elements. The 16-minute buffer has no set content. Use it for edge cases and doubts you choose, as they come up during the session. If it isn't needed, finish with open doubts.

---

## <font color='blue'>Scenario</font>

Chai Adda, a three-outlet chai stall in Pune, has started using free AI chat tools for its posters, WhatsApp messages and Instagram captions. The owner, Meera, uses them every day but can't explain what they are doing.

| Today | Goal |
|:--|:--|
| Meera types one-line requests, gets a different answer every time, and copies whatever comes back onto posters | Meera knows what kind of tool she is using, why answers change, when not to trust them, and how to write a request that gets a usable answer |

> <font color="red">**🎯 Instructor Note**</font> This is the first academic session after the Virtual Inaugural, so there is no earlier session to link to. Open with a 1-minute welcome. Keep ChatGPT, Claude and Gemini (free plans) open in three tabs, and rotate the demos across them.

---

## <font color='blue'>Problem Statement</font>

Meera wants a poster that says "Science says chai helps you score better in exams". She asks an AI tool for research papers to quote, and it returns three neat citations with authors, years and journals.

> <font color='purple'>**Can Meera print those citations on her poster?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "The AI gave 3 citations with authors, years and journals. How many of them are real papers?" Options: All 3 / 1 or 2 / None / Can't tell without checking. Give learners 30 seconds to respond in chat. Reveal in the Closing after Topic 4's live check.

---

## <font color='blue'>What We Will Use</font>

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | A five-row classification table | Places everyday systems in the AI, ML or GenAI box |
| 2 | ChatGPT, the Regenerate (↻) button | Shows that every answer is built one predicted token at a time, with some randomness |
| 3 | GPT-4o's tokenizer splits, a token budget table | Shows what a token is and what fills a context window |
| 4 | Gemini or ChatGPT, then a Google search | Shows a confident answer with nothing real behind it |
| 5 | Claude, a vague prompt and a four-part prompt | Shows what each of task, context, format and constraints adds |

> <font color='#b45309'>**Watch out for**</font>
> - Every GenAI tool is ML, and every ML system is AI, but not the other way round.
> - The model does not look its answer up. It predicts the next token, over and over.
> - A token is not always a word. Rare words, names and Hindi text use more tokens.
> - Everything counts against the context window: hidden instructions, earlier chat, pasted files, your prompt **and** the reply.
> - A confident, well-formatted answer is no evidence that it is true.
> - Live outputs won't match the sample responses in this script word for word. Narrate the pattern, not the wording.

---

## <font color='blue'>How: Walking Through Meera's AI Tools</font>

```mermaid
flowchart LR
    A["Topic 1<br>AI, ML or GenAI?"] --> B["Topic 2<br>Next token and temperature"]
    B --> C["Topic 3<br>Tokens and context window"]
    C --> D["Topic 4<br>Fluent but wrong"]
    D --> E["Topic 5<br>Four parts of a prompt"]
    E --> F["Closing<br>Can Meera print it?"]
    style A fill:#fef3c7,stroke:#d97706
    style B fill:#fef3c7,stroke:#d97706
    style C fill:#fef3c7,stroke:#d97706
    style D fill:#fef3c7,stroke:#d97706
    style E fill:#f3f4f6,stroke:#6b7280
    style F fill:#fee2e2,stroke:#dc2626
```

> <font color="red">**🎯 Instructor Note**</font> Amber boxes are level 2 topics, where learners explain or predict. The grey box is level 1, where learners state the four elements. There are no green (level 3) boxes today.

---

## <font color='blue'>Topic 1: Which Box Is It In? AI, ML or GenAI</font> `18 min`

> **MLFOUND-001 · Level 2.** Learners must be able to place a named system in the AI, ML or GenAI box and say why, by what it does: follows rules, predicts a label, or creates something new.

> <font color='purple'>**Meera's billing app, her Gmail spam folder and ChatGPT are all called "AI". Are they the same kind of thing?**</font>

### <font color='green'>Example: five systems, three boxes</font>

**Predict before revealing: Which of these five systems creates something that didn't exist before?**

> <font color="red">**🎯 Instructor Note**</font> Share the table with the last column hidden. Ask for answers in chat, then reveal row by row.

```mermaid
flowchart TB
  subgraph AI["Artificial Intelligence: any 'smart' behaviour"]
    R["Rule-based systems<br/>e.g. a calculator, a tax table"]
    subgraph ML["Machine Learning: learns patterns from data"]
      P["Predictive ML<br/>e.g. spam filter, loan score"]
      subgraph GEN["Generative AI: creates new content"]
        G["LLMs: ChatGPT, Claude, Gemini<br/>image generators"]
      end
    end
  end
```

| System | What it does | Innermost box |
|:--|:--|:--|
| Chai Adda's billing app adding ₹40 + ₹25 | Follows fixed arithmetic rules | AI (rule-based): no learning from data |
| Gmail moving a supplier offer to Spam | Learned from millions of labelled emails | Machine learning: predicts a label |
| Instagram choosing which reels to show Meera | Learned from viewing history | Machine learning: predicts a ranking |
| ChatGPT drafting Meera's Diwali offer message | Writes a paragraph that didn't exist before | Generative AI |
| Gemini making an image of "a chai stall on Mars" | Makes a new image | Generative AI |

> <font color='green'>**Result**</font> Only the last two create something new. The question to ask is: "Does this system follow rules, predict, or create?"

### <font color='green'>Extending it: ask the model to explain itself</font>

> <font color="red">**🎯 Instructor Note**</font> Run this yourself in ChatGPT; learners only watch.

```text
Prompt:
Write one sentence a 10-year-old would understand that explains the difference
between a spam filter and ChatGPT.
```

```text
Sample response (wording will vary):
A spam filter only decides whether an email is junk or not, but ChatGPT can
write a brand-new message for you.
```

> <font color='green'>**Result**</font> The model's own answer uses the same test: one system decides, the other creates.

### <font color='green'>Say it in two sentences</font>

| Box | What it does | Chai Adda example |
|:--|:--|:--|
| AI (rule-based) | Follows rules a person wrote | Billing app |
| Machine learning | Learns from past data and predicts a label or number | Spam filter, reel ranking |
| Generative AI | Learns from data and creates new text, images or code | ChatGPT writing the offer message |

> <font color='green'>**The explanation learners should be able to give**</font> AI is the biggest box: any system that does something we'd call smart, even with fixed rules. Machine learning is the part of AI that learns from data to predict, and generative AI is the part of machine learning that creates new content.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners to place these and give a reason: (a) Google Maps estimating arrival time from traffic history, (b) a microwave that stops after 60 seconds, (c) Claude writing a birthday poem. Expected: (a) ML, (b) AI rule-based, (c) GenAI.

> <font color='#b45309'>**Common mistake**</font> Calling every "smart" product generative AI. A bank's fraud alert learns from data and predicts a label, so it is machine learning, not GenAI.

### <font color='purple'>Quiz 1 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** A bank app flags a card payment as "possibly fraud" based on your past spending. Which is its innermost box?

**Options:**
- A) AI (rule-based)
- B) Machine learning
- C) Generative AI
- D) None of these; it isn't AI

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: it learned from past spending data rather than only following hand-written rules.
- **B)** Correct: it learns patterns from data and predicts a label (fraud or not).
- **C)** Wrong: it doesn't create new content; it labels a payment.
- **D)** Wrong: predicting from learned patterns is machine learning, which sits inside AI.

---

## <font color='blue'>Topic 2: One Token at a Time, and the Temperature Dial</font> `22 min`

> **LLM-001 and LLM-011 · Level 2.** Learners must be able to describe how an LLM builds a reply, and predict, before running, whether an output will vary more or less.

> <font color='purple'>**When Meera asks ChatGPT for a tagline, it doesn't look one up. So where does the sentence come from?**</font>

### <font color='green'>Example: the phone keyboard, scaled up</font>

**Predict before revealing: For "The capital of France is", which next word gets the highest score?**

```mermaid
flowchart LR
  A["Prompt:<br/>'The capital of France is'"] --> B["Model scores every<br/>possible next token"]
  B --> C["Paris 93.6%<br/>Lyon 4.7%<br/>a 1.7%"]
  C --> D["Pick one token<br/>(temperature decides how)"]
  D --> E["Append it and repeat<br/>until done"]
  E --> B
```

#### <font color='#c2410c'>Step Explanation</font>

- **Box 1–2** The model reads everything so far and gives every possible next token a score.
- **Box 3** The scores become probabilities. "Paris" is most likely, but not the only option.
- **Box 4** One token is picked. **Temperature** controls how adventurous that pick is.
- **Box 5** The token is added to the text and the loop runs again. A long answer is hundreds of these small picks.

> <font color='green'>**Result**</font> **Next-token prediction** means the model repeatedly predicts the most likely next piece of text, adds it, and predicts again. It works like a phone keyboard's suggestion bar, trained on a huge amount of text.

### <font color='green'>Extending it: what the temperature dial changes</font>

> <font color='purple'>**If we turn the temperature up, does "Paris" become more likely or less likely?**</font>

> <font color="red">**🎯 Instructor Note**</font> Show this table yourself. Learners only need the pattern, not the formula. The numbers are the softmax of three example scores (Paris 5.0, Lyon 2.0, "a" 1.0) divided by the temperature.

| Next token | Temperature 0.5 (low) | Temperature 1.0 (default) | Temperature 2.0 (high) |
|:--|:-:|:-:|:-:|
| Paris | 99.7% | 93.6% | 73.6% |
| Lyon | 0.25% | 4.7% | 16.4% |
| a | 0.03% | 1.7% | 10.0% |

> <font color='green'>**Result**</font> At low temperature, "Paris" wins almost every time. At high temperature, roughly 1 time in 4 the model starts with something else. "More creative" just means less likely tokens get picked more often.

### <font color='green'>Extending it: see the variation live</font>

**Predict before running: If you regenerate a tagline twice, will you get the same tagline?**

> <font color="red">**🎯 Instructor Note**</font> Run this yourself in ChatGPT; learners only watch. The free chat apps have no temperature slider, so Regenerate (↻) shows the sampling instead. Ask for a prediction in chat before each run.

```text
Prompt 1:
Give me a tagline for Chai Adda, a neighbourhood chai stall in Pune. One line only.
(click ↻ twice)

Prompt 2:
What is 12 × 15? Reply with just the number.
(click ↻ once)
```

```text
Sample responses (wording will vary):
Prompt 1: "Every cup, a little conversation." / "Brewed fresh, served with a smile."
          / "Your daily dose of adda."
Prompt 2: 180 / 180
```

> <font color='green'>**Result**</font> The tagline changes every time, because many next tokens are reasonable. The sum gives 180 both times, because one next token is overwhelmingly likely.

> **Brief mention (1 min).** Developers using a model through its API, not the free chat apps, can set the temperature number directly. Learners don't need this today.

### <font color='green'>Say it in two sentences</font>

| Setting | What happens to each pick | Good for |
|:--|:--|:--|
| Low temperature | Almost always the most likely token | The same product description for 500 menu items |
| High temperature | Less likely tokens picked more often | 10 different poster taglines to choose from |

> <font color='green'>**The explanation learners should be able to give**</font> An LLM writes a reply by predicting the next token from probabilities, adding it, and repeating until it stops. Raising the temperature spreads those probabilities out, so the same prompt gives more varied answers.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask learners to predict first, then try it. In any tool, they send "Suggest a name for Chai Adda's new ginger chai. One name only." and regenerate twice. Ask 2 or 3 learners: "Did you predict the names would differ? Why did they?" Expected: yes, because each run samples a different next token.

> <font color='#b45309'>**Common mistake**</font> "I sent the same prompt twice and got different answers, so the tool is broken." It isn't broken. Each run samples its tokens, so the wording varies.

### <font color='purple'>Quiz 2 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** A developer needs the same description generated for 500 menu items, with as little variation as possible. What temperature should they choose?

**Options:**
- A) High, so the model is more creative
- B) Low, so the model almost always picks the most likely token
- C) It doesn't matter; temperature only changes the length
- D) Exactly 1.0, the default

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: high temperature increases variation, the opposite of what's needed.
- **B)** Correct: low temperature makes each pick almost always the most likely token, so outputs stay consistent.
- **C)** Wrong: temperature changes how random each token pick is, not the length.
- **D)** Wrong: the default still allows noticeable variation, as the 93.6% / 4.7% / 1.7% row shows.

---

## <font color='blue'>Topic 3: Tokens and the Context Window</font> `22 min`

> **LLM-003 and LLM-006 · Level 2.** Learners must be able to describe a word being split into tokens, and name what counts against the context window.

> <font color='purple'>**In Topic 2, "Paris" was one token. Is "Bengaluru" one token too?**</font>

### <font color='green'>Example: real token splits</font>

**Predict before revealing: Which of these uses the most tokens: "cat", "unbelievable" or "Bengaluru"?**

> <font color="red">**🎯 Instructor Note**</font> These are real splits from GPT-4o's tokenizer (`o200k_base`). Claude and Gemini use their own tokenizers, so their splits differ. Present this as "one model's bricks", not the only answer.

| Text | Tokens (GPT-4o) | Count |
|:--|:--|:-:|
| `cat` | `cat` | 1 |
| `chai` | `chai` | 1 |
| `masala chai` | `mas` · `ala` · ` chai` | 3 |
| `unbelievable` | `un` · `bel` · `ievable` | 3 |
| `Bengaluru` | `B` · `eng` · `al` · `uru` | 4 |
| `Tokenization rocks!` | `Token` · `ization` · ` rocks` · `!` | 4 |

#### <font color='#c2410c'>Step Explanation</font>

- **Row 1–2** Common words are one token each.
- **Row 3** The space before "chai" is part of the token " chai".
- **Row 4–5** Rarer words, and names the tokenizer saw less often, are built from smaller pieces.
- **Row 6** Punctuation is its own token.

> <font color='green'>**Result**</font> A **tokenizer** splits text into tokens: whole words, pieces of words, spaces or punctuation, from a fixed vocabulary. It works like a Lego set: common shapes are one brick, rare shapes are built from several.

### <font color='green'>Extending it: what fills the context window?</font>

> <font color='purple'>**Meera pastes a 6-page franchise agreement and asks for a summary. What else is the model holding in its memory at the same time?**</font>

```mermaid
flowchart LR
  subgraph CW["Context window: one fixed token budget"]
    S["Hidden system<br/>instructions"] --> H["Earlier chat turns"] --> F["Pasted file text"] --> P["Your new prompt"] --> R["The reply being written"]
  end
```

> <font color="red">**🎯 Instructor Note**</font> Use the rule of thumb for English: about 100 tokens ≈ 75 words, so tokens ≈ words × 1.33.

| Item in the conversation | Words | Approx. tokens |
|:--|:-:|:-:|
| 6-page franchise agreement pasted in | 3,000 | 4,000 |
| Ten earlier chat turns | 1,500 | 2,000 |
| Meera's new question | 30 | 40 |
| The summary she wants | 600 | 800 |
| **Total that must fit** | **5,130** | **6,840** |

> <font color='green'>**Result**</font> The **context window** is the most tokens a model can consider at once. Everything in the box shares one budget, including the reply the model is still writing.

### <font color='green'>Extending it: watch the model forget</font>

> <font color="red">**🎯 Instructor Note**</font> Run this yourself in Claude; learners only watch. If you don't have time to fill a long chat, describe step 2 instead of doing it.

```text
Message 1:  My new outlet's code name is BLUE HERON. Just reply "Noted."
Message 2:  (paste a very long article, or describe 50 more long messages)
Message 3:  What was my new outlet's code name?
```

```text
Expected pattern:
Short chat: "Your outlet's code name is BLUE HERON."
Very long chat: the model may say it doesn't know, or guess, because
message 1 no longer fits in what it can see.
```

### <font color='green'>Say it in two sentences</font>

| Idea | Meera's version |
|:--|:--|
| Token | "Bengaluru" is 4 tokens to GPT-4o, not 1 word |
| What counts against the window | Hidden instructions, earlier chat, the pasted agreement, her question and the summary |
| What happens when it's full | The oldest parts drop out and the model "forgets" them |

> <font color='green'>**The explanation learners should be able to give**</font> The model reads and writes in tokens, which can be whole words or pieces of words, so rare words and names use more of them. Its context window is one fixed budget of tokens that must hold the hidden instructions, the earlier chat, any pasted file, the new prompt and the reply.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners, "Meera pastes a 40-page report and asks for a 2-page summary. Name two things that count against the window besides the report." Expected: any two of her prompt, the earlier chat, hidden instructions and the summary itself.

> <font color='#b45309'>**Common mistake**</font> Giving a key instruction in message 1 of a 60-message chat and expecting it to still be followed. Restate key instructions in the current prompt, or start a new chat with a short summary.

### <font color='purple'>Quiz 3 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Which of these does **NOT** count against a model's context window?

**Options:**
- A) The reply the model is writing
- B) Text from a file you uploaded in this chat
- C) A message you sent in a different chat last week
- D) Hidden system instructions from the app

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: the reply shares the same token budget as everything else.
- **B)** Wrong: uploaded file text is read into the window.
- **C)** Correct: a separate chat isn't part of this conversation, so it isn't in this window.
- **D)** Wrong: hidden instructions take up tokens even though you can't see them.

---

## <font color='blue'>Topic 4: Fluent but Wrong</font> `18 min`

> **LLM-029 · Level 2.** Learners must be able to explain, in about three sentences, why a model can write a confident answer that is false.

> <font color='purple'>**In Topic 2 the model chose "Paris" because it was the most likely token, not because it checked an atlas. What happens when the most likely-looking answer isn't true?**</font>

### <font color='green'>Example: Meera's poster citations</font>

**Predict before running: Will the model give real papers, or something that only looks real?**

> <font color="red">**🎯 Instructor Note**</font> Run this yourself in Gemini or ChatGPT; learners only watch. Then copy one title into Google Scholar live.

```text
Prompt:
List 3 peer-reviewed research papers, with authors, year and journal, about the
effect of masala chai on exam performance in Indian college students.
```

```text
Expected pattern (either is a teaching moment):
(a) Three neat citations with author names, years and journal titles. When you
    search for them, they don't exist or don't match.
(b) A newer model says it can't find such papers and suggests related real topics.
```

> <font color='green'>**Result**</font> If you got (a), the citations have exactly the right shape (author, year, journal) with nothing real behind them. If you got (b), praise it, then explain that more obscure topics and smaller models still invent citations.

### <font color='green'>Extending it: give the model permission to say "I don't know"</font>

```text
Prompt:
Same question, but only list papers you are confident exist. If you are not
sure any exist, say "I could not find verified papers" instead of guessing.
```

```text
Expected pattern:
The model hedges or says it can't verify such papers, often suggesting search
terms or related real research instead.
```

> <font color='green'>**Result**</font> One extra sentence changed the answer. That sentence is a constraint, which returns in Topic 5.

> **Brief mention (1 min).** Checking every claim against a trusted source is Session 1.2's LO. Today, learners only need to explain *why* the model can be wrong.

### <font color='green'>Say it in two sentences</font>

```mermaid
flowchart LR
  Q["Question about a rare<br/>or unknown fact"] --> M["Model predicts the most<br/>plausible-sounding tokens"]
  M --> A1["Matches the real world<br/>→ correct answer"]
  M --> A2["Plausible pattern, no real fact behind it<br/>→ hallucination"]
```

| Where hallucinations show up most | Why |
|:--|:--|
| Citations, links and page numbers | The format is easy to copy; the content isn't checked |
| Niche facts (a local award, a small shop's history) | Very little real text to learn from |
| Recent events | They happened after the model's training data |

> <font color='green'>**The explanation learners should be able to give**</font> A model writes the tokens that are most likely to come next, so it produces text that sounds right, not text it has checked. When it has no real fact to draw on, it still produces a fluent answer in the right format, which is called a hallucination. That's why a confident tone tells you nothing about whether it's true.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners, "Why can an LLM produce a fake citation that looks perfectly formatted?" Listen for "it predicts likely-looking text" and "it doesn't look things up".

> <font color='#b45309'>**Common mistake**</font> "It gave page numbers and a journal name, so it must be real." The format is the easiest part to predict. Only a search shows whether the paper exists.

### <font color='purple'>Quiz 4 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Why can an LLM state a wrong fact in a confident, polished sentence?

**Options:**
- A) It searches the internet and sometimes finds wrong pages
- B) It predicts likely-sounding text and doesn't check it against facts
- C) Someone programmed it to make mistakes on purpose
- D) The temperature was set to 0

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: a plain chat model writes from patterns it learned; it isn't looking pages up.
- **B)** Correct: it produces plausible next tokens, and plausible isn't the same as true.
- **C)** Wrong: hallucinations come from how prediction works, not from deliberate errors.
- **D)** Wrong: a low temperature makes answers consistent, not correct. A model can be consistently wrong.

---

## <font color='blue'>Topic 5: The Four Parts of a Good Prompt</font> `12 min`

> **PROMPT-001 · Level 1.** Learners must be able to name the four elements and spot which one is missing from a prompt.

> <font color='purple'>**In Topic 4, one extra sentence changed the answer. What else can Meera add to a request so she gets something usable first time?**</font>

### <font color='green'>Example: a vague prompt and a four-part prompt</font>

**Predict before running: Which prompt gives a message Meera could send without rewriting it?**

> <font color="red">**🎯 Instructor Note**</font> Run both yourself in Claude; learners only watch.

```text
Vague prompt:
Write about healthy chai.
```

```text
Four-part prompt:
Task: Write a WhatsApp message announcing Chai Adda's new jaggery chai.
Context: It goes to 120 regular customers in Pune who mostly order sugary chai.
I'm the owner, and I want it to feel friendly, not preachy.
Format: 4 short lines, then one question to start a conversation.
Constraints: Under 60 words. No health claims. At most one emoji.
```

```text
Sample responses (wording will vary):
Vague: a general essay about tea and health, usable by nobody in particular.
Four-part: a short, friendly 4-line message to regulars about the new jaggery
chai, ending with a question such as "Who's trying it this week?"
```

| Element | Question it answers | In Meera's prompt |
|:--|:--|:--|
| Task | What should the model do? | Write a WhatsApp announcement |
| Context | Who is it for, and why? | 120 regulars in Pune; friendly, not preachy |
| Format | What shape should the output take? | 4 short lines and one question |
| Constraints | What limits apply? | Under 60 words, no health claims, one emoji |

> <font color='green'>**Result**</font> The model only knows what's in its context window. Every missing element is a gap it fills with a generic guess.

> <font color="red">**🎯 Instructor Note**</font> One-line check: put up "Summarise this report in 5 bullet points under 100 words." Ask the room which element is missing. Expected: context (who the summary is for, and why).

> <font color='#b45309'>**Common mistake**</font> Writing only the task ("Write a report.") and then rewriting the generic result by hand. Adding context, format and constraints takes 30 seconds and saves the rewrite.

### <font color='purple'>Quiz 5 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** "Make a table of 5 Indian startups." Which two elements are most clearly missing?

**Options:**
- A) Task and format
- B) Context and constraints
- C) Format and constraints
- D) Task and context

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: the task (make a list) and the format (a table) are both given.
- **B)** Correct: there's no context (what the table is for) and no constraint (for example, only fintech startups founded after 2015).
- **C)** Wrong: the format is given as "a table".
- **D)** Wrong: the task is given.

---

## <font color='blue'>Closing: Outcome & Summary</font> `12 min`

Back to the problem: can Meera print the AI's three citations on her poster? We answer it using each topic once.

> <font color='purple'>**1. What kind of tool gave her the citations? (Topic 1)**</font>

Generative AI. It created new text; it didn't retrieve papers from a library.

> <font color='purple'>**2. How did it produce them? (Topics 2 and 3)**</font>

One predicted token at a time, from patterns it learned, with some randomness. The citations were built from tokens like "Sharma", " et", " al", "2019".

> <font color='purple'>**3. Why might they be wrong? (Topic 4)**</font>

Citations are a classic hallucination: the format is easy to predict, and a niche topic has little real text behind it.

> <font color='purple'>**4. What should she type instead? (Topic 5)**</font>

```text
Task: Find research on tea or caffeine and student concentration.
Context: For a café poster in Pune; I must not print anything untrue.
Format: A list of up to 3 papers, each with a link I can open.
Constraints: Only papers you are confident exist. If none, say
"I could not find verified papers". No claims about exam marks.
```

### <font color='green'>Outcome</font>

| Question | Answer for Meera |
|:--|:--|
| Is the tool looking facts up? | No. It predicts likely text |
| Will the same prompt give the same answer? | Not always. Each run samples its tokens |
| Can it forget her earlier instructions? | Yes, in a long chat, once they fall out of the context window |
| Can she print the citations as they are? | No. Not until each one is found in a real search |

> <font color='green'>**Therefore,**</font> Meera should not print the citations. A fluent, well-formatted answer from a next-token predictor is not evidence that a paper exists. A four-part prompt that allows "I don't know" makes a made-up answer less likely, and a quick search settles it.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll next to the Outcome table: the right answer was "Can't tell without checking". Ask anyone who chose "All 3" what made the citations look believable.

### <font color='green'>Summary</font>

| Learning objective | Level | Takeaway |
|:--|:-:|:--|
| AI vs ML vs GenAI (MLFOUND-001) | 2 | Ask "does it follow rules, predict, or create?" Every GenAI tool is ML, and every ML system is AI |
| Next-token prediction (LLM-001) | 2 | The model scores every possible next token, picks one, appends it, and repeats |
| Temperature (LLM-011) | 2 | Higher temperature spreads probability out, so the same prompt varies more |
| Tokenizer (LLM-003) | 2 | Common words are one token; rare words and names are split into pieces |
| Context window (LLM-006) | 2 | Hidden instructions, earlier chat, files, the prompt and the reply all share one budget |
| Hallucination (LLM-029) | 2 | It predicts plausible text, not checked facts, so it can be fluent and wrong |
| Four elements of a prompt (PROMPT-001) | 1 | Task, context, format, constraints |
| **Practical value** | | Knowing how the tool works tells you when to trust it, when to check it, and how to ask for what you need |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
