# <font color='#1d4ed8'>Lecture Script: Snack App: Ingest, Clean, Explore</font>

---

## <font color='blue'>Agenda</font>

The lecture runs as four topics. Each topic ends with a quiz.

| Topic | What we do | Learning objectives covered | Minutes |
|:-:|:--|:--|:-:|
| 1 | Turn the module's notebook work into one runnable script | Convert a working notebook into a runnable Python script<br>Refactor an ad-hoc notebook cleaning sequence into a rerunnable ordered pipeline | 25 |
| 2 | Configure the project: secrets and pinned packages | Configure a .env file and load credentials from it at run time<br>Write a requirements.txt pinning the versions a project depends on | 20 |
| 3 | Stop one bad API response from stopping everything | Catch a failed request so one bad response does not stop the whole data pull | 30 |
| 4 | Put it in front of someone: a Streamlit page | Build a Streamlit page that filters a cleaned dataset and displays its exploratory charts | 30 |
| — | Closing: Outcome & Summary | | 15 |
| | **Total** | | **120** |

> <font color="red">**🎯 Instructor Note**</font> Pace: Topic 3 and Topic 4 are the deep ones — Topic 1-2 should move briskly since they mostly package work learners already did in 5.2, 7.1 and 7.2.

---

## <font color='blue'>Scenario</font>

Everything built this module on the Patna Zomato-style restaurant data — the API calls from 7.2, the cleaning and profiling habits from 7.1 — has lived in separate notebook cells so far.

**Before today:** re-running the analysis means re-opening a notebook, re-running cells in the right order by hand, and hoping nothing was skipped.

**After today:** one script pulls the data, cleans it, and a Streamlit page lets anyone — not just the person who wrote the notebook — filter and look at it in a browser.

> <font color="red">**🎯 Instructor Note**</font> This reuses the exact Masai FoodFinder Sandbox API from Session 7.2 (`http://127.0.0.1:8942` this session) and its invented Patna restaurant data; no claim is made about a real company.

---

## <font color='blue'>Problem Statement</font>

A learner's notebook works perfectly when they run it top to bottom themselves. The moment a teammate tries to rerun it, cell 14 fails — it depends on a variable that only exists because of a manual edit made in cell 9 three days ago and never re-run since. Worse, the API key the notebook calls is typed directly into a cell, in plain text, about to be pushed to a public GitHub repo as the module's final deliverable.

> <font color='purple'>**What has to change about how this code is organised before it's safe and reliable enough for someone else to run — or for the whole module to end up on GitHub?**</font>

> <font color="red">**🎯 Instructor Note**</font> Poll: "True or false: if a notebook runs top-to-bottom for you once, it will run the same way for anyone else, anytime." Give learners 30 seconds to respond in chat. Reveal the answer in the Closing.

---

## <font color='blue'>What We Will Use</font>

One project, four pieces: a script that replaces the notebook, a config file that replaces the hardcoded key, a safety net around the API call, and a page that replaces "send me the notebook."

| Topic | Tools | In one line |
|:-:|:--|:--|
| 1 | Plain `.py` functions, `if __name__ == "__main__"` | Turn notebook cells into an ordered, rerunnable pipeline |
| 2 | `python-dotenv`, `requirements.txt` | Keep secrets out of code, and pin exact package versions |
| 3 | `try` / `except`, `.raise_for_status()` | Let one bad response fail without taking down the whole pull |
| 4 | `streamlit` (`st.selectbox`, `st.slider`, `st.dataframe`, `st.bar_chart`) | A browser page anyone can filter, with no notebook required |

---

## <font color='blue'>How: Walking Through the Snack App</font>

```mermaid
flowchart LR
    A["Topic 1<br>Notebook to script"] --> B["Topic 2<br>Config &amp; packages"]
    B --> C["Topic 3<br>try/except"]
    C --> D["Topic 4<br>Streamlit page"]
    D --> E["Closing<br>Safe to share on GitHub"]
    style A fill:#dbeafe,stroke:#2563eb
    style B fill:#dcfce7,stroke:#16a34a
    style C fill:#fef3c7,stroke:#d97706
    style D fill:#ede9fe,stroke:#7c3aed
    style E fill:#fee2e2,stroke:#dc2626
```

---

## <font color='blue'>Topic 1: Turn the Module's Notebook Work into One Runnable Script</font> `25 min`

> <font color='purple'>**The notebook calls the API, cleans the result, and saves a file — across three separate cells. What does that same work look like as one script?**</font>

### <font color='green'>Example: the pipeline as three plain functions</font>

> <font color='purple'>**If each step becomes its own function, how does the script decide what order to run them in?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: running `python3 ingest_clean.py` from the terminal prints a single confirmation line, with no notebook or manual cell-order involved.

```python
import requests, pandas as pd

def fetch_restaurants(city):
    r = requests.get("http://127.0.0.1:8942/restaurants", params={"city": city})
    r.raise_for_status()
    return r.json()["results"]

def clean(records):
    df = pd.json_normalize(records, sep="_")
    return df.drop_duplicates(subset="id")
```

```python
if __name__ == "__main__":
    df = clean(fetch_restaurants("Patna"))
    df.to_csv("data/patna_restaurants_clean.csv", index=False)
    print(f"Saved {len(df)} cleaned rows to data/patna_restaurants_clean.csv")
```

**Output**

```
Saved 4 cleaned rows to data/patna_restaurants_clean.csv
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 3-6** `fetch_restaurants` is exactly the API call from Session 7.2, now wrapped as a function instead of a loose notebook cell.
- **Lines 8-9** `clean` is Session 7.1's `json_normalize` habit, also wrapped as a function.
- **`if __name__ == "__main__":`** is what makes this a script rather than just a library — it's the one place the functions actually get called, in a fixed order, every time.

> <font color='green'>**Result**</font> Running this file from the terminal always does ingest → clean → save, in that order, with nothing left to manually re-run out of sequence.

### <font color='green'>Extending it: what a notebook's ad-hoc order actually hides</font>

> <font color='purple'>**The Problem Statement's cell 14 depended on a manual edit in cell 9 three days earlier — what does turning this into a script actually fix about that?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask the room: in the script above, could `clean()` ever run before `fetch_restaurants()` by accident? Expected: no — the order is fixed in the code, not in whichever order a person happened to click "run" on cells.

#### <font color='#c2410c'>Logic Explanation</font>

- A notebook's real execution order is whatever order cells were *last run* in — which can silently drift from their order on the page after enough edits.
- A script has exactly one execution order: top to bottom, with function calls happening only where they're written.
- This is why "restart and run all" before sharing a notebook (today's deliverable goes to GitHub) matters — it's the only way to confirm the notebook's visual order matches its real one; a script never has this problem to begin with.

> <font color='green'>**Result**</font> The bug in the Problem Statement — a dependency that only worked because of a manual, unrepeated edit — cannot happen in a script, because there's no "last run order" separate from the code's own order.

> <font color='#b45309'>**Common mistake**</font> Treating a notebook that runs for you as proof it would run for anyone. The real test is "restart and run all" — or, better, moving the logic into a script where that question doesn't arise.

### <font color='purple'>Quiz 1</font>

**Question:** A notebook's cells currently run correctly in the order they were last executed, but that's different from their order on the page. What does converting this to a script change about that?

**Options:**
- A) Nothing — scripts have the same ordering risk as notebooks
- B) The script's execution order becomes exactly the order the code is written in, with no separate "last-run order" to drift
- C) The script automatically detects and fixes cell-order mistakes
- D) The script removes the need for functions entirely

**Correct Answer:** B

**Explanation:**
- **A)** A notebook's "last executed order" and its visual cell order genuinely can diverge; a plain script has no equivalent second ordering to drift from the first.
- **B)** Correct. A script runs exactly top to bottom as written — there's no separate notion of "the order I happened to click run in" that could disagree with the code on the page.
- **C)** Nothing detects or fixes this automatically; converting to a script sidesteps the problem rather than solving it after the fact.
- **D)** Functions are exactly how Topic 1's script organises the pipeline — the fix isn't to remove them.

---

## <font color='blue'>Topic 2: Configure the Project — Secrets and Pinned Packages</font> `20 min`

> <font color='purple'>**The Problem Statement's API key is typed directly into a notebook cell, about to go to GitHub along with it. Where should it actually live?**</font>

### <font color='green'>Example: loading credentials from a .env file</font>

> <font color='purple'>**If the key isn't in the code, where does the running script actually get it from?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the script prints the API base URL in full, but only the first few characters of the key — enough to confirm it loaded, without ever printing (or risking leaking) the whole thing.

A `.env` file, kept out of GitHub (`.gitignore`), holds:

```
SNACKAPP_API_BASE=http://127.0.0.1:8942
SNACKAPP_API_KEY=sk_demo_8f21c9
```

```python
from dotenv import load_dotenv
import os

load_dotenv(dotenv_path=".env")
print("API_BASE:", os.getenv("SNACKAPP_API_BASE"))
print("API_KEY starts with:", os.getenv("SNACKAPP_API_KEY")[:7] + "...")
```

**Output**

```
API_BASE: http://127.0.0.1:8942
API_KEY starts with: sk_demo...
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 4** `load_dotenv` reads the `.env` file and sets each line as an environment variable for this process only.
- **Lines 5-6** `os.getenv` reads those variables back — the key never appears as a literal string anywhere in the Python file itself.

> <font color='green'>**Result**</font> The code that goes to GitHub never contains the actual key — only a reference to an environment variable that `.env` (itself excluded from GitHub) supplies at run time.

### <font color='green'>Extending it: pinning exact versions in requirements.txt</font>

> <font color='purple'>**A teammate clones the repo and runs the script six months from now — what stops a newer, incompatible version of `pandas` from silently breaking it?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask for a prediction: should `requirements.txt` just list package names, or names with exact versions? Expected: exact versions — a name alone lets `pip` install whatever is newest at install time.

```python
# requirements.txt
requests==2.34.2
pandas==3.0.5
python-dotenv==1.2.3
streamlit==1.67.0
```

> <font color='green'>**Result</font>** `pip install -r requirements.txt` installs exactly these versions, every time, on every machine — not "whatever's newest today."

> <font color='#b45309'>**Common mistake**</font> Writing `requirements.txt` from memory instead of from what's actually installed (`pip freeze`). A guessed version can simply not exist, or quietly differ from what the code was actually tested against.

### <font color='purple'>Quiz 2</font>

**Question:** A `requirements.txt` lists `pandas` with no version number. Six months later, a teammate installs the project and gets a different pandas behaviour than the original author saw. Why?

**Options:**
- A) `pip` installed whichever pandas version was newest at that later install time
- B) `.env` files expire after a few months
- C) Streamlit requires a specific pandas version and silently downgraded it
- D) requirements.txt files are ignored after six months

**Correct Answer:** A

**Explanation:**
- **A)** Correct. Without a pinned version, `pip install -r requirements.txt` always grabs the latest available release at install time, which can differ months apart.
- **B)** `.env` files don't expire — this has nothing to do with the credentials setup from the Example.
- **C)** Streamlit doesn't silently downgrade other packages; any version conflict it has would raise an explicit error, not a quiet behaviour change.
- **D)** requirements.txt has no expiry — it's read fresh on every install, which is exactly the problem when it has no pinned version.

---

## <font color='blue'>Topic 3: Stop One Bad API Response from Stopping Everything</font> `30 min`

> <font color='purple'>**The script now pulls several restaurants by id. What happens if just one of those ids doesn't exist?**</font>

### <font color='green'>Example: the pull without any error handling</font>

> <font color='purple'>**If one id out of four is invalid, does the script still save the other three?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the whole script crashes on the first bad id — none of the three good restaurants get saved, even though their calls would have succeeded.

```python
import requests

ids_to_fetch = [101, 103, 999, 106]
results = []
for rid in ids_to_fetch:
    r = requests.get(f"http://127.0.0.1:8942/restaurants/{rid}")
    r.raise_for_status()
    results.append(r.json())

print(f"pulled: {len(results)}")
```

**Output**

```
Traceback (most recent call last):
  File "pull.py", line 7, in <module>
    r.raise_for_status()
    ~~~~~~~~~~~~~~~~~~~^^
requests.exceptions.HTTPError: 404 Client Error: Not Found for url: http://127.0.0.1:8942/restaurants/999
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 7** `.raise_for_status()` turns a 404 response (Session 7.2's status-code lesson) into a Python exception.
- **Line 8** Nothing catches that exception, so the whole script stops — the `print` on the last line never runs, and none of the 3 good restaurants that were about to succeed get saved either.

> <font color='green'>**Result</font>** One bad id (999) took down the entire pull, including the 3 ids that would have worked fine.

### <font color='green'>Extending it: the same pull, with try/except</font>

> <font color='purple'>**What's the minimum change that lets the 3 good ids still get saved?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask for a prediction: how many results and how many failures, out of the same 4 ids? Expected: 3 results, 1 failure (id 999).

```python
results, failed = [], []
for rid in ids_to_fetch:
    try:
        r = requests.get(f"http://127.0.0.1:8942/restaurants/{rid}")
        r.raise_for_status()
        results.append(r.json())
    except requests.exceptions.HTTPError:
        failed.append(rid)

print(f"pulled: {len(results)}, failed: {failed}")
```

**Output**

```
pulled: 3, failed: [999]
```

#### <font color='#c2410c'>Code Explanation</font>

- **Line 3** `try:` wraps only the risky part — the network call and the status check.
- **Line 7** `except requests.exceptions.HTTPError:` catches exactly the error `.raise_for_status()` raises, and nothing else — a genuine network outage would still raise a different, uncaught exception type, which is deliberate.
- **Line 8** `failed.append(rid)` records which id failed instead of silently losing that information.

> <font color='green'>**Result**</font> The 3 good restaurants are pulled and saved; only the genuinely bad id is recorded as failed, by name, instead of crashing everything.

> <font color='#b45309'>**Common mistake**</font> Writing a bare `except:` that catches every possible error. That would also hide a real bug (a typo in the URL, the server being down entirely) as if it were just one bad restaurant id — `except requests.exceptions.HTTPError:` catches only what this specific line can actually raise.

### <font color='purple'>Quiz 3</font>

**Question:** A loop pulls 10 restaurant ids. One id returns a 404. Without any try/except, what happens to the other 9?

**Options:**
- A) They are pulled first, then the loop stops at the bad one
- B) They are automatically retried with a different id
- C) The script crashes at the bad id, and none of the ids after it in the loop are ever pulled
- D) Nothing — 404 errors are ignored by requests.get() automatically

**Correct Answer:** C

**Explanation:**
- **A)** The loop processes ids in order; it does not skip ahead to handle easier ones first.
- **B)** Nothing in this code retries or substitutes a different id automatically.
- **C)** Correct. `.raise_for_status()` raises on the bad id, and with nothing to catch it, the script stops right there — any id later in the loop than the failing one is never reached.
- **D)** `requests.get()` itself doesn't raise on a 404; `.raise_for_status()` is what turns it into an exception, and here nothing catches that exception.

---

## <font color='blue'>Topic 4: Put It in Front of Someone — a Streamlit Page</font> `30 min`

> <font color='purple'>**The data is now reliably pulled and cleaned. How does someone who isn't comfortable opening a notebook actually look at it?**</font>

### <font color='green'>Example: a filterable Streamlit page</font>

> <font color='purple'>**What does "filter by city and minimum rating" look like as something a non-coder can click?**</font>

**Predict before running: What will happen?**

> <font color="red">**🎯 Instructor Note**</font> Expected: the page shows a city dropdown (only "Patna," since that's the only city this run pulled), a rating slider defaulting to 4.0, and a table plus a bar chart of whatever matches.

```python
import streamlit as st
import pandas as pd

st.title("Patna Restaurant Explorer")
df = pd.read_csv("data/patna_restaurants_clean.csv")

city = st.selectbox("Choose a city", sorted(df["city"].unique()))
min_rating = st.slider("Minimum rating", 3.0, 5.0, 4.0, 0.1)

filtered = df[(df["city"] == city) & (df["rating"] >= min_rating)]
st.write(f"{len(filtered)} restaurants match")
st.dataframe(filtered[["name", "cuisine", "rating"]])
st.bar_chart(filtered.set_index("name")["rating"])
```

**Output** (captured by actually running this page with Streamlit's `AppTest`, default slider at 4.0)

```
title: Patna Restaurant Explorer
selectbox options: ['Patna']
slider value: 4.0
4 restaurants match
     name          cuisine        rating
Spice Route     North Indian      4.5
Curry Leaf Kitchen  South Indian  4.2
Momo Express        Tibetan       4.8
Biryani House       Biryani       4.6
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 7-8** `st.selectbox` and `st.slider` are the actual clickable controls — no code editing needed to use them.
- **Line 10** the filter logic is the same pandas line a notebook would use; Streamlit just reruns the whole script every time a control changes.
- **Lines 12-13** `st.dataframe` and `st.bar_chart` render the result as a table and a chart, live, in the browser.

> <font color='green'>**Result**</font> At the default rating of 4.0, all 4 Patna restaurants qualify — a teammate can raise that slider to 4.5 themselves and watch the table and chart update, without touching a line of code.

### <font color='green'>Extending it: raising the bar</font>

> <font color='purple'>**If the rating slider is raised to 4.6, how many restaurants still qualify?**</font>

> <font color="red">**🎯 Instructor Note**</font> Ask the room to predict, then confirm: 4.5-rated Spice Route should now fall out, leaving 2.

```python
filtered_46 = df[(df["city"] == "Patna") & (df["rating"] >= 4.6)]
print(len(filtered_46))
print(filtered_46[["name", "rating"]].to_string(index=False))
```

**Output**

```
2
     name  rating
Momo Express     4.8
Biryani House     4.6
```

> <font color='green'>**Result**</font> Raising the slider from 4.0 to 4.6 drops Spice Route (4.5) out of the match — exactly the live-filtering behaviour the page promises, without anyone editing the underlying script.

<p align="center"><img src="images/01_patna_restaurant_ratings.png" alt="Horizontal bar chart of the 4 cleaned Patna restaurants' ratings, with a dashed line at the 4.6 slider position; Spice Route and Curry Leaf Kitchen fall below it" width="900"></p>

> <font color='#b45309'>**Common mistake**</font> Assuming a Streamlit script runs top-to-bottom once, like a normal script. It actually reruns the *entire* file from top to bottom every time a widget changes — which is why the filtering line has to stay cheap enough to rerun instantly.

### <font color='purple'>Quiz 4</font>

**Question:** A learner changes the rating slider from 4.0 to 4.6 on a running Streamlit page. What actually happens behind the scenes?

**Options:**
- A) Only the one line computing `filtered` re-runs
- B) The page sends the new value to a separate database to be processed
- C) Nothing changes until the page is manually refreshed
- D) The entire script reruns from top to bottom with the new slider value

**Correct Answer:** D

**Explanation:**
- **A)** Streamlit doesn't selectively re-run single lines — it reruns the whole script file top to bottom on every interaction.
- **B)** There is no separate database in this app; the filter runs directly on the CSV already loaded into memory.
- **C)** No manual refresh is needed — Streamlit reruns automatically the moment a widget's value changes.
- **D)** Correct. Every widget change triggers a full rerun of the script, with the widget's new value available — this is why Topic 4's Common Mistake calls out keeping the filtering logic cheap.

---

## <font color='blue'>Closing: Outcome & Summary</font> `15 min`

> <font color='purple'>**1. Going back to the Problem Statement: does the finished project still have an API key sitting in plain text anywhere a teammate — or GitHub — would see it?**</font>

No — Topic 2 moved it into `.env`, which is excluded from the GitHub push entirely; the script only ever reads an environment variable.

> <font color='purple'>**2. And does the project still crash entirely if one restaurant id is bad?**</font>

```python
summary = {
    "script_has_fixed_order": True,
    "secrets_outside_code": True,
    "survives_one_bad_id": True,
    "viewable_without_notebook": True,
}
print(summary)
```

**Output**

```
{'script_has_fixed_order': True, 'secrets_outside_code': True, 'survives_one_bad_id': True, 'viewable_without_notebook': True}
```

#### <font color='#c2410c'>Code Explanation</font>

- **Lines 1-6** restate each Topic's fix as a plain flag, reusing exactly what Topics 1-4 each demonstrated.

### <font color='green'>Outcome</font>

| | The Problem Statement's notebook | The finished Snack App |
|:--|:-:|:-:|
| Execution order | Whatever order cells were last run | Fixed, top to bottom, every time |
| API key | Typed directly into a cell | Read from `.env`, excluded from GitHub |
| One bad restaurant id | Crashes the whole pull | Logged as failed; everything else still saved |
| Who can use it | Only someone comfortable with notebooks | Anyone, through the Streamlit page |

> <font color='green'>**Therefore,**</font> the project is now safe to push to GitHub as this module's deliverable — no secret in the code, a fixed execution order, a pull that survives a bad id, and a page a non-coder can actually use.

> <font color="red">**🎯 Instructor Note**</font> Reveal the opening poll: "a notebook that runs for you once will run the same way for anyone else, anytime" is false — exactly the gap this whole session closes.

### <font color='green'>Summary</font>

| Learning objective | Takeaway |
|:--|:--|
| Convert a notebook into a runnable script | Wrap each notebook step as a function, call them in a fixed order under `if __name__ == "__main__":` |
| Refactor ad-hoc cleaning into a rerunnable pipeline | A script's execution order is the code's order — no separate "last-run order" to drift from it |
| Configure a .env file and load credentials | `load_dotenv()` + `os.getenv()` keeps the actual key out of any file that reaches GitHub |
| Write a requirements.txt pinning versions | An exact version (`pandas==3.0.5`) installs identically months later; no version pins the newest release at install time |
| Catch a failed request with try/except | Wrap only the risky call; catch the specific exception type it raises, not every possible error |
| Build a filterable Streamlit page | Widgets plus a rerun-the-whole-script model turn a notebook's filter logic into something anyone can click |
| **Practical value** | This is exactly what makes a module's work safe to hand off — to a teammate, to GitHub, or to a non-technical stakeholder |

---

# <font color='red'>Launch the Feedback Poll</font>

> <font color="red">**🎯 Instructor Note**</font> Reminder: launch the feedback poll now to collect learner feedback.
