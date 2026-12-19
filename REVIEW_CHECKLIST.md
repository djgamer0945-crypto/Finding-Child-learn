# Review Checklist — Structured Educator Observations

This checklist maps the submission to the subtask requirements.

## Required by the brief
- [x] **Simple form and record view** for educator observations (`atria_structured_educator_observations.html`).
- [x] **Fields / selectable categories** for: General development, Behaviour, Memory, Language proficiency, Comprehension, Conceptual understanding.
- [x] **Observation text tied to a date** (required date field) **and the simulated student record** (required Student name / sample ID).
- [x] **Plain language** labels and notes.
- [x] **Chosen category visible when reading saved observations** (each record shows a `Category: ...` chip).
- [x] **Saving works**: submitting the form saves the entry and it appears in the Observation records view.
- [x] **No real child information** in samples (only `Sample Student 01/02/03`, fictional observations).

## Where to see it
- **Form (required fields visible):** Open `atria_structured_educator_observations.html` → "Add observation" (fields marked with `*`).
- **Record view (details visible):** "Observation records" shows simulated student, observation date, chosen category, and observation details for each record.
- **Simulated data:** Preloaded on first run in the app and listed in `simulated_observation_data.csv` / `README.md`.

## Quick verify
1. Open `atria_structured_educator_observations.html` in a browser.
2. Confirm 6 simulated records appear in **Observation records** (date + category + simulated student visible).
3. Add a new observation (sample ID + date + category + note) and click **Save record**.
4. Confirm the new entry appears with the chosen category visible.