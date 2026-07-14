Start with a single patient, then broaden to populations and cross-patient patterns:

1. **Single-patient pathway** — retrieve a patient's encounters in chronological order via `NEXT` chains; check prescribed drugs and diagnosed conditions per encounter.
2. **Provider and organisation view** — pivot to the attending provider: which patients did they see, with which conditions and prescriptions?
3. **Comorbidity discovery** — identify conditions that co-occur at the same encounter; find which comorbidities are shared across patients with a given condition.
4. **Population cohort** — aggregate across all patients: which conditions are most common, which drugs are most frequently prescribed, which provider sees the highest patient load?
5. **Graph Data Science (GDS)** — apply community detection to cluster patients by similar clinical trajectories; use PageRank or Degree Centrality to surface critical diagnoses or high-impact providers; run path-finding to identify optimal care sequences from historical data.

This progression improves explainability: start with a known patient, validate the model, then expand to population analytics. Add GDS only once the base graph is confirmed correct.

When query cost is a concern, always bound `NEXT` chain traversals with a maximum depth and apply `LIMIT` before aggregation on population queries.
