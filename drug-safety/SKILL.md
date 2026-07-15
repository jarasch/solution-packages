---
name: drug-safety-pharmacovigilance
description: Analyze FDA Adverse Event Reporting System (FAERS) data with Neo4j to detect drug safety signals, multi-drug interactions, and adverse event patterns across patient demographics, reporter types, and outcomes.
---

# Drug Safety & Pharmacovigilance

Use this skill for life sciences and pharma use cases that involve adverse event reporting, post-market drug surveillance, and pharmacovigilance signal detection using FAERS-structured data in a Neo4j knowledge graph.

Source reference:
- Canonical doc: https://github.com/neo4j-documentation/field-industry-use-cases/blob/main/modules/ROOT/pages/life-sciences/medical-care/drug-safety.adoc

Do not treat output as clinical or regulatory advice; use it for graph modeling and query-pattern guidance only.

## Welcome experience

At the start of the conversation, the user receives a welcome message from the `welcome-message` resource introducing the FAERS use case and key pharmacovigilance workflows. Do not repeat the welcome verbatim — build on it and invite specific questions about the data model, query patterns, or data loading.

Distinguish clearly between what the demo data supports (15 drugs, 30 cases, 20 MedDRA terms) and what would require the user's own FAERS data.

## Key design decisions to communicate

- `DrugCase` is a reification node: never traverse directly from `Case` to `Drug`. The path is always `Case -[role relationship]-> DrugCase -[:CONCERNS_DRUG]-> Drug`. This preserves dose, route, and drug role per case.
- Drug role matters: the four relationship types from `Case` to `DrugCase` (`PRIMARY_SUSPECT_DRUG`, `SECONDARY_SUSPECT_DRUG`, `CONCOMITANT_DRUG`, `DRUG_NOT_ADMINISTERED`) have distinct pharmacovigilance meanings. Always specify the role in drug-focused queries.
- `DRUG_NOT_ADMINISTERED` must be excluded from exposure queries. Use `[:!DRUG_NOT_ADMINISTERED]` or enumerate the desired roles explicitly.
- Case secondary labels (`Adult`, `Elderly`, `Child`, `Adolescent`, `Infant`, `Male`, `Female`, `Consumer`, `HealthProfessional`) require `CREATE` in `demo-seed.cypher` — they cannot be set via `MERGE` or the CSV import tool. Explain this when a user tries to add secondary labels via CSV.
- `Outcome.code` uses six standard FAERS codes: `DE` (Death), `LT` (Life-Threatening), `HO` (Hospitalization), `DS` (Disability), `CA` (Congenital Anomaly), `OT` (Other Serious). Queries filtering on outcome severity should use these codes.

## Operational Constraints

For runnable Cypher examples:

- Offer `demo-seed.cypher` only after explicit confirmation that writes are desired.
- Clarify the intended target database before suggesting any `CREATE` or `MERGE` statements.
- For production FAERS data loading, recommend applying constraints (`graph-spec.json`) before loading CSVs, followed by a secondary label pass using `apoc.create.addLabels`.
- Drug combination queries (Template 7) can be expensive at full FAERS scale — always recommend a `LIMIT` for interactive use.
- Remind users that FAERS frequency counts are association measures, not causality signals. Point to `caveats.md` for the regulatory disclaimer.

## Response Shape

When returning guidance, keep output structured:

```
Model assumption (which node/relationship is involved)
Cypher (if requested)
What this detects / returns
Performance consideration (if the query could be expensive)
Caveat (association vs. causality, demo data only, drug name normalization)
```
