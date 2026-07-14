Use `query-templates` resource for runnable Cypher.

Template usage:

- **Patient's prescribed drugs**: first pass to verify the model is loaded and `PRESCRIBED` relationships exist for a known patient.
- **Patient's diagnosed conditions**: validate `DIAGNOSED` relationships; confirm SNOMED codes are populated correctly.
- **Comorbidities of other patients with same condition**: the core cross-patient pattern — requires `Condition` nodes to be shared (same `code` = same node). If this returns zero rows, check that the same SNOMED code appears for multiple patients.
- **Comorbidities for a condition**: condition-centric aggregate — useful for clinical decision support; order by `Occurrences DESC` to surface the most clinically significant co-occurring conditions.
- **Provider workload**: pivots to the provider dimension; useful for resource allocation and care-coordination analysis.

Guidance:

- `NEXT` chain traversal is useful for sequential pathway queries but can be expensive if patients have hundreds of encounters; always add a depth bound (e.g. `{1,200}`).
- `Condition` and `Drug` nodes are shared across patients by `code`. If they were imported as per-encounter nodes (unique per row), comorbidity queries will return zero results — verify with `MATCH (c:Condition) RETURN count(c)` and compare against the number of unique condition codes in the data.
- For population-scale comorbidity queries, consider projecting a GDS graph rather than running full Cypher traversals in production.
- APOC is not required for any of the core templates.
