# Atria Structured Educator Observations (Prototype)

## What this includes
- **Observation form** (add observation)
- **Record view** (observation records)
- **Simulated observation data** (fictional/sample only)

## Files
- `atria_structured_educator_observations.html` - standalone website (observation form + record view + simulated data preloaded on first run).
- `simulated_observation_data.csv` - simulated/sample observation data (fictional students only).
- `README_Atria_Educator_Observations.txt` - this summary.

## Observation form (required fields / plain-language labels)
- **Student name / sample ID** (required, plain-language label) - identifies the simulated student record (e.g., "Sample Student 01"). This is the simulated student linkage (no real child).
- **Observation date** (required, date picker) - the date the observation was made.
- **Development category** (required) - one of the named categories below.
- **What did you observe?** (required) - plain-language observation note.
- Actions: **Save record** (saves the observation) and **Reset**.

All required fields are marked with `*` in the form.

## Named categories (covered, as per brief)
1. General development
2. Behaviour
3. Memory
4. Language proficiency
5. Comprehension
6. Conceptual understanding

## Record view (what is shown)
The "Observation records" view shows each saved record with:
- Student name / sample ID (simulated student linkage)
- Observation date
- Category (the chosen named category, visible on the record)
- Observation details (plain-language note)

Record view features: search, category filter, date sort (newest/oldest), delete, and **Export CSV**.

## Simulated observation data (visible sample records; non-identifying)
Fictional sample student records only (no real child personal information):

| Student name / sample ID | Observation date | Category | Observation (plain language) |
|---|---|---|---|
| Sample Student 01 | 2026-12-18 | Language proficiency | During circle time, the student named familiar classroom objects and used short sentences to describe a picture card. Responded to simple prompts with growing confidence. |
| Sample Student 02 | 2026-12-16 | Behaviour | Transitioned between activities with minimal prompting and waited for a turn during a small-group game. Needed one reminder to use an indoor voice. |
| Sample Student 01 | 2026-12-14 | Memory | Recalled three steps of a familiar classroom routine without prompts and remembered the names of two colours introduced earlier in the week. |
| Sample Student 03 | 2026-12-12 | Comprehension | After a short story, the student answered who and where questions correctly and pointed to the picture that matched the main event. |
| Sample Student 02 | 2026-12-09 | General development | Participated in a guided sorting activity, followed two-step directions, and stayed engaged for the full session with occasional encouragement. |
| Sample Student 03 | 2026-12-07 | Conceptual understanding | Sorted blocks by color and size independently and identified which group had more items when comparing two sets of counters. |

## How to run / verify
1. Open `atria_structured_educator_observations.html` in a modern browser (Chrome/Edge).
2. The 6 simulated observation records preload on first run (visible in **Observation records**).
3. Add a new observation using the form (sample student ID + date + category + observation) and click **Save record**.
4. Confirm the saved record appears in **Observation records** with the chosen category visible, the date, and the simulated student name (and can be filtered/searched/exported).

## Safety / privacy
- Standalone prototype only - not connected to the real Atria SIP Portal or any server.
- Browser-local storage only (demo).
- **No real child personal information.** Sample details are fictional/non-identifying (Sample Student 01/02/03 only). No names, DOBs, addresses, contacts, IDs, photos, or sensitive details.
