# Instructor Reference: Session 1.1 — Foundations of Data and Data Collection

Duration: 85 min teaching + 2 × 5-min breaks + 25 min final block (Common Mistakes 10 + Recap 15) = 120 min
Domain: Mixed (hands-on, no code) | Tools: Google Sheets, Google Forms, Kaggle or data.gov.in | Prior: None — first session of the Pre-Program: Foundation Bridge | Next: What Is Programming: Basics Without Code | Visual load: Medium

**Goal:** Give complete beginners a clear picture of what data is, what kinds exist, where it comes from and how to get it — then have them download a real public dataset and collect their own data with a Google Form.

**Student profile:** A learner who has never worked with data deliberately, may not have opened Google Sheets beyond viewing, and is joining a data science programme for the first time.

**Key outcome:** Each learner opens a public dataset in Google Sheets and builds a 4-question Google Form whose responses land in a linked sheet.

| Learning Outcome | Segment |
|---|---|
| Describe data as recorded facts about people, things or events | 1 |
| Classify data by type and as structured or unstructured | 1, 2 |
| Identify the source of a described business dataset | 2 |
| Compare downloading, exporting, form collection, databases and APIs as ways to fetch data | 3 |
| Retrieve a public dataset from an open data portal and open it in Google Sheets | 4 |
| Build a short Google Form that collects responses into a sheet | 5 |

| Block | Minutes | Running total |
|---|---|---|
| Segment 1 — What data is and its types | 17 | 17 |
| Segment 2 — Structured vs unstructured, and where data comes from | 17 | 34 |
| Break 1 | 5 | 39 |
| Segment 3 — Ways to fetch data | 17 | 56 |
| Segment 4 — Hands-on: a public dataset in Google Sheets | 17 | 73 |
| Break 2 | 5 | 78 |
| Segment 5 — Hands-on: collect data with a Google Form | 17 | 95 |
| Segment 6 — Common Mistakes | 10 | 105 |
| Segment 7 — Session Recap and Quiz | 15 | 120 |

Running example: **Chai Point Corner**, an invented neighbourhood tea-and-snacks café whose owner wants to understand her customers.

---

## SEGMENT 1 — What Data Is, and Its Types `(17 min)`

> Instructor note: This is the first session of the Pre-Program: Foundation Bridge. Spend one minute on welcome and on the idea that nobody here needs prior experience.

**Hook-in** `(30 sec)`
"Before you joined this call, you probably paid for something with UPI, sent a WhatsApp message, and maybe walked past a CCTV camera. Each of those left a record somewhere. Today's question: what exactly is that record — and why is it worth anything?"

**Concept** `(4 min)`
Think of the notebook a kirana shopkeeper keeps behind the counter: "12 Dec — Mrs. Rao — 2 kg rice — ₹140 — paid". Each line writes down a fact about a person, a thing and an event, so that it can be looked at later. That notebook is data.

**Data is recorded facts about people, things or events — stored so they can be counted, compared and used to make decisions.**

Why it matters: every data science task starts from recorded facts; if you can't say what a row of data describes, you can't analyse it.

Common data types, each shown with a Chai Point Corner example:

| Type | What it holds | Chai Point Corner example |
|---|---|---|
| Number | Counts and amounts | 3 cups, ₹45 |
| Text | Words and labels | "Masala chai", customer comment |
| Date / time | When something happened | 12-12-2026, 8:15 am |
| Image | Pictures | Photo of the menu board |
| Audio | Sound recordings | A voice-note order on WhatsApp |

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  E["Event:<br/>Riya buys 2 masala chai"] --> R["Record:<br/>12-12-2026 · Riya · Masala chai · 2 · ₹60"]
  R --> T1["Date"]
  R --> T2["Text"]
  R --> T3["Number"]
```

> **Say while pointing:** "One real event on the left becomes one written record in the middle — and each piece of that record has its own type on the right."

**Implementation / Demonstration** `(7 min)`
Worked example — classify the parts of a single café bill live. Share this bill on screen and fill the right column with the class:

> Bill #0457 · 12 Dec 2026, 8:15 am · Customer: Riya · 2 × Masala chai @ ₹30 · 1 × Samosa @ ₹20 · Total ₹80 · Paid by UPI

| Part of the bill | Data type |
|---|---|
| 0457 | Number (used as an ID) |
| 12 Dec 2026, 8:15 am | Date / time |
| Riya | Text |
| Masala chai, Samosa | Text |
| 2, 1 | Number (count) |
| ₹30, ₹20, ₹80 | Number (amount) |
| UPI | Text (category) |

Expected:
```
7 parts classified: 1 ID number, 1 date/time, 3 text values (name, items, payment mode),
and 2 groups of numbers (counts and amounts). Total check: 2 × 30 + 1 × 20 = 80.
```

**Key point**
**Data is any recorded fact about a person, thing or event — and every piece of it has a type: number, text, date, image or audio.**

**Room check** `(30 sec)`
> **Ask:** "A customer leaves a 30-second voice note saying 'the chai was too sweet'. What type of data is it?"
> **Answer:** Audio. (If someone types it out, the typed version becomes text.)

**Student try** `(3 min)`
Take any recent UPI payment or shopping SMS on your phone. In the Zoom chat, list 3 pieces of data in it and the type of each.
Success: You post 3 items with a correct type each — for example "₹249 — number, 'Swiggy' — text, '11 Dec' — date".

---

## SEGMENT 2 — Structured vs Unstructured Data, and Where Data Comes From `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 1 the bill fitted neatly into a table. The voice note didn't. That difference — table-shaped or not — decides how easy data is to analyse."

**Concept** `(4 min)`
Compare a school register — names down the side, dates across the top, ticks in every box — with the class WhatsApp group full of messages, photos and voice notes. Both hold information about the class, but only the register can be added up in seconds.

**Structured data is organised in rows and columns with a fixed meaning for each column (like a spreadsheet); unstructured data has no fixed row-and-column shape (like free text, images, audio and video).**

Why it matters: structured data can be sorted, filtered and counted directly; unstructured data needs extra work before it can be analysed.

**A data source is where a dataset originally comes from.** Five common sources:

| Source | How the data is created | Business example |
|---|---|---|
| Transactions | Every sale or payment is recorded | Café bills, UPI payments |
| Apps | Actions inside an app are logged | Food-app orders, clicks |
| Forms | People type answers | Feedback form, registration form |
| Sensors | Devices measure automatically | Fridge temperature, fitness band steps |
| Surveys | People are asked planned questions | "Rate our chai from 1 to 5" |

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  S["Sources:<br/>transactions · apps · forms · sensors · surveys"] --> ST["Structured<br/>(rows & columns)"]
  S --> UN["Unstructured<br/>(text, photos, audio)"]
  ST --> A["Ready to sort,<br/>filter, count"]
  UN --> P["Needs extra work<br/>before analysis"]
```

> **Say while pointing:** "Every source on the left can produce either kind of data — the shape it lands in, top or bottom, decides how much work comes next."

**Implementation / Demonstration** `(7 min)`
Worked example — for each Chai Point Corner dataset, identify the source and whether it's structured. Reveal answers one at a time:

| Dataset | Source | Structured or unstructured? |
|---|---|---|
| Daily bill records from the billing app | Transactions | Structured |
| Google reviews written by customers | Apps (review platform) | Unstructured (free text) |
| Fridge temperature every 10 minutes | Sensors | Structured |
| Answers to "How did you hear about us?" with fixed options | Surveys / forms | Structured |
| Photos customers posted on Instagram | Apps | Unstructured (images) |

Expected:
```
5 datasets → 3 structured (bills, fridge readings, fixed-option survey answers)
and 2 unstructured (review text, photos). Sources: transactions, apps (×2), sensors, surveys/forms.
```

**Key point**
**If it fits neatly into rows and columns, it's structured; if it's free text, pictures or sound, it's unstructured — and every dataset has a source you should be able to name.**

**Room check** `(30 sec)`
> **Ask:** "A metro card gate records each card tap with a card ID, station and time. What is the source, and is it structured?"
> **Answer:** Sensors (the card reader records it automatically); structured — every tap is a row with the same three columns.

**Student try** `(3 min)`
Name one dataset your current or past workplace (or college) collects. Post in chat: the dataset, its source, and structured or unstructured.
Success: You post all three parts, and the source is one of: transactions, apps, forms, sensors or surveys.

---

## Break 1 `(5 min)`

Re-entry hook: "You now know what data is and where it's born. But knowing a dataset exists isn't the same as having it on your laptop. After the break: five ways to actually get your hands on data."

---

## SEGMENT 3 — Ways to Fetch Data `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 2 the café's bills lived inside a billing app and the reviews lived on a review site. How does the owner get both into one sheet she can study?"

**Concept** `(4 min)`
Getting water at home: you can buy a bottle (ready-made), fill a bucket from the tap (take from your own supply), collect rainwater (gather it yourself), or have a pipeline that brings it automatically. Each way suits a different need.

**Fetching data means getting a copy of data from where it lives into a place you can work with it — by downloading a public dataset, exporting from an app, collecting it yourself with a form, or (concept only for now) pulling it from a database or through an API.**

Why it matters: the way you fetch data decides how fresh it is, how much effort it takes and whether you're allowed to use it.

| Way | What it is | Freshness | Effort | Café example |
|---|---|---|---|---|
| Download a public dataset | Get a ready-made file from an open portal | As of its last update | Low | Download city population data from data.gov.in |
| Export from an app | Use the app's "Export / Download CSV" button | As of the export | Low | Export last month's bills from the billing app |
| Collect with a form | Ask people questions; answers land in a sheet | Live as answers arrive | Medium | Google Form for customer feedback |
| Database (concept) | An organised store that programs query | Live | Needs skills (later) | The billing app's own database |
| API (concept) | A doorway one program uses to ask another for data | Live | Needs skills (later) | A weather service sending today's temperature |

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  D["Download<br/>(public portal)"] --> S["Your sheet"]
  X["Export<br/>(from an app)"] --> S
  F["Form<br/>(collect yourself)"] --> S
  DB["Database / API<br/>(concept — later)"] -. "later in the course" .-> S
```

> **Say while pointing:** "Today you'll use the top three solid arrows by hand; the dotted arrow at the bottom is the one programs will use later in the course."

**Implementation / Demonstration** `(7 min)`
Worked example — choose the best way to fetch for each need. Poll the class, then reveal:

| Need | Best way | Why |
|---|---|---|
| State-wise literacy rates for a report | Download a public dataset | Already published on an open portal |
| Your own UPI transactions from last month | Export from the app | The data is yours, inside an app with an export option |
| Opinions of 50 regular customers on a new snack | Collect with a form | The data doesn't exist yet — you must create it |
| Live train running status inside a travel app | API | Must be fresh every few seconds, program-to-program |
| All 2 lakh bills from 5 café branches, filtered by date | Database | Large, organised store queried by programs |

Expected:
```
5 needs matched: download, export, form, API, database.
Key reasoning: does the data already exist (download/export), or must you create it (form)?
Is it needed live by a program (API/database)?
```

**Key point**
**Ask two questions to pick a way to fetch: does the data already exist somewhere, and does it need to be live?**

**Room check** `(30 sec)`
> **Ask:** "You want to know what your 40 classmates think about weekend classes. Which way do you fetch that data, and why?"
> **Answer:** Collect it with a form — the data doesn't exist yet, so you have to create it by asking.

**Student try** `(3 min)`
In chat, give one example of a dataset you could get by **exporting from an app** you already use (bank, food delivery, fitness, email).
Success: You name an app and the data it would give, e.g. "Bank app — last 3 months of transactions as a CSV or PDF statement".

---

## SEGMENT 4 — Hands-on: Download a Public Dataset and Organise It in Google Sheets `(17 min)`

**Hook-in** `(30 sec)`
"Segment 3 named 'download a public dataset' as the easiest way in. Let's do it for real — in the next 15 minutes every one of you will have a real government or Kaggle dataset open in a sheet."

**Concept** `(3 min)`
A public library lends books to anyone who signs the register. Open data portals are libraries for data: they publish datasets that anyone may download, usually as a CSV file.

**An open data portal is a website that publishes datasets for free public use, such as data.gov.in (Government of India) or Kaggle (a community data-science platform); a CSV file is a plain-text table where commas separate the columns, which Google Sheets opens as rows and columns.**

Why it matters: public datasets let you practise on real data from day one, without needing anyone's permission or a company database.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  P["Portal:<br/>data.gov.in or kaggle.com"] --> C["Download CSV"]
  C --> G["Google Sheets:<br/>File → Import → Upload"]
  G --> O["Organise:<br/>freeze header · sort · filter"]
```

> **Say while pointing:** "Left to right is the whole journey — find it, download it, import it, then make it readable."

**Implementation / Demonstration** `(8 min)`
Live walkthrough — share screen and do each step slowly:

1. Go to **data.gov.in** and search a simple topic, e.g. "rainfall" or "population". (Kaggle alternative: **kaggle.com/datasets**, search "food delivery" — Kaggle asks you to sign in with a free account before downloading.)
2. Open a dataset, choose the **CSV** format and download it. (Some portal pages may ask for a short purpose form or sign-in before the download.)
3. Open **sheets.google.com** → Blank spreadsheet → **File → Import → Upload** → select the CSV → **Import data**.
4. Organise it:
   - **View → Freeze → 1 row** so the column names stay visible.
   - Click a numeric column → **Data → Sort sheet → Z → A** to see the largest values first.
   - **Data → Create a filter** and use a column's filter to show only one state or one year.
5. Read it aloud: "How many rows? What does one row describe? Which column is the date?"

Expected:
```
A Google Sheet with the dataset's column names in a frozen first row, data sorted by one numeric
column (largest first), and a filter icon on every header. The exact rows and columns depend on
the dataset chosen; learners can state the number of rows and what one row describes.
```

**Key point**
**Download as CSV, import into Google Sheets, then freeze the header, sort and filter — that's how you start reading any dataset.**

**Room check** `(30 sec)`
> **Ask:** "Your imported sheet has 36 rows of data under a header row, one row per state or union territory. What does one row describe?"
> **Answer:** One state or union territory — the "unit" each row records facts about.

**Student try** `(4 min)`
Download any CSV from data.gov.in or Kaggle, import it into Google Sheets, freeze the header row and sort by one numeric column. Post in chat: the dataset's name, the number of data rows, and what one row describes.
Success: Your sheet has a frozen header and a sorted column, and you post all three facts.

---

## Break 2 `(5 min)`

Re-entry hook: "You've now *found* data someone else collected. After the break you'll *create* data of your own — a Google Form that drops every answer straight into a sheet."

---

## SEGMENT 5 — Hands-on: Collect Data with a Google Form `(17 min)`

**Hook-in** `(30 sec)`
"In Segment 3, the café owner's question about a new snack had no existing data — she had to ask. Let's build the tool she'd use, in under ten minutes."

**Concept** `(3 min)`
A paper feedback card at a restaurant: same questions for everyone, a box for each answer, and every card goes into one pile. A Google Form is that card, except the pile is automatically typed into a spreadsheet.

**A Google Form is an online questionnaire whose question types (short answer, multiple choice, linear scale, date) control what kind of data each answer holds, and whose responses can be linked to a Google Sheet where each submission becomes one row.**

Why it matters: well-chosen question types give you clean, structured data from the start — a multiple-choice question gives consistent categories, while free text gives you mixed spellings.

**Visual** `(visual only, no extra time)`

```mermaid
flowchart LR
  F["Google Form<br/>(4 questions)"] --> R["Responses"]
  R --> S["Linked Google Sheet:<br/>1 response = 1 row"]
```

> **Say while pointing:** "Each person who submits the form on the left adds exactly one new row on the right — the questions become the columns."

**Implementation / Demonstration** `(8 min)`
Live build at **forms.google.com** → Blank form. Title: "Chai Point Corner — New Snack Survey".

| # | Question | Question type | Data type it produces |
|---|---|---|---|
| 1 | Your first name | Short answer | Text |
| 2 | How often do you visit? | Multiple choice: Daily / Weekly / Monthly / Rarely | Text (category) |
| 3 | How likely are you to try our new paneer roll? | Linear scale 1–5 | Number |
| 4 | Date of your last visit | Date | Date |

Then:
1. Click **Send** → copy the link → paste it in the Zoom chat and ask 5 volunteers to submit.
2. Open the **Responses** tab → click **Link to Sheets** → **Create a new spreadsheet**.
3. Open the sheet and read it with the class.

Expected:
```
A linked Google Sheet with a Timestamp column plus 4 columns (one per question),
and one row per submission — e.g. 5 rows after 5 volunteers respond.
Question 2 shows only the 4 allowed options; question 3 shows numbers 1–5.
```

**Key point**
**Choose question types on purpose — they decide whether your form produces clean, structured data — and link responses to a sheet so each answer becomes a row.**

**Room check** `(30 sec)`
> **Ask:** "Why did we use multiple choice for 'How often do you visit?' instead of short answer?"
> **Answer:** Multiple choice limits answers to the same 4 categories, so the data is consistent and easy to count; short answer would give mixed spellings like "daily", "every day", "evryday".

**Student try** `(4 min)`
Build your own Google Form with 4 questions on any topic (e.g. "Weekend study plans"), using at least 3 different question types. Submit it once yourself, link it to a sheet, and post a screenshot of the sheet in chat.
Success: Your sheet shows a Timestamp column, 4 question columns and at least 1 response row.

---

## SEGMENT 6 — Common Mistakes `(10 min)`

### Mistake 1: Thinking data means only numbers

**Wrong:** "Customer reviews aren't data — there are no numbers."
**Right:** "Reviews are text data — unstructured, but still data."
**Why it matters:** Ignoring text, image and audio data throws away much of what businesses record.

### Mistake 2: Calling everything in a spreadsheet "structured"

**Wrong:** Pasting 200 long customer comments into column A and calling it structured.
**Right:** It's still unstructured text inside a sheet; the comments have no fixed fields.
**Why it matters:** Being in a sheet doesn't make free text easy to count.

### Mistake 3: Choosing the wrong way to fetch (live room check)

> **Ask:** "A learner wants their classmates' preferred class timings and starts searching Kaggle for it. What went wrong?"
> **Answer:** That data doesn't exist publicly — they need to collect it with a form.

### Mistake 4: Opening a CSV and losing the header

**Wrong:** Importing a CSV, then sorting the whole sheet so the header row ends up in the middle.
**Right:** Freeze row 1 first (**View → Freeze → 1 row**), then sort.
**Why it matters:** A misplaced header breaks every column label and later analysis.

### Mistake 5: Using short answer for everything in a form

**Wrong:** "City?" as short answer → Delhi, delhi, New Delhi, DEL.
**Right:** Multiple choice or dropdown with fixed options.
**Why it matters:** Inconsistent answers must be cleaned by hand before counting.

### Mistake 6: Forgetting to link responses to a sheet

**Wrong:** Reading answers one by one in the form's Summary view.
**Right:** **Responses → Link to Sheets**.
**Why it matters:** Without a sheet, you can't sort, filter or analyse the answers as rows.

---

## SEGMENT 7 — Session Recap `(15 min)`

| Learning Outcome | What to Remember |
|---|---|
| Describe data as recorded facts | Data is any recorded fact about a person, thing or event. |
| Classify data by type and as structured or unstructured | Types: number, text, date, image, audio; rows-and-columns = structured. |
| Identify the source of a business dataset | Transactions, apps, forms, sensors or surveys. |
| Compare ways to fetch data | Download or export if it exists; collect with a form if it doesn't; databases and APIs for live, program-to-program access. |
| Retrieve a public dataset and open it in Google Sheets | Portal → CSV → File → Import → freeze, sort, filter. |
| Build a Google Form that collects responses into a sheet | Pick question types on purpose; Responses → Link to Sheets. |

**10-Question Recap Quiz** (Zoom poll or cold-call; answers in Appendix)

1. Define data in one sentence.
2. What type of data is "14-12-2026"?
3. Is a folder of product photos structured or unstructured?
4. A fitness band counts your steps. What is the data source?
5. Name the two ways of fetching data that need programming skills (covered later).
6. Which way would you use to get your own bank transactions?
7. What file format did we download from the portal?
8. Which menu option keeps the header visible while you scroll?
9. Which Google Form question type gives consistent categories?
10. In a linked response sheet, what does one row represent?

**Path forward:**
**What Is Programming: Basics Without Code** — Today you collected and organised data by hand. Next session we look at how a computer follows instructions — input, process, output, decisions and repetition — using flowcharts and plain-English steps, with no code yet. That's the second half of what lets data science work at scale.

---

## SECTION 11: Instructor Companion Appendix

### Instructor Notes
- Pick and test your demo dataset on data.gov.in and a Kaggle backup the day before; portal pages and download steps change, and some downloads ask for sign-in or a short purpose form.
- Learners without a Google account can't build forms — ask everyone to sign in to Gmail before Segment 4.
- Keep databases and APIs at concept level only; one analogy each is enough.
- Common Q: "Is Excel the same as Google Sheets?" Similar for today's purposes; we use Sheets because it's free and online.
- Common Q: "Can I use my company's data?" Not without permission — use public or self-collected data for practice.

### Materials Checklist
- [ ] Tested demo dataset (CSV) from data.gov.in, plus a Kaggle backup
- [ ] Blank Google Sheet and blank Google Form ready in browser tabs
- [ ] Café bill example on a slide
- [ ] Zoom poll for the 10-question quiz

### Timing Contingencies
- If running short: skip the sort step in Segment 4 (keep freeze and filter) and have learners finish their form after class.
- If ahead: in Segment 5, add a "required" toggle and a dropdown question, and show how the sheet updates live as new responses arrive.

### Answer Key
- Segment 1 room check: audio. Segment 2 room check: sensors, structured. Segment 3 room check: form. Segment 4 room check: one state or union territory.
- Quiz: 1. Recorded facts about people, things or events. 2. Date. 3. Unstructured. 4. Sensors. 5. Databases and APIs. 6. Export from the bank app. 7. CSV. 8. View → Freeze → 1 row. 9. Multiple choice (or dropdown). 10. One form submission.

### Glossary
| Term | Meaning |
|---|---|
| Data | Recorded facts about people, things or events |
| Structured data | Data in rows and columns with fixed meanings |
| Unstructured data | Data without a fixed row-and-column shape: text, images, audio |
| Data source | Where a dataset originally comes from |
| Open data portal | A website publishing datasets for free public use |
| CSV | A plain-text table where commas separate columns |
| Export | Downloading your data out of an app |
| Database | An organised store of data that programs query |
| API | A doorway one program uses to request data from another |
| Google Form | An online questionnaire whose answers can flow into a sheet |
