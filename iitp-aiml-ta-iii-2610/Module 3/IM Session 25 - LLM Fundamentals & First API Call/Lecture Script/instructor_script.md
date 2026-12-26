# <font color='#1d4ed8'>Lecture Script: LLM Fundamentals & First API Call</font>

---

## <font color='blue'>Topics and LO Levels</font>

> <font color="red">**🎯 Instructor Note**</font> The level of each LO comes from the LO bank. **Level 5 (Evaluate)**: learners choose a model and defend the choice with numbers. **Level 3 (Apply)**: learners write and run the code themselves today. **Level 2 (Understand)**: learners explain in their own words; no coding task.

| Topic | LO_ID | Learning objective | Level | Type |
|:-:|:--|:--|:-:|:-:|
| 1 | LLM-003 | Describe how a tokenizer splits text into subword tokens | 2 | Understand |
| 2 | LLM-006 | Explain what a context window limits and what counts against it | 2 | Understand |
| 3 | LLM-015 | Call a hosted LLM API, extracting the generated text from the response envelope | 3 | Apply |
| 4 | LLM-010 | Configure temperature, top-p and max tokens for a stated task | 3 | Apply |
| 5 | LLM-021 | Compute the cost of a single API call from input and output token prices | 3 | Apply |
| 6 | LLM-022 | Select a model for a stated task, justifying by capability, cost and latency | 5 | Evaluate |

Not today's LOs, so mention only briefly: how a transformer works inside, prompting patterns such as few-shot (next session), streaming, tool use, and the reasoning tokens some models use before they answer.

---

## <font color='blue'>Agenda</font>

The lecture runs as six topics. Each topic ends with an **optional** quiz, which is not counted in the planned minutes; use it if time allows. The content below is planned for 104 minutes (about 87%). The remaining 16 minutes are buffer time, so planned content plus buffer makes the full 120 minutes.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | What the model really reads: tokens | Describe how a tokenizer splits text into subword tokens | 12 |
| 2 | How much fits at once: the context window | Explain what a context window limits and what counts against it | 10 |
| 3 | Your first API calls: OpenAI and Claude | Call a hosted LLM API, extracting the generated text from the response envelope | 24 |
| 4 | Set the dials for the task | Configure temperature, top-p and max tokens for a stated task | 20 |
| 5 | What did that call cost? | Compute the cost of a single API call from input and output token prices | 12 |
| 6 | Which model should we use? | Select a model for a stated task, justifying by capability, cost and latency | 14 |
| — | Closing: Outcome & Summary | | 12 |
| | **Planned content** | | **104** |
| — | Buffer: edge cases and doubts, picked by the IM | | 16 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: Topics 1 and 2 are level 2 and short. Topic 3 has the most minutes, because setting up keys takes time the first time. Topics 5 and 6 need no API key, so a learner with a key problem can still do them. The 16-minute buffer has no set content. Use it for edge cases and doubts you choose, as they come up during the session. If it isn't needed, finish with open doubts.

---

## <font color='blue'>Scenario</font>

Until now, our models predicted numbers and labels for the Patna food app. But most customer messages are neither: "Where is my order? It's 40 minutes late." Today we start building an assistant that reads and writes language.

| Today | Goal |
|:--|:--|
| Support staff type every reply by hand | A Python script that sends a customer message to a hosted model, prints only the reply, and knows what the reply cost |

> <font color="red">**🎯 Instructor Note**</font> **Before class.** Each learner needs an API key for at least one provider: OpenAI (platform.openai.com) or Anthropic (platform.claude.com). API use is billed separately from a ChatGPT or Claude chat plan, so the account needs credit; the calls in this session cost far less than one US cent in total. Learners create and store their own keys. If keys are a problem, run Topics 3 and 4 yourself on screen.

> <font color="red">**🎯 Instructor Note**</font> Outputs marked **Sample output** are illustrations written for this script, not recorded replies. The code was tested against a local stand-in for both APIs, not the live services, so **run Topics 3 and 4 once with your own keys before class**. Real wording and token counts change from run to run. Check the model names and prices on the providers' pages on the morning of class. Those here were read from the official pages on 26 December 2026.

---

## <font color='blue'>Problem Statement</font>

The support head asks three questions before she agrees: "Will it answer properly? Will it always answer the same way? And what will it cost for 60,000 messages a month?"

> <font color='purple'>**How do we call a language model from Python, control how it answers, and know the price before the bill arrives?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "A customer sends the message 'ok'. Is the model billed for only that one word?" Options: Yes / No, more than that. Give learners 30 seconds. Reveal in the Closing (more: the system prompt, the earlier turns and the reply are all counted).

---

## <font color='blue'>What We Will Use</font>

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | `tiktoken` | See the pieces a model reads |
| 2 | A token budget | System prompt + earlier turns + new message + answer must all fit |
| 3 | `openai`, `anthropic`, `python-dotenv` | Send a message; take the text out of the response |
| 4 | `temperature`, `top_p`, a max-tokens limit, `effort` | Steady for facts, varied for ideas, short when short is enough |
| 5 | `usage` and a price table | Tokens in × input price + tokens out × output price |
| 6 | A decision table | Quality bar, latency ceiling, monthly cost |

> <font color='#b45309'>**Watch out for**</font>
> - Never type a key into a cell. It goes in `.env`, and `.env` goes in `.gitignore`, as in Session 15.
> - The response is an **envelope**, not a string. The text is one part inside it.
> - Some newer models **reject** `temperature` and `top_p` with an error. Check the model's page first.
> - Output tokens usually cost several times more than input tokens.

---

## <font color='blue'>How: From a Customer Message to a Costed Reply</font>

```mermaid
flowchart LR
    A["Topic 1<br>Tokens"] --> B["Topic 2<br>Context window"]
    B --> C["Topic 3<br>First API calls"]
    C --> D["Topic 4<br>Temperature, top-p, max tokens"]
    D --> E["Topic 5<br>Cost of a call"]
    E --> G["Topic 6<br>Choose a model"]
    G --> F["Closing<br>An assistant with a price tag"]
    style A fill:#fef3c7,stroke:#d97706
    style B fill:#fef3c7,stroke:#d97706
    style C fill:#dcfce7,stroke:#16a34a
    style D fill:#dcfce7,stroke:#16a34a
    style E fill:#dcfce7,stroke:#16a34a
    style G fill:#ede9fe,stroke:#7c3aed
    style F fill:#fee2e2,stroke:#dc2626
```

> <font color="red">**🎯 Instructor Note**</font> Amber is level 2 (explain only), green is level 3 (learners do it), and purple is level 5 (learners decide and defend).

---

## <font color='blue'>Topic 1: What the model really reads: tokens</font> `12 min`

> **LLM-003 · Level 2.** Learners must be able to describe, with one word shown split token by token, why tokens don't match words one to one.

> <font color='purple'>**You typed "Where is my biryani?" Does the model see four words?**</font>

> <font color="red">**🎯 Instructor Note**</font> Run this yourself; learners only watch. `tiktoken` is OpenAI's tokenizer library, and it runs without an API key. In Colab, first run `!pip install -q tiktoken openai anthropic python-dotenv`.

**Predict before running: Into how many pieces will "biryani" be split?**

```python
import tiktoken

enc = tiktoken.get_encoding("o200k_base")

def show(text):
    pieces = [enc.decode([t]) for t in enc.encode(text)]
    print(len(pieces), pieces)

show("delivery")
show("biryani")
show("unbelievably")
show("Where is my order?")
show("order ORD1001")
```

**Output**

```
1 ['delivery']
3 ['b', 'iry', 'ani']
3 ['un', 'bel', 'ievably']
5 ['Where', ' is', ' my', ' order', '?']
4 ['order', ' ORD', '100', '1']
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** Loads a **tokenizer**: the fixed rule book that cuts text into pieces called **tokens**.
- **Line 6** `encode` turns text into token numbers; `decode` turns each number back into its piece, so we can see it.
- **Last lines** A common word is one token. A rarer word is built from several. Spaces travel with the word that follows, and an order ID is cut in odd places.

> <font color='green'>**Result**</font> "delivery" is 1 token, but "biryani" is 3: `b`, `iry`, `ani`. Five tokens for "Where is my order?", because the question mark counts too.

### <font color='green'>Say it in two sentences</font>

| Text | Words | Tokens | Why |
|:--|:-:|:-:|:--|
| delivery | 1 | 1 | Very common, so it has its own token |
| biryani | 1 | 3 | Rarer, so it's built from smaller pieces |
| Where is my order? | 4 | 5 | Punctuation is a token as well |

> <font color='green'>**The explanation learners should be able to give**</font> A tokenizer doesn't cut text into words. It cuts it into pieces from a fixed list, learned from how often letters appear together. Common words are a single piece; rare words, names and IDs are split into several subword pieces, so the number of tokens is usually higher than the number of words.

> <font color="red">**🎯 Instructor Note**</font> Room check: run `show("Kankarbagh")` and ask 2 or 3 learners to describe the result in one sentence, using the word "pieces". Then run a message in Hindi or Tamil script and compare it with its English version. Every provider has its own tokenizer, so Claude's counts for the same text will differ from these.

> <font color='#b45309'>**Common mistake**</font> Planning with "1 word = 1 token". Limits and prices are both counted in tokens, so names, IDs, code and Indian-language text can use more than the word count suggests.

### <font color='purple'>Quiz 1 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Why might "Kankarbagh" use more tokens than "delivery"?

**Options:**
- A) It has more vowels
- B) It's rare in the text the tokenizer learned from, so it's built from several smaller pieces
- C) It starts with a capital letter, and capitals count double
- D) The model doesn't know the place

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: tokenizers don't count vowels.
- **B)** Correct: common words get their own token; rare names don't.
- **C)** Wrong: there's no such rule.
- **D)** Wrong: splitting happens before the model reads anything.

---

## <font color='blue'>Topic 2: How much fits at once: the context window</font> `10 min`

> **LLM-006 · Level 2.** Learners must be able to explain in two sentences that the system prompt, earlier turns and the generated answer all count, not only the user's text.

> <font color='purple'>**After 40 messages, the assistant gets slower and dearer, though each question is short. What is filling up?**</font>

> <font color="red">**🎯 Instructor Note**</font> Run this yourself; learners only watch. The token sizes are example numbers.

**Predict before running: At turn 10, how many tokens does the model read to answer a 40-token question?**

```python
system_prompt, question, answer = 300, 40, 120
for turn in [1, 2, 5, 10, 40]:
    earlier = (turn - 1) * (question + answer)
    read = system_prompt + earlier + question
    print(f"turn {turn:>2}: reads {read:>5} tokens, then writes {answer}")
```

**Output**

```
turn  1: reads   340 tokens, then writes 120
turn  2: reads   500 tokens, then writes 120
turn  5: reads   980 tokens, then writes 120
turn 10: reads  1780 tokens, then writes 120
turn 40: reads  6580 tokens, then writes 120
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** The instructions for the assistant, one customer question and one reply, in tokens.
- **Line 3** The API doesn't remember your last call. To continue a chat, the earlier questions **and** answers are sent again.
- **Line 4** Everything the model must read this time. The answer it writes then takes up space as well.

> <font color='green'>**Result**</font> The question is always 40 tokens, but by turn 40 the model reads 6,580. The **context window** is the most it can hold at once: many current models allow about 1 million tokens, input and output together.

### <font color='green'>Say it in two sentences</font>

| Counts against the window | Often forgotten? |
|:--|:-:|
| The customer's new message | No |
| The system prompt (the standing instructions) | Yes |
| All earlier questions and answers in the chat | Yes |
| Documents and data you paste in | Sometimes |
| The answer being written now, including any hidden reasoning | Yes |

> <font color='green'>**The explanation learners should be able to give**</font> The context window is the maximum number of tokens a model can work with in one request. The system prompt, earlier turns, pasted documents, my new message and the answer it generates all share that space.

> <font color="red">**🎯 Instructor Note**</font> Room check: ask 2 or 3 learners, "I send one word. What else counts?" They must name the system prompt, the earlier turns **and** the output. An answer that names only "my text" isn't complete.

> <font color='#b45309'>**Common mistake**</font> Thinking the window is long-term memory. It's the size of the desk, not a filing cabinet: what isn't sent in this request isn't on the desk.

### <font color='purple'>Quiz 2 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** A model has a 10,000-token window. The system prompt is 1,000 tokens, earlier turns are 6,500 and the new message is 500. What's the longest answer that fits?

**Options:**
- A) 9,500 tokens
- B) 3,500 tokens
- C) 2,000 tokens
- D) 10,000 tokens

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: this leaves out the system prompt and the earlier turns.
- **B)** Wrong: this subtracts only the earlier turns, and leaves out the system prompt and the new message.
- **C)** Correct: 10,000 − 8,000 = 2,000, because the answer shares the same window.
- **D)** Wrong: the answer doesn't get a window of its own.

---

## <font color='blue'>Topic 3: Your first API calls: OpenAI and Claude</font> `24 min`

> **LLM-015 · Level 3.** Every learner runs a script that prints **only** the assistant's text, read from the response structure.

> <font color='purple'>**Enough theory. How do we send one message from Python and get back just the reply?**</font>

### <font color='green'>Example: load the keys</font>

A `.env` file, never uploaded to GitHub, holds:

```text
OPENAI_API_KEY=your-openai-key
ANTHROPIC_API_KEY=your-anthropic-key
```

```python
from dotenv import load_dotenv
from openai import OpenAI
from anthropic import Anthropic

load_dotenv(dotenv_path=".env")
openai_client = OpenAI()
claude_client = Anthropic()
print("clients ready")
```

**Output**

```
clients ready
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 5** The same `.env` step as in Session 15: each line becomes an environment variable.
- **Line 6–7** Each client finds its own key by name (`OPENAI_API_KEY`, `ANTHROPIC_API_KEY`), so no key appears in the code. This cell makes no call yet, so a wrong key fails only in the next cell.

### <font color='green'>Extending it: one call to OpenAI</font>

**Predict before running: Will `response` be a piece of text?**

```python
SYSTEM = "You are the support assistant for a food-delivery app in Patna. Reply in at most two short sentences."
message = "Where is my order? It's 40 minutes late."

response = openai_client.responses.create(
    model="gpt-6-luna",
    instructions=SYSTEM,
    input=message,
)
print(type(response).__name__)
print(response.output_text)
```

**Sample output**

```
Response
I'm sorry your order is running late. Please share your order ID and I'll check where it is right away.
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 1** The **system prompt**: standing instructions that apply to every message.
- **Line 4–8** One request: which model, the instructions, and the customer's message.
- **Line 9** What comes back is a `Response` object: the envelope. It also holds an ID, the model's name, the status and the token counts.
- **Line 10** `output_text` collects just the generated text from inside the envelope.

### <font color='green'>Extending it: the same message to Claude</font>

```python
reply = claude_client.messages.create(
    model="claude-haiku-5-5",
    max_tokens=1024,
    system=SYSTEM,
    messages=[{"role": "user", "content": message}],
)
print([block.type for block in reply.content])
for block in reply.content:
    if block.type == "text":
        print(block.text)
```

**Sample output**

```
['thinking', 'text']
I'm sorry your order is running late. Please share your order ID and I'll check where it is right away.
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** Claude's API requires `max_tokens`, an upper limit on the reply. Any thinking the model does counts towards it, so we leave room.
- **Line 5** `messages` is a list, because a chat has many turns. We have one.
- **Line 7** The reply's `content` is a **list of blocks**. There can be a `thinking` block before the `text` block.
- **Line 8–10** Keep only the text blocks. This works whether or not there is a thinking block.

> <font color='green'>**Result**</font> Two providers, the same idea: send a model name, instructions and a message; receive an envelope; take the text out. Only the names differ.

| | OpenAI | Claude |
|:--|:--|:--|
| Call | `client.responses.create(...)` | `client.messages.create(...)` |
| Instructions | `instructions=` | `system=` |
| Customer's message | `input=` | `messages=[{"role": "user", ...}]` |
| The text | `response.output_text` | The blocks in `reply.content` whose type is `text` |
| Tokens used | `response.usage` | `reply.usage` |

> <font color="red">**🎯 Instructor Note**</font> We use each provider's small, low-cost model, because every learner pays for their own calls. If a call fails, read the error's name first: `AuthenticationError` means the key is wrong or missing, `RateLimitError` means too many calls or no credit, and `NotFoundError` usually means a misspelt model name.

> <font color='#b45309'>**Common mistake**</font> Writing `reply.content[0].text`. If the first block is a thinking block, it has no `text`, and the script crashes. Loop and check the type. The other common one is `print(reply)`, which dumps the whole envelope on the customer's screen.

### <font color='green'>Student try</font> `8 min`

Send a new customer message, "My refund hasn't arrived. When will I get it?", to **one** provider. Print only the assistant's text, then on the next line the number of output tokens.

> <font color="red">**🎯 Instructor Note**</font> This checks LLM-015: marked on the text being read from the response structure, not on printing the whole object. Solution for both providers:

```python
question = "My refund hasn't arrived. When will I get it?"

try_openai = openai_client.responses.create(model="gpt-6-luna", instructions=SYSTEM, input=question)
print(try_openai.output_text)
print("output tokens:", try_openai.usage.output_tokens)

try_claude = claude_client.messages.create(
    model="claude-haiku-5-5", max_tokens=1024, system=SYSTEM,
    messages=[{"role": "user", "content": question}],
)
print("".join(block.text for block in try_claude.content if block.type == "text"))
print("output tokens:", try_claude.usage.output_tokens)
```

**Sample output**

```
Your refund has been approved and will reach your account in 3 to 5 working days. Sorry for the trouble!
output tokens: 24
Your refund has been approved and will reach your account in 3 to 5 working days. Sorry for the trouble!
output tokens: 24
```

> <font color="red">**🎯 Instructor Note**</font> Read a reply aloud and ask, "Is this true?" The model has no access to our orders or refunds, so a date or an approval in its reply is invented. Connecting it to real data comes later in Module 3. Today it writes; it doesn't know.

### <font color='purple'>Quiz 3 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** `reply.content` for a Claude call holds a thinking block and then a text block. Which line safely prints only the reply?

**Options:**
- A) `print(reply)`
- B) `print(reply.content[0].text)`
- C) `print("".join(b.text for b in reply.content if b.type == "text"))`
- D) `print(reply.usage)`

**Correct Answer:** C

**Explanation:**
- **A)** Wrong: this prints the whole envelope.
- **B)** Wrong: the first block is the thinking block, which has no `text`.
- **C)** Correct: it keeps only the text blocks, wherever they are.
- **D)** Wrong: that's the token counts.

---

## <font color='blue'>Topic 4: Set the dials for the task</font> `20 min`

> **LLM-010 · Level 3.** Every learner configures one call for a stated need and gives a one-line reason for each setting.

> <font color='purple'>**Ask twice and you get two different replies. Good for slogans, bad for reading order IDs. Who controls that?**</font>

### <font color='green'>Example: what temperature and top-p do</font>

> <font color="red">**🎯 Instructor Note**</font> These five next-word scores are invented, so everyone sees the same numbers without calling an API. This is the calculation behind the two settings.

**Predict before running: At a temperature of 0.2, will the model consider all five words?**

```python
import numpy as np

words = ["late", "delayed", "coming", "ready", "purple"]
scores = np.array([3.0, 2.2, 1.4, 0.6, -0.8])

def chances(temperature):
    p = np.exp(scores / temperature)
    return (p / p.sum()).round(2)

print("Your order is ...", words)
for t in [0.2, 0.7, 1.5]:
    print(f"temperature {t}:", chances(t))

p = chances(1.0)
keep = p.cumsum().round(2) - p < 0.9
print("temperature 1.0:", p)
print("top_p 0.9 keeps:", [w for w, k in zip(words, keep) if k])
```

**Output**

```
Your order is ... ['late', 'delayed', 'coming', 'ready', 'purple']
temperature 0.2: [0.98 0.02 0.   0.   0.  ]
temperature 0.7: [0.69 0.22 0.07 0.02 0.  ]
temperature 1.5: [0.45 0.27 0.16 0.09 0.04]
temperature 1.0: [0.57 0.25 0.11 0.05 0.01]
top_p 0.9 keeps: ['late', 'delayed', 'coming']
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 7–8** The model has a score for every possible next token. Dividing by the **temperature** first makes the gaps bigger (low temperature) or smaller (high), and then the scores become chances that add up to 1.
- **Line 11–12** Low: "late" almost every time. High: the choice spreads out, and even "purple" gets a small chance.
- **Line 15** **Top-p** works differently. Starting from the most likely word, it keeps just enough words to reach 90% and drops the rest.

> <font color='green'>**Result**</font> Temperature changes **how strongly** the model prefers its favourites. Top-p changes **how many** candidates are allowed. A max-tokens limit has nothing to do with choice; it only stops the reply at a length.

### <font color='green'>Extending it: which models accept which settings</font>

| | `gpt-5.4` with reasoning effort `none` | Current Claude models |
|:--|:--|:--|
| `temperature`, `top_p` | Accepted. Change one, not both | **Not accepted**: the API returns an error |
| Reply limit | `max_output_tokens` | `max_tokens` |
| How much work it puts in | `reasoning={"effort": ...}` | `output_config={"effort": ...}`, from `low` to `max` |
| How to steer variety | `temperature` or the prompt | The prompt: "give five very different ideas" |

> <font color="red">**🎯 Instructor Note**</font> This changed during 2026, and many tutorials online are out of date. OpenAI's reasoning models accept `temperature` and `top_p` only when reasoning effort is `none`. Anthropic removed both from the API version dated 21 October 2026. The ideas still matter: you'll meet these settings in OpenAI's API, in open-source models and in interviews.

### <font color='green'>Extending it: the same assistant, set for a factual job</font>

Task: pull the facts out of a message into JSON. We want the same answer every time, and a short one.

```python
extract = openai_client.responses.create(
    model="gpt-5.4",
    reasoning={"effort": "none"},
    temperature=0,
    max_output_tokens=100,
    instructions="Extract order_id, issue and minutes_late from the message. Return JSON only.",
    input="Order ORD1042 is 40 minutes late!",
)
print(extract.output_text)

extract_claude = claude_client.messages.create(
    model="claude-haiku-5-5",
    max_tokens=1024,
    output_config={"effort": "low"},
    system="Extract order_id, issue and minutes_late from the message. Return JSON only.",
    messages=[{"role": "user", "content": "Order ORD1042 is 40 minutes late!"}],
)
print("".join(b.text for b in extract_claude.content if b.type == "text"))
```

**Sample output**

```
{"order_id": "ORD1042", "issue": "late", "minutes_late": 40}
{"order_id": "ORD1042", "issue": "late", "minutes_late": 40}
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** `gpt-5.4` accepts `temperature` only with reasoning effort `none`. We write it out, so the code doesn't depend on a default.
- **Line 4** `temperature=0`: always prefer the most likely token. `top_p` stays at its default, because changing both makes the effect hard to read.
- **Line 5** The JSON needs about 25 tokens. 100 leaves room, and still stops a runaway reply.
- **Line 14** Claude has no temperature setting. `low` effort suits a simple, repeated task, and the precise instruction does the rest.

> <font color='#b45309'>**Common mistake**</font> Setting the limit too low. The model doesn't plan to fit it; the reply is simply cut off, and half a JSON object can't be read. Another one: believing that `temperature=0` makes answers **true**. It makes them steadier. A steady wrong answer is still wrong.

### <font color='green'>Student try</font> `6 min`

Marketing wants **three playful names** for a weekend offer on litti chokha. Configure one call for this task with `gpt-5.4`. Set the temperature (or top-p) and the reply limit, and write a one-line reason beside each setting.

> <font color="red">**🎯 Instructor Note**</font> This checks LLM-010: marked on the settings matching the need, with a one-line reason for each. Sample solution:

```python
ideas = openai_client.responses.create(
    model="gpt-5.4",
    reasoning={"effort": "none"},   # required for temperature on this model
    temperature=1.2,                # ideation: we want unusual words, and variety between runs
    max_output_tokens=80,           # three short names need far less than this
    input="Suggest three playful names for a weekend offer on litti chokha. Names only.",
)
print(ideas.output_text)
```

**Sample output**

```
1. Litti Hour
2. Ganga Bites Weekend
3. Chokha & Chill
```

> <font color="red">**🎯 Instructor Note**</font> `top_p` is left alone, and "I left it at the default because I changed the temperature" is a good reason. Accept a temperature from about 0.9 to 1.3. Reject 0 (the same safe names every time) and values near 2 (often nonsense). A learner with only a Claude key can write "Give three very different names" in the prompt, set `max_tokens`, and explain why there is no temperature.

### <font color='purple'>Quiz 4 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** You need the invoice number from 5,000 emails, the same way every time. The model accepts temperature. Which settings fit?

**Options:**
- A) Temperature 1.2, no limit
- B) Temperature 0, a small reply limit with some room
- C) Temperature 0, a limit of 1 token
- D) Temperature 2, top_p 1

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: high variety suits ideas, not facts.
- **B)** Correct: steady output, and a short answer is all we need.
- **C)** Wrong: an invoice number is several tokens, so it would be cut off.
- **D)** Wrong: this is the most random choice.

---

## <font color='blue'>Topic 5: What did that call cost?</font> `12 min`

> **LLM-021 · Level 3.** Every learner works out a call's cost from its token counts, with input and output priced separately.

> <font color='purple'>**The support head's favourite question: "What did that reply cost?"**</font>

### <font color='green'>Example: price one call</font>

Prices are quoted in US dollars per **1 million** tokens, with input and output priced separately:

| Model | Input | Output |
|:--|:-:|:-:|
| `gpt-6-luna` | $0.10 | $0.50 |
| `claude-haiku-5-5` | $0.10 | $0.50 |
| `claude-sonnet-5-6` | $2.00 | $10.00 |
| `claude-opus-5-6` | $4.00 | $20.00 |

> <font color="red">**🎯 Instructor Note**</font> Standard prices for prompts of ordinary length, read from the providers' pages on 26 December 2026. Two of the four are the same price by coincidence. Check them again before class.

**Predict before running: Our call has 1,200 input tokens and 300 output tokens. On `claude-sonnet-5-6`, which part costs more?**

```python
def call_cost(input_tokens, output_tokens, input_price, output_price):
    cost_in = input_tokens / 1_000_000 * input_price
    cost_out = output_tokens / 1_000_000 * output_price
    return cost_in, cost_out, cost_in + cost_out

cost_in, cost_out, total = call_cost(1200, 300, 2.00, 10.00)
print(f"input ${cost_in:.4f} + output ${cost_out:.4f} = ${total:.4f}")
```

**Output**

```
input $0.0024 + output $0.0030 = $0.0054
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 2–3** Tokens ÷ 1 million × price, once for input and once for output.
- **Line 6** The four numbers come from the call's `usage` and the provider's price page.

> <font color='green'>**Result**</font> $0.0054 a call. The 300 output tokens cost more than the 1,200 input tokens, because each output token costs five times as much.

> <font color='#b45309'>**Common mistake**</font> Adding the tokens together (1,500) and using one price. Also remember that a reasoning model's hidden thinking is billed as **output**, so always read the count from `usage` and don't guess from the visible text.

### <font color='green'>Student try</font> `5 min`

A call has 2,000 input tokens and 500 output tokens. Work out its cost on `gpt-6-luna` and on `claude-opus-5-6`. Then: what would 30,000 such calls cost on each?

> <font color="red">**🎯 Instructor Note**</font> This checks LLM-021: marked on input and output being priced separately. Solution:

```python
for name, p_in, p_out in [("gpt-6-luna", 0.10, 0.50), ("claude-opus-5-6", 4.00, 20.00)]:
    c_in, c_out, c = call_cost(2000, 500, p_in, p_out)
    print(f"{name}: ${c_in:.5f} + ${c_out:.5f} = ${c:.5f} per call, ${c * 30_000:,.2f} for 30,000 calls")
```

**Output**

```
gpt-6-luna: $0.00020 + $0.00025 = $0.00045 per call, $13.50 for 30,000 calls
claude-opus-5-6: $0.00800 + $0.01000 = $0.01800 per call, $540.00 for 30,000 calls
```

> <font color="red">**🎯 Instructor Note**</font> Ask: "40 times the price. Is it 40 times better?" Nobody can say without testing it on the task. That's Topic 6.

### <font color='purple'>Quiz 5 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** Input costs $1 and output costs $5 per million tokens. A call uses 10,000 input and 1,000 output tokens. What does it cost?

**Options:**
- A) $0.011
- B) $0.015
- C) $0.055
- D) $0.066

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: this prices all 11,000 tokens at $1.
- **B)** Correct: $0.010 for input + $0.005 for output.
- **C)** Wrong: this prices all 11,000 tokens at $5.
- **D)** Wrong: this adds the two prices and applies the sum to every token.

---

## <font color='blue'>Topic 6: Which model should we use?</font> `14 min`

> **LLM-022 · Level 5.** Every learner computes the monthly cost at the stated volume and picks a model that meets both the quality bar and the latency ceiling.

> <font color='purple'>**Three models can do the job. How do we choose one and defend it to the support head?**</font>

### <font color='green'>Example: the customer-reply assistant</font>

**The brief:** 60,000 messages a month, 800 input and 200 output tokens each. **Quality bar:** at least 90% acceptable replies on our 50 test messages. **Latency ceiling** (the longest wait we allow): 2 seconds.

> <font color="red">**🎯 Instructor Note**</font> The three models, their prices and their test results are invented. Real models change every few months; the method doesn't.

**Predict before running: Which model will you drop first, and why?**

```python
import pandas as pd

models = pd.DataFrame({
    "input_price": [0.10, 1.00, 4.00],
    "output_price": [0.50, 5.00, 20.00],
    "quality": [0.84, 0.93, 0.97],
    "seconds": [0.8, 1.4, 3.1],
}, index=["Small", "Medium", "Large"])

def shortlist(calls, tokens_in, tokens_out, min_quality, max_seconds):
    table = models[["quality", "seconds"]].copy()
    per_call = (tokens_in * models["input_price"] + tokens_out * models["output_price"]) / 1_000_000
    table["monthly_cost"] = (per_call * calls).round(2)
    table["passes"] = (models["quality"] >= min_quality) & (models["seconds"] <= max_seconds)
    return table

print(shortlist(60_000, 800, 200, min_quality=0.90, max_seconds=2.0))
```

**Output**

```
        quality  seconds  monthly_cost  passes
Small      0.84      0.8          10.8   False
Medium     0.93      1.4         108.0    True
Large      0.97      3.1         432.0   False
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 12** Cost per call, exactly as in Topic 5, for all three models at once.
- **Line 13** The price at the **stated volume**. "Cheap per call" means little until you multiply.
- **Line 14** A model must pass **both** limits. Cost only decides between the models that pass.

> <font color='green'>**Result**</font> **Medium.** Small is cheapest but misses the quality bar (84%). Large is the best writer but takes 3.1 seconds, over the 2-second ceiling. Medium passes both, at $108 a month.

> <font color='#b45309'>**Common mistake**</font> Starting with the price, or with the most famous name. First drop the models that fail a limit, then take the cheapest one left.

> <font color="red">**🎯 Instructor Note**</font> To get your own quality and latency numbers, run the same 50 test messages through each model. The helper below times one call; learners can use it later.

```python
import time

def timed(call):
    start = time.perf_counter()
    result = call()
    return result, round(time.perf_counter() - start, 2)
```

### <font color='green'>Student try</font> `6 min`

New brief: an overnight job summarises restaurant reviews, 5,000 **a month** in total, with 1,500 input and 300 output tokens each. Quality bar: at least 95%. Nobody is waiting, so the ceiling is 10 seconds. Pick a model and defend it in three lines: quality, latency, monthly cost.

> <font color="red">**🎯 Instructor Note**</font> This checks LLM-022: marked on the monthly cost being computed at the stated volume, and on the pick meeting both limits. Solution:

```python
print(shortlist(5_000, 1500, 300, min_quality=0.95, max_seconds=10))
```

**Output**

```
        quality  seconds  monthly_cost  passes
Small      0.84      0.8           1.5   False
Medium     0.93      1.4          15.0   False
Large      0.97      3.1          60.0    True
```

> <font color="red">**🎯 Instructor Note**</font> A strong defence: "Large. It's the only one above the 95% bar (97%). 3.1 seconds is well inside 10. At 5,000 reviews it costs $60 a month." Reject "Medium again, because it won last time": it fails the new bar. The model was never the best or the worst; the **brief** decided.

### <font color='purple'>Quiz 6 (Optional)</font>

> <font color="red">**🎯 Instructor Note**</font> This quiz is **optional**. Use it only if time allows; it is not part of the planned minutes.

**Question:** A live chat needs at least 90% quality and replies within 2 seconds. Model X: 95%, 1.8 s, $300 a month. Model Y: 91%, 1.2 s, $90 a month. Model Z: 88%, 0.6 s, $20 a month. Which one?

**Options:**
- A) X, because it has the highest quality
- B) Y, because it passes both limits at the lowest cost
- C) Z, because it's the cheapest and fastest
- D) None of them; test more models

**Correct Answer:** B

**Explanation:**
- **A)** Wrong: it passes, but Y also passes and costs less than a third.
- **B)** Correct: Z fails the quality bar, and Y is the cheaper of the two that pass.
- **C)** Wrong: 88% is below the 90% bar.
- **D)** Wrong: two models already meet the brief.

---

## <font color='blue'>Closing: Outcome & Summary</font> `12 min`

Back to the problem: how do we call a language model from Python, control how it answers, and know the price before the bill arrives? We answer it using each topic once.

> <font color='purple'>**1. What does the model read, and how much? (Topics 1 and 2)**</font>

Tokens, not words. The system prompt, the earlier turns, the new message and the reply all share one context window.

> <font color='purple'>**2. How do we call it and control it? (Topics 3 and 4)**</font>

One request, one envelope, and we take out the text. Low temperature for facts, higher for ideas, a sensible reply limit; on Claude, `effort` and clear instructions.

> <font color='purple'>**3. What does it cost, and which model? (Topics 5 and 6)**</font>

Input and output priced separately, multiplied by the monthly volume; then the cheapest model that passes both limits.

```python
monthly = shortlist(60_000, 800, 200, 0.90, 2.0)
pick = monthly[monthly["passes"]]["monthly_cost"].idxmin()
cost = monthly.loc[pick, "monthly_cost"]
print(f"{pick}: ${cost:.2f} a month, ${cost / 60_000:.4f} per message")
```

**Output**

```
Medium: $108.00 a month, $0.0018 per message
```

### <font color='green'>Outcome</font>

| The support head asked | Our answer |
|:--|:--|
| Will it answer properly? | On our test messages, the chosen model gives an acceptable reply 93% of the time. It doesn't know real order data yet |
| Will it always answer the same way? | Set for facts, it's steady, though never guaranteed word for word |
| What will it cost for 60,000 messages? | $108 a month, about $0.0018 a message |

> <font color='green'>**Therefore,**</font> a language model is a service we can call, control and price like any other. We know what it reads (tokens), what it can hold (the context window), how to get its text (from the envelope), how to steer it (settings that match the task), and which one to choose (the cheapest that passes both limits).

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll next to the Outcome table: "No, more than that". The one-word message "ok" is sent with the system prompt and the whole chat so far, and the reply is billed too. Next session: the replies still vary in style and quality, so we shape them with prompting patterns and measure the improvement.

### <font color='green'>Summary</font>

| Learning objective | Level | Takeaway |
|:--|:-:|:--|
| Tokens (LLM-003) | 2 | Pieces from a fixed list; common words are 1 token, rare ones are several |
| Context window (LLM-006) | 2 | System prompt + earlier turns + new message + answer, all in one space |
| Call an API (LLM-015) | 3 | `response.output_text`, or the text blocks in `reply.content`; never print the envelope |
| Settings (LLM-010) | 3 | Match them to the task, give a reason for each, and check what the model accepts |
| Cost of a call (LLM-021) | 3 | Input tokens × input price + output tokens × output price |
| Choose a model (LLM-022) | 5 | Pass both limits first, then take the lowest monthly cost |
| **Practical value** | | A working first call, and a cost the support head can approve |

---

## <font color='blue'>Announcements</font>

> <font color="red">**🎯 Instructor Note**</font> By default, the mentor explains any upcoming project or evaluation here.

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
