# chandramouli-curriculum

Pre-reads and lecture scripts for batches owned by **Chandramouli C** (CC).

## Structure

```
chandramouli-curriculum/
├── README.md
├── templates/
│   ├── pre-read-template.md
│   └── lecture-script-template.md
└── <batch-id>/                      ← one folder per batch (ID from the INI sheet)
    └── module-01-<topic>/
        └── lecture-01-<topic>/
            ├── pre-read.md
            └── lecture-script.md
```

Batches created before the layout above use the calendar-title layout instead:
`<batch-id>/Module N/<Session title as per calendar>/Lecture Script/instructor_script.md` and `.../Pre reads/pre_read.md`
(IIITD-DSAIML-EN-I-2611, IITP-AIML-TA-III-2610, BITSoM-BA-EN-IV-2609 under `Additional Sessions/SQL/`, and IITH-AIMLX-EN-II-2607 under `PSC Session - Keras/`). Each batch README says which layout it uses.

## Batches

| Batch ID (INI sheet) | Folder |
|---|---|
| BITSoM-BA-EN-IV-2609 | [bitsom-ba-en-iv-2609/](bitsom-ba-en-iv-2609/) — Additional Sessions → SQL (2 sessions: scripts, pre-reads, resources, interactive decks) |
| IIITD-DSAIML-EN-I-2611 | [iiitd-dsaiml-en-i-2611/](iiitd-dsaiml-en-i-2611/) |
| IIITD-DSAIML-TA-I-2611 | [iiitd-dsaiml-ta-i-2611/](iiitd-dsaiml-ta-i-2611/) — start postponed to Jan 2027; includes Module 0 filler sessions |
| IIITD-DSAIML-TE-I-2611 | [iiitd-dsaiml-te-i-2611/](iiitd-dsaiml-te-i-2611/) — start postponed to Jan 2027; includes Module 0 filler sessions |
| IITH-AIMLX-EN-II-2607 | [iith-aimlx-en-ii-2607/](iith-aimlx-en-ii-2607/) — PSC Session - Keras (Bike-Share Rush Hour: script, pre-read, interactive deck, TA guide) |
| IITP-AIML-TA-III-2610 | [iitp-aiml-ta-iii-2610/](iitp-aiml-ta-iii-2610/) |

## Naming rules

- Lowercase and hyphens only.
- Number modules and lectures with two digits: `module-01-<topic>`, `lecture-01-<topic>`.
- Every lecture folder holds `pre-read.md` and `lecture-script.md`, plus an optional `mentimeter-questions.csv`.
- Everyone, including aligning SMEs, starts from the files in `templates/`.
