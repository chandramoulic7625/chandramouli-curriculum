# <font color='#1d4ed8'>Lecture Script: Where LLMs Work and Fail</font>

---

## <font color='blue'>Agenda</font>

The lecture runs as four topics. Each topic ends with a quiz.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Choose between an open-weight model and a proprietary hosted one | Compare open-weight and proprietary hosted models on cost, control and deployment | 30 |
| 2 | Choose between a reasoning model and a standard chat model | Compare a reasoning model with a standard chat model on latency, cost and task fit | 25 |
| 3 | Hand a model something other than plain text | Describe the input types a multimodal model accepts beyond text | 25 |
| 4 | Decide whether a task can be trusted to a hosted LLM alone | Classify tasks as reliable or unreliable for a hosted LLM without external tools | 25 |
| — | Closing: Outcome & Summary | | 15 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> This masterclass is comparative and conceptual — there is no code to run today. Every topic below uses a Logic Explanation in place of a code block, as this course's convention requires whenever a topic has no meaningful program to execute.

---

## <font color='blue'>Scenario</font>

Priya is a final-year student finishing her capstone project. She has a free ChatGPT account, a free Claude account, and a free Gemini account open in three browser tabs, and a real decision to make for each task on her list: which tool, which mode, and whether to trust the answer at all.

> <font color="red">**🎯 Instructor Note**</font> Priya is this course's own invented student; no real person is implied. References to ChatGPT, Claude and Gemini describe their free-plan behaviour in general terms, not specific prices or benchmark numbers, since those change over time.

---

## <font color='blue'>Problem Statement</font>

Priya's capstone list has four very different asks: rewrite a paragraph of her report, debug a tricky recursive function, read a scanned handwritten diagram from her advisor, and settle what she believes is a factual dispute about a number in her field. She is tempted to run all four through whichever tool she has open.

> <font color='purple'>**Which of Priya's four tasks should she trust to whichever free hosted chat tool is open — and which ones actually need a different kind of tool, or no AI at all?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "Of Priya's four tasks, which one worries you the most to hand to a hosted chat tool with no other check?" Collect a few answers before Topic 4 settles it.

---

## <font color='blue'>What We Will Use</font>

No code today — four comparisons, each judged on a fixed set of dimensions.

| Topic | Comparison | Judged on |
|:-:|:--|:--|
| 1 | Open-weight model vs. proprietary hosted model | Cost, control, deployment |
| 2 | Reasoning model vs. standard chat model | Latency, cost, task fit |
| 3 | Text-only input vs. multimodal input | What kinds of input a model can accept |
| 4 | Reliable task vs. unreliable task | Whether a hosted LLM alone is enough |

---

## <font color='blue'>How: Four Decisions Before Priya Trusts an Answer</font>

```mermaid
flowchart LR
    A["Topic 1<br>Open-weight or hosted?"] --> B["Topic 2<br>Reasoning or standard chat?"]
    B --> C["Topic 3<br>Text-only or multimodal?"]
    C --> D["Topic 4<br>Reliable or unreliable task?"]
    D --> E["Closing<br>Four tasks, four verdicts"]
    style A fill:#dbeafe,stroke:#2563eb
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#fef3c7,stroke:#d97706
    style D fill:#ede9fe,stroke:#7c3aed
    style E fill:#fee2e2,stroke:#dc2626
```

---

## <font color='blue'>Topic 1: Open-Weight or Proprietary Hosted?</font> `30 min`

> <font color='purple'>**Priya's university lab offers a downloadable open-weight model alongside her free ChatGPT, Claude and Gemini accounts — what actually changes if she picks one over the other?**</font>

### <font color='green'>Example: cost, control and deployment, compared directly</font>

> <font color='purple'>**If Priya runs a model entirely on the lab's own server instead of a provider's, what does she gain — and what does she now have to manage herself?**</font>

#### <font color='#c2410c'>Logic Explanation</font>

- A **proprietary hosted model** (what Priya's free ChatGPT, Claude and Gemini accounts all use) runs on the provider's servers. Priya sends a request over the internet and gets a response back; she never sees or stores the model's internal weights.
- An **open-weight model** publishes its trained parameters for anyone to download and run. Priya's lab can host one on its own server, with no per-request fee to an outside provider, but now the lab — not a provider — is responsible for the hardware, uptime and security that request used to come with for free.
- Cost shifts rather than disappears: a hosted model usually charges (or free-tiers) per request; an open-weight model shifts the cost to buying or renting the server it runs on, whether or not anyone is using it that hour.
- Control shifts too: a hosted model can change its behaviour whenever its provider updates it, with no notice to Priya; an open-weight model, once downloaded, behaves exactly the same tomorrow as it does today, because nothing about it changes unless the lab changes it.

> <font color='green'>**Result**</font> Priya's free-tier ChatGPT/Claude/Gemini accounts trade control for convenience; her lab's open-weight option trades convenience for control — neither is simply "better," they answer different constraints.

### <font color='green'>Extending it: why deployment isn't just a technical detail</font>

> <font color='purple'>**If Priya's capstone needs to run entirely offline during a live demo with no internet, which option is even available to her?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask the room to predict before revealing: can a hosted model's free tier work with zero internet access?

#### <font color='#c2410c'>Logic Explanation</font>

- A hosted model's request has to leave Priya's machine and reach the provider's servers; with no internet connection, that request simply cannot be sent or answered.
- An open-weight model already downloaded onto the lab's own server needs no outside connection at all once it is running — the "deployment" (where the model physically runs) is what decides whether offline use is even possible.
- This is a deployment constraint, not a quality difference: the open-weight model is not "better at being offline," it is simply the only one of the two that can be offline at all.

> <font color='green'>**Result**</font> For an offline live demo specifically, Priya's choice is effectively made for her — only the lab's open-weight option can run without an internet connection.

> <font color='#b45309'>**Common mistake**</font> Assuming "open-weight" always means "worse" or "hobbyist." The decision between open-weight and hosted is about cost structure, control and deployment constraints — not a ranking of which model is generally stronger.

### <font color='purple'>Quiz 1</font>

**Question:** Priya's capstone demo has to run with zero internet access. Which of her two options can actually satisfy that constraint?

**Options:**
- A) Her free ChatGPT, Claude or Gemini account, since free tiers work offline
- B) Neither option, since all AI tools require a live internet connection
- C) The lab's open-weight model, once it is already downloaded and running on a server she controls
- D) Whichever one has the larger number of parameters

**Correct Answer:** C

**Explanation:**
- **A)** A hosted free-tier account still has to send each request to the provider's servers over the internet; it cannot answer with no connection at all.
- **B)** An open-weight model, once downloaded and running locally, needs no ongoing internet connection to keep answering.
- **C)** Correct. Deployment — where the model physically runs — is exactly what decides offline availability, and only the already-downloaded open-weight option satisfies it.
- **D)** Parameter count has no bearing on whether a request can reach a provider's servers with no internet connection.

---

## <font color='blue'>Topic 2: Reasoning Model or Standard Chat Model?</font> `25 min`

> <font color='purple'>**Priya's debugging task needs to trace through a recursive function step by step. Her rewrite-a-paragraph task just needs fluent prose. Are these the same kind of request?**</font>

### <font color='green'>Example: latency, cost and task fit, compared directly</font>

> <font color='purple'>**Why would a model that "thinks longer" before answering actually help with one of these two tasks and barely matter for the other?**</font>

#### <font color='#c2410c'>Logic Explanation</font>

- A **standard chat model** generates its response directly, producing fluent text quickly — well suited to rewriting a paragraph, where the goal is good prose, not multi-step logic.
- A **reasoning model** spends extra time working through intermediate steps before producing a final answer — slower per request (higher latency) and often more expensive per request, in exchange for being more likely to catch a logic error a direct answer would miss.
- For the recursive-function bug, that extra step-by-step work is exactly what tracing through the function's logic needs; for the paragraph rewrite, it buys Priya nothing she wasn't already getting from the faster, cheaper standard model.
- Task fit, not raw capability, is the deciding factor: the reasoning model is not "smarter" at writing prose, and the standard model is not "worse" at it — each is suited to a different shape of problem.

> <font color='green'>**Result**</font> Priya's debugging task is a good fit for a reasoning model's extra latency and cost; her paragraph rewrite is not — picking the reasoning model for both would mean paying extra time and cost for no benefit on one of the two.

### <font color='green'>Extending it: what "extra latency" actually buys</font>

> <font color='purple'>**If the reasoning model takes three times as long to answer, what is that extra time actually spent on?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask the room: is the reasoning model's extra time spent "typing slower," or doing something different in kind? Expected: something different in kind — intermediate reasoning steps, not slower text generation.

#### <font color='#c2410c'>Logic Explanation</font>

- The extra time is not the model producing the same words more slowly — it is working through intermediate steps (planning, checking, backtracking) that a standard chat model skips entirely.
- For a task with one clear right answer buried in several logical steps, like tracing a recursive function's base case, those intermediate steps are what catches a mistake before it reaches Priya.
- For a task with no single right answer, like rewriting a paragraph for tone, there is no hidden logical error for those extra steps to catch — so the extra latency buys nothing.

> <font color='green'>**Result</font>** The reasoning model's cost and latency are the price of extra intermediate checking — worth paying exactly when a task has multi-step logic that can silently go wrong, and not worth paying otherwise.

> <font color='#b45309'>**Common mistake**</font> Defaulting to the reasoning model for every task "to be safe." That habit pays the extra cost and latency on tasks that never needed it, like Priya's paragraph rewrite, while gaining nothing a standard model wasn't already providing.

### <font color='purple'>Quiz 2</font>

**Question:** Priya's recursive-function bug needs careful step-by-step tracing; her paragraph rewrite needs fluent prose. Which model type fits which task?

**Options:**
- A) A reasoning model for both, since more thinking never hurts
- B) A standard chat model for both, since reasoning models are only for math
- C) A standard chat model for the bug, a reasoning model for the rewrite
- D) A reasoning model for the bug, a standard chat model for the rewrite

**Correct Answer:** D

**Explanation:**
- **A)** Using the reasoning model for the rewrite pays extra latency and cost for intermediate steps the task has no use for.
- **B)** The debugging task specifically benefits from a reasoning model's step-by-step checking, which a standard chat model skips.
- **C)** This pairing is backwards — the bug is the multi-step logic task, and the rewrite is the fluent-prose task.
- **D)** Correct. The bug's multi-step logic benefits from a reasoning model's extra checking; the rewrite's goal of fluent prose is already served by a faster, cheaper standard model.

---

## <font color='blue'>Topic 3: Text-Only or Multimodal?</font> `25 min`

> <font color='purple'>**Priya's advisor only has a photo of a handwritten diagram, not a typed description of it. Can she just paste a text summary and get the same help?**</font>

### <font color='green'>Example: what a multimodal model accepts beyond text</font>

> <font color='purple'>**What is actually different about uploading the photo itself, versus typing out what Priya thinks the diagram shows?**</font>

#### <font color='#c2410c'>Logic Explanation</font>

- A text-only model can only work from what Priya types — if she describes the handwritten diagram herself, any detail she misses, misreads or leaves out simply never reaches the model at all.
- A **multimodal model** accepts input types beyond text — commonly images, and often audio or short video clips — and reads the diagram's actual content directly, including details Priya might not have thought to mention.
- This matters specifically because Priya's own description is a lossy middle step: the model answering from her text summary is really answering a question about her summary, not about the diagram itself.

> <font color='green'>**Result</font>** Uploading the photo directly, to a model that accepts image input, lets the model work from the actual diagram — not from whatever Priya managed to describe about it in words.

### <font color='green'>Extending it: multimodal input is not the same as multimodal output</font>

> <font color='purple'>**If a model can read Priya's photo, does that also mean it can hand her back a finished diagram of its own?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask the room: is "accepts an image" the same claim as "produces an image"? Expected: no — these are separate capabilities.

#### <font color='#c2410c'>Logic Explanation</font>

- Accepting an image as input means the model can read and reason about what is in that image — this is what lets it respond to Priya's uploaded photo at all.
- Producing an image as output is a separate capability some tools have and others do not; a model that reads Priya's diagram perfectly well may still only be able to answer back in plain text.
- Confusing the two leads to a specific, avoidable disappointment: expecting a redrawn diagram back from a tool that can read images but was never built to generate them.

> <font color='green'>**Result**</font> Priya should check specifically whether her tool both accepts her photo and can hand back the kind of output she wants — the two are not guaranteed to come as a pair.

> <font color='#b45309'>**Common mistake**</font> Typing out a text description of an image instead of uploading the image itself, assuming it makes no difference. It does: the model then answers from Priya's own summary, with all of her summary's blind spots built in.

### <font color='purple'>Quiz 3</font>

**Question:** A tool can read a photo Priya uploads and answer questions about it in text. Does this guarantee the same tool can also generate a new image for her?

**Options:**
- A) Yes, accepting image input always implies it can produce image output too
- B) No, accepting an image as input and producing one as output are separate capabilities
- C) Yes, but only if the photo is a diagram rather than a photograph
- D) No tool can ever both accept and produce images

**Correct Answer:** B

**Explanation:**
- **A)** This is exactly the mistake Topic 3 warns against — the two capabilities do not necessarily come together.
- **B)** Correct. Reading an image and generating one are distinct capabilities; a tool can have one without the other.
- **C)** What the photo depicts does not change whether the capabilities are linked or separate.
- **D)** Some tools do offer both — the point is that having one does not guarantee the other, not that neither ever exists.

---

## <font color='blue'>Topic 4: Reliable Task or Unreliable Task?</font> `25 min`

> <font color='purple'>**Priya's fourth task is settling a factual dispute about a number in her field, using whichever free chat tool is already open. Should she trust its answer as final?**</font>

### <font color='green'>Example: sorting Priya's four tasks by reliability</font>

> <font color='purple'>**What property do "rewrite this paragraph" and "settle this factual dispute" differ on, that makes one of them riskier to hand to a hosted LLM alone?**</font>

#### <font color='#c2410c'>Logic Explanation</font>

- A task is **reliable** for a hosted LLM without external tools when the model's own training and reasoning are enough to get it right consistently — rewriting a paragraph for clarity or tone fits here, since there is no single external fact being checked.
- A task is **unreliable** when getting it right depends on a specific, checkable fact or current information the model cannot verify on its own — Priya's factual dispute over a number is exactly this: the model can state a number confidently whether or not it is current or correct.
- The deciding question is never "does the model sound confident," since a hosted LLM can sound equally confident whether its answer is right or wrong — the deciding question is whether the task's correctness depends on something the model has a way to check.
- Priya's recursive-function bug sits in between: a reasoning model's step-by-step check (Topic 2) makes it more reliable than a plain guess, but a human reading the actual traceback remains the real check.

> <font color='green'>**Result**</font> Of Priya's four tasks, the paragraph rewrite is reliable to hand off outright; the factual dispute is not, regardless of how confident the answer sounds.

### <font color='green'>Extending it: what makes the factual dispute specifically unreliable</font>

> <font color='purple'>**If Priya asked the same factual question twice, in two different hosted tools, and got two different numbers back, what would that actually prove?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask the room: does tool agreement prove correctness? Expected: no — it only proves the tools agree, not that either is right.

#### <font color='#c2410c'>Logic Explanation</font>

- Two different tools giving two different numbers is direct evidence that at least one of them is wrong — but if both tools happened to agree, that agreement alone still would not prove the shared number is correct.
- Without an external, checkable source — a published dataset, a cited paper, a tool built specifically to verify that fact — there is no way to distinguish a confident correct answer from a confident wrong one using the chat tool alone.
- This is precisely what makes the task unreliable for a hosted LLM without external tools: not that it always gets it wrong, but that nothing in the conversation itself can tell Priya which case she is in.

> <font color='green'>**Result**</font> Priya's factual dispute needs an external, checkable source before she can trust any number a hosted chat tool gives her — agreement between tools is not that source.

> <font color='#b45309'>**Common mistake**</font> Treating a confident, fluent answer as evidence of correctness. A hosted LLM's tone carries no information about whether a specific checkable fact inside its answer is actually right.

### <font color='purple'>Quiz 4</font>

**Question:** Priya asks the same factual question in two different hosted tools and gets the same number back from both. What does that agreement actually prove?

**Options:**
- A) Only that the tools agree with each other, not that the shared answer is correct
- B) That the number is definitely correct, since independent tools agree
- C) That the question was reliable all along
- D) That both tools used the exact same training data

**Correct Answer:** A

**Explanation:**
- **A)** Correct. Two tools agreeing only shows they agree — it is not a substitute for a genuinely external, checkable source.
- **B)** Agreement between tools is not the same as an external, checkable source confirming the number.
- **C)** Needing to check two tools for agreement is itself a sign the task was not reliable to hand off outright.
- **D)** Agreement says nothing about what data either tool trained on; it is not evidence of a shared dataset.

---

## <font color='blue'>Closing: Outcome & Summary</font> `15 min`

> <font color='purple'>**1. Going back to the Problem Statement: should Priya run all four of her tasks through whichever free hosted tool is open?**</font>

No — Topic 4 sorted exactly which of her four tasks are safe to hand off outright and which are not.

> <font color='purple'>**2. So what is the actual verdict on each of Priya's four tasks?**</font>

#### <font color='#c2410c'>Logic Explanation</font>

- The paragraph rewrite is reliable for a standard hosted chat model — no external fact is being checked, and fluency is exactly what a standard model is built for.
- The recursive-function bug benefits from a reasoning model's extra step-by-step checking, with a human still reading the real traceback as the final check.
- The scanned handwritten diagram needs a multimodal tool that accepts image input directly, not a text description of what Priya thinks it shows.
- The factual dispute is unreliable for any hosted LLM alone — it needs an external, checkable source before Priya trusts any number it gives her.

> <font color='green'>**Result**</font> Four tasks, four different verdicts — none of which depended on which tool simply "sounded" most confident.

### <font color='green'>Outcome</font>

| Priya's task | Verdict |
|:--|:--|
| Rewrite a paragraph | Reliable for a standard hosted chat model |
| Debug a recursive function | Better fit for a reasoning model, with a human check |
| Read a scanned handwritten diagram | Needs a multimodal tool that accepts image input |
| Settle a factual dispute | Unreliable for a hosted LLM alone — needs an external source |

> <font color='green'>**Therefore,**</font> "which free tool is already open" was never the right question for any of Priya's four tasks — the right question was always which dimension (cost and control, reasoning depth, input type, or reliability) each task actually depended on.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll: most rooms flag the factual dispute as the riskiest to hand off — confirm that against Topic 4's reasoning.

### <font color='green'>Summary</font>

| Learning objective | Takeaway |
|:--|:--|
| Compare open-weight and proprietary hosted models | Cost shifts rather than disappears, control shifts with it, and deployment decides whether offline use is even possible |
| Compare a reasoning model with a standard chat model | Extra latency and cost buy intermediate checking — worth it for multi-step logic, wasted on tasks with no hidden logical error |
| Describe multimodal input types | Accepting an image, audio or video as input is a separate capability from producing one as output |
| Classify tasks as reliable or unreliable | A task is unreliable when correctness depends on a specific, checkable fact the model cannot verify on its own — no matter how confident it sounds |
| **Practical value** | This is exactly the judgment Priya needs before her capstone, and before any of today's four tasks go anywhere near a hosted chat tool unchecked |

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
