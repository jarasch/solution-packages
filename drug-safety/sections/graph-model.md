# Graph Model

## Node Types (6)

| Label | Key Property | Description |
|-------|-------------|-------------|
| `Case` | `caseId` | An adverse event report. Contains demographics (age, sex, weight), reporter details (occupation, country), and submission metadata. Carries secondary labels for querying by group. |
| `DrugCase` | `(primaryId, drugSeq)` | A specific drug instance within a case. Composite key: `primaryId` (= `Case.caseId`) + `drugSeq` (sequence number within the case). Holds dose and administration details. |
| `Drug` | `name` | A drug or biologic. Contains `activeIngredient` and `isValidatedTradeNameUsed` to distinguish trade names from generic names. |
| `Manufacturer` | `name` | The company that submitted the adverse event report to the FDA. |
| `Outcome` | `code` | The clinical outcome of the adverse event. Six standard FAERS codes: DE (Death), LT (Life-Threatening), HO (Hospitalization), DS (Disability), CA (Congenital Anomaly), OT (Other Serious). |
| `MedDraTerm` | `name` | A standardized Medical Dictionary for Regulatory Activities (MedDRA) term representing an adverse reaction, symptom, or condition. |

### Case Secondary Labels

`Case` nodes carry secondary labels that encode demographic groupings for efficient label-based filtering without WHERE clauses:

**Age group:** `Adult` (18–64), `Elderly` (65+), `Child` (2–11), `Adolescent` (12–17), `Infant` (<2)

**Sex:** `Male`, `Female`

**Reporter type:** `Consumer`, `HealthProfessional`

Example: `(c:Case:Elderly:Female)` is an elderly female patient. Secondary labels are applied via `CREATE` in `demo-seed.cypher` — they cannot be added idempotently with `MERGE`.

---

## Relationship Types (10)

### Drug Role Relationships

| Relationship | Pattern | Description |
|-------------|---------|-------------|
| `CONCERNS_DRUG` | `(:DrugCase)-[:CONCERNS_DRUG]->(:Drug)` | Links a specific drug exposure instance to its drug entity |
| `PRIMARY_SUSPECT_DRUG` | `(:Case)-[:PRIMARY_SUSPECT_DRUG]->(:DrugCase)` | The drug considered the primary cause of the adverse event |
| `SECONDARY_SUSPECT_DRUG` | `(:Case)-[:SECONDARY_SUSPECT_DRUG]->(:DrugCase)` | A drug considered a secondary contributor |
| `CONCOMITANT_DRUG` | `(:Case)-[:CONCOMITANT_DRUG]->(:DrugCase)` | A drug taken concurrently but not suspected of causing the event |
| `DRUG_NOT_ADMINISTERED` | `(:Case)-[:DRUG_NOT_ADMINISTERED]->(:DrugCase)` | A drug that was listed but not actually given — important for counterfactual analysis |
| `INTERACTING_DRUG` | `(:Drug)-[:INTERACTING_DRUG]->(:Drug)` | A known pharmacological interaction between two drugs |

### Clinical Relationships

| Relationship | Pattern | Properties |
|-------------|---------|------------|
| `HAS_OUTCOME` | `(:Case)-[:HAS_OUTCOME]->(:Outcome)` | — |
| `HAS_REACTION` | `(:Case)-[:HAS_REACTION]->(:MedDraTerm)` | — |
| `INDICATION_FOR_USE` | `(:DrugCase)-[:INDICATION_FOR_USE]->(:MedDraTerm)` | The clinical indication for which the drug was prescribed |
| `REPORTED_BY` | `(:Case)-[:REPORTED_BY]->(:Manufacturer)` | `manufacturerDate`, `notificationSendToManufacturer`, `manufacturerUniqueReportIdentifier` |

---

## DrugCase as an Intermediate Node

`DrugCase` is a reification node — it represents a specific drug exposure event rather than the drug itself. This is the canonical FAERS model: the same drug (`Aspirin`) can appear in multiple cases at different doses, via different routes, in different roles. The `DrugCase` node captures those context-specific details, while the `Drug` node captures the drug's identity and known properties.

The traversal pattern is always:
```
Case -[:PRIMARY_SUSPECT_DRUG|SECONDARY_SUSPECT_DRUG|...]-> DrugCase -[:CONCERNS_DRUG]-> Drug
```

Skipping `DrugCase` and querying directly from `Case` to `Drug` loses dose, route, and role information.
