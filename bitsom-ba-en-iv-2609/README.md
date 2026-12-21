# BITSoM-BA-EN-IV-2609

Folder layout: `Additional Sessions/<track>/<Session title>/` with `Lecture Script/instructor_script.md`, `Pre reads/pre_read.md`, `Slides/` and `Student Notes/`, as in the calendar-title layout described in the root [README](../README.md).

## Additional Sessions — SQL

Two 90-minute SQL sessions: 78 planned minutes plus a 12-minute buffer. Learners met SQL in Google BigQuery; these sessions say what BigQuery is, then practise in an online SQL compiler (SQLite), because BigQuery's free Sandbox blocks `INSERT`, `UPDATE` and `DELETE`. Both sessions use one invented store, LoomLane: 8 customers, 6 products and 14 July 2026 orders.

| Session | LO_IDs | Folder |
|:--|:--|:--|
| SQL Session 1: SQL on Normalised Tables | DBMS-003, SQL-034, DBMS-007, SQL-037, SQL-001, SQL-005, SQL-010 | [SQL Session 1 - SQL on Normalised Tables](Additional%20Sessions/SQL/SQL%20Session%201%20-%20SQL%20on%20Normalised%20Tables/) |
| SQL Session 2: Joining and Summarising Tables | SQL-035, SQL-023, SQL-025, SQL-016, SQL-018, SQL-033 | [SQL Session 2 - Joining and Summarising Tables](Additional%20Sessions/SQL/SQL%20Session%202%20-%20Joining%20and%20Summarising%20Tables/) |

LO statements and levels: [SQL Sessions LOs (curriculum-aligned).csv](Additional%20Sessions/SQL/SQL%20Sessions%20LOs%20(curriculum-aligned).csv).

### What each session folder holds

| Path | What it is |
|:--|:--|
| `Lecture Script/instructor_script.md` | Mentor script; every SQL output was produced by running the query in SQLite |
| `Lecture Script/data/` | Session 1: all queries with solutions, and a catch-up file that builds the tables. Session 2: the starter script learners paste first, and all queries with solutions |
| `Lecture Script/handout/` | Student handout (Markdown and a 3-page PDF) with the student tries |
| `Lecture Script/images/` | Schema diagrams used in the script |
| `Pre reads/pre_read.md` | Pre-read for learners |
| `Slides/SQL Session N - Interactive Deck.html` | Interactive HTML deck (Session 1: 26 slides, Session 2: 25). Open in Chrome or Safari and present full screen |
| `Student Notes/SQL Session N - Student Notes.html` | Student notes as one HTML page: the session's concepts, worked queries, reveal-the-solution tries and quick checks. Its "You will be able to" list matches the deck. Works offline, with a light/dark theme |

### Using the decks

- Keys: ← → move, **T** opens the Topics dashboard (each topic card jumps to its topic), **B** (or the Break button) opens a break screen with a countdown and fun facts, **F** goes full screen.
- Each deck opens with the title, tool logos and duration, then a "What we will learn" page and the Topics page (number, LO code, name, a one-line description and minutes). No LO levels are shown to learners.
- Each deck ends with a **Check yourself** slide that repeats the opening "you will be able to" list for learners to tick off.
- Slides scale their text to fill the screen; look for the *Do you know?* / *Room tip* / *Just for fun* pill at the top right of many slides.
- Every code block has a **Copy** button for pasting into the compiler.
- Live widgets — Session 1: foreign-key simulator, column picker, WHERE explorer, forgotten-WHERE simulator, ORDER BY explorer. Session 2: join matcher, INNER vs LEFT switch, GROUP BY chart, one-number question builder. All widget numbers match SQLite on the same data.
- Colours are shades of blue and green. Fonts (IBM Plex Sans and IBM Plex Mono; SIL Open Font License) are embedded, so each deck and each notes page is one file that works offline.
