<div align="center">

![Atria Structured Educator Observations](assets/hero-banner.svg)

# Atria — Structured Educator Observations

**A simple, standalone prototype for recording educator observations with a clear form, a readable record view, and simulated (non-identifying) sample data.**

![Status](https://img.shields.io/badge/status-prototype-7c3aed?style=for-the-badge)
![Type](https://img.shields.io/badge/type-standalone_HTML-0f766e?style=for-the-badge)
![Data](https://img.shields.io/badge/data-simulated_only-f59e0b?style=for-the-badge)
![Privacy](https://img.shields.io/badge/privacy-no_real_child_info-10b981?style=for-the-badge)

</div>

---

## ✅ Review checklist (for submission/review)

- Form + record view implemented (`atria_structured_educator_observations.html`)
- Required fields visible (`*`): Student name/sample ID, Observation date, Development category, What did you observe?
- Named categories (all 6): General development, Behaviour, Memory, Language proficiency, Comprehension, Conceptual understanding
- Each record shows: simulated student, date, chosen category (visible), observation details
- Simulated data only (Sample Student 01/02/03), no real child information
- Full checklist: [`REVIEW_CHECKLIST.md`](REVIEW_CHECKLIST.md)

![Form and record view preview](assets/form-record-preview.svg)

## ✨ What this prototype includes

| Feature | What you get |
|---|---|
| 📝 **Observation form** | A plain-language form to add a new observation |
| 📋 **Record view** | A list of saved observations with search, filter, sort, delete, and CSV export |
| 🧪 **Simulated data** | Preloaded fictional sample records (no real child information) |
| 💾 **Local save** | Saves entries in browser local storage (demo only) |

---

## 🧩 Named observation categories (per brief)

The form uses the 6 named categories below. The selected category is **visible on every saved record** in the record view.

![Six named observation categories](assets/categories-3d.svg)

- **General development**
- **Behaviour**
- **Memory**
- **Language proficiency**
- **Comprehension**
- **Conceptual understanding**

---

## 📝 Observation form (required fields visible)

The form makes required fields clear (marked with `*`) and uses plain language:

| Field | Required | Details |
|---|:---:|---|
| **Student name / sample ID** | ✅ | Simulated student linkage (e.g. `Sample Student 01`) — no real child |
| **Observation date** | ✅ | Date picker (the observation is tied to a date) |
| **Development category** | ✅ | One of the 6 named categories above |
| **What did you observe?** | ✅ | Plain-language observation note |
| **Save record / Reset** | — | Saves the entry and shows it in the record view |

> 🔒 All sample names are simulated. No real child personal information is used.

---

## 📋 Record view (details visible)

Each saved record shows:

- **Simulated student name / sample ID** (student linkage)
- **Observation date**
- **Chosen category** (visible as a labeled chip, e.g. `Category: Memory`)
- **Observation details** (plain-language note)

**Record view tools:** search, category filter, date sort (newest/oldest), delete, and **Export CSV**.

---

## 🧪 Simulated observation data (visible sample records)

Fictional sample student records only (`Sample Student 01/02/03`). No real child personal information.

| Student (simulated) | Date | Category | Observation (plain language) |
|---|---|---|---|
| Sample Student 01 | 2026-12-18 | Language proficiency | During circle time, the student named familiar classroom objects and used short sentences to describe a picture card. Responded to simple prompts with growing confidence. |
| Sample Student 02 | 2026-12-16 | Behaviour | Transitioned between activities with minimal prompting and waited for a turn during a small-group game. Needed one reminder to use an indoor voice. |
| Sample Student 01 | 2026-12-14 | Memory | Recalled three steps of a familiar classroom routine without prompts and remembered the names of two colours introduced earlier in the week. |
| Sample Student 03 | 2026-12-12 | Comprehension | After a short story, the student answered who and where questions correctly and pointed to the picture that matched the main event. |
| Sample Student 02 | 2026-12-09 | General development | Participated in a guided sorting activity, followed two-step directions, and stayed engaged for the full session with occasional encouragement. |
| Sample Student 03 | 2026-12-07 | Conceptual understanding | Sorted blocks by color and size independently and identified which group had more items when comparing two sets of counters. |

The same simulated data is also provided in [`simulated_observation_data.csv`](simulated_observation_data.csv).

---

## ▶️ How to run / verify

1. Open [`atria_structured_educator_observations.html`](atria_structured_educator_observations.html) in a modern browser (Chrome/Edge).
2. The **6 simulated observation records** preload on first run (visible in **Observation records**).
3. Add a new observation (sample student ID + date + category + observation) and click **Save record**.
4. Confirm the saved record appears in **Observation records** with the **chosen category visible**, the **date**, and the **simulated student name**.

---

## 🗂️ Project files

```text
.
├── atria_structured_educator_observations.html   # Form + record view (standalone prototype)
├── simulated_observation_data.csv                 # Simulated sample data (fictional only)
├── README.md                                      # This repo page
├── README_Atria_Educator_Observations.txt        # Text summary
└── assets/
    ├── hero-banner.svg                            # Hero image
    └── categories-3d.svg                          # 3D-style category graphic
```

---

## 🛡️ Safety / privacy

- **Standalone prototype only** — not connected to the real Atria SIP Portal or any server.
- **Browser-local storage only** (demo).
- **No real child personal information.** All sample details are fictional/non-identifying (`Sample Student 01/02/03` only). No names, DOBs, addresses, contacts, IDs, photos, or sensitive details.

<div align="center">

**Built for the “Add structured educator observations” subtask (Atria learning progress tracking).**

</div>
