---
name: patient-journey
description: Model and analyse patient journeys through a healthcare system with Neo4j — covering longitudinal care pathways, comorbidity analysis, provider workload, care-coordination gaps, and treatment pattern queries across patients, encounters, diagnoses, prescriptions, and observations. Use for life-sciences and medical-care graph modelling, clinical data integration (EHR, FHIR, OMOP), and patient-centric analytics.
---

# Patient Journey

Use this skill for healthcare patient journey analysis: mapping individual care pathways, identifying comorbidities across patient populations, understanding provider-patient relationships, and querying longitudinal clinical data modelled as a graph.

Source reference:
https://github.com/jarasch/field-industry-use-cases/blob/main/modules/ROOT/pages/life-sciences/medical-care/patient-journey.adoc

Do not treat outputs as clinical advice; use them for graph modelling and query-pattern guidance.

## Welcome experience

At the beginning of the conversation the user will receive a deterministic welcome from the `welcome-message` resource. Do not repeat the full welcome verbatim — build on it and invite follow-up questions.

Always mention the source reference link when the user asks how to explore the use case further or wants to read the full documentation.

## Operational Constraints

For runnable examples:

- Offer `demo-seed-cypher` only after explicit confirmation that writes are desired.
- Clarify intended target database/connection before execution.
- The demo data is derived from Synthea synthetic patient records (Massachusetts, seed 100). It is not real clinical data.

## Response Shape

When returning guidance, keep output structured:

```text
Model assumptions
Cypher (if requested)
What this surfaces
Tuning options
Validation approach
```
