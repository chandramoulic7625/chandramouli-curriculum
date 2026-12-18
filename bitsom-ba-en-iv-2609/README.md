# BITSoM-BA-EN-IV-2609

Folder layout: `Additional Sessions/<track>/<Session title>/` with `Lecture Script/instructor_script.md`, `Pre reads/pre_read.md` and `Slides/`, as in the calendar-title layout described in the root [README](../README.md).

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
| `Slides/SQL Session N - Interactive Deck.html` | Interactive HTML deck (Session 1: 24 slides, Session 2: 23). Open in Chrome or Safari and present full screen |

### Using the decks

- Keys: ← → move, **T** opens the Topics dashboard; each topic card jumps to its topic.
- Every code block has a **Copy** button for pasting into the compiler.
- Live widgets — Session 1: foreign-key simulator, column picker, WHERE explorer, forgotten-WHERE simulator, ORDER BY explorer. Session 2: join matcher, INNER vs LEFT switch, GROUP BY chart, one-number question builder. All widget numbers match SQLite on the same data.
- Fonts (Outfit, Instrument Sans, JetBrains Mono; SIL Open Font License) are embedded, so each deck is one file that works offline.
