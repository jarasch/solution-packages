A patient journey is the complete sequence of healthcare interactions a person experiences — across providers, facilities, diagnoses, treatments, and time.

Use this skill for graph-based patient journey modelling, longitudinal care-pathway analysis, comorbidity discovery, and provider or population-level analytics.

Core objective:

```text
Patient -> Encounter -> Encounter -> ... (sequential care pathway)
                |           |
           Condition    Observation
           Drug         Provider -> Organisation
```

Patient journey data is heterogeneous and deeply interconnected: a patient's dietary habits influence metabolic conditions, exercise patterns correlate with cardiovascular outcomes, and environmental exposures connect to respiratory diseases. Neo4j's graph model naturally represents these multi-dimensional relationships without requiring complex relational joins.

The model aligns with the OMOP Common Data Model, representing clinical concepts (`Condition`, `Drug`, `Observation`) as nodes with standardised coded values (SNOMED CT, RxNorm, LOINC) and clinical events as relationships (`DIAGNOSED`, `PRESCRIBED`, `HAS_OBSERVATION`).

Treat query results as analytical leads and investigative starting points, not as clinical diagnoses or regulatory conclusions.
