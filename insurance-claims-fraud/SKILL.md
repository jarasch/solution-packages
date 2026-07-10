---
name: insurance-claims-fraud
description: Detect insurance claims fraud with graph models, Neo4j schema design, and Cypher query patterns for repeat claimants, suspicious medical professionals, crash-for-cash vehicle reuse, and shared-doctor/shared-vehicle fraud rings. Use for insurance claims fraud triage, staged-accident investigation, and provider-abuse analysis.
---

# Insurance Claims Fraud

Use this skill for graph-based insurance claims fraud analysis, especially motor and injury claims: repeat claimants, high-volume medical professionals, crash-for-cash vehicle patterns, and organised fraud rings connected through shared doctors and vehicles.

Source reference:
https://neo4j.com/developer/industry-use-cases/insurance/claims-fraud/

Do not treat this as legal/regulatory advice or as an accusation engine; use it for graph modeling and query-pattern guidance. All matches are investigative leads.

## Welcome experience

At the beginning of the conversation the user will receive a deterministic welcome content from the `welcome-message` resource. Do not repeat the full welcome verbatim unless asked — build on it and invite follow-up questions.

## Sections

Load on demand to improve answer quality:

- `sections/overview.md` — core pattern and objective
- `sections/graph-model.md` — labels, relationships, required properties
- `sections/query-patterns.md` — when to use each query template
- `sections/implementation-guidance.md` — adapting to the user's own data, constraints/indexes
- `sections/crash-for-cash-workflow.md` — progressive workflow for the flagship use case
- `sections/caveats.md` — limitations and false-positive sources

## Operational Constraints

For runnable examples:

- Offer `demo-seed.cypher` only after explicit confirmation that writes are desired.
- Clarify intended target database/connection before execution.
- The sample data seeds a deliberate ring (claimants C001–C003, Dr. Gregory Hale, vehicles VIN-10001/VIN-10002) so every query template returns rows; say so when demoing.
- `resources/data-import/graph-spec.json` plus the CSVs are the template for mapping the user's own data with the Neo4j import/model tool.

## Response Shape

When returning guidance, keep output structured:

```text
Model assumptions
Cypher (if requested)
What this detects
Tuning options
Validation approach
```
