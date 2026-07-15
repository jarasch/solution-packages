Use `query-templates` resource for runnable Cypher.

## Pipeline intelligence templates

- **Company therapeutic focus** — baseline query; run first after loading data to confirm `IN_PIPELINE` and `TREATS` relationships are populated.
- **Competitive landscape for a target** — the core competitive query. Requires `TARGETS` relationships from `Drug` to `Protein`. If it returns zero rows, check that protein names match exactly between the demo seed and the query parameter.
- **Disease pipeline intensity** — aggregates across all companies for a disease. Returns most-advanced phase per company. Useful for market entry assessment.
- **Failed programs analysis** — requires `Phase {name: 'Discontinued'}` nodes and `termination_reason` on `ClinicalTrial`. If `termination_reason` is null, the query still returns the program but with a null reason column.
- **Acquisition target analysis** — filters by `company.market_cap < threshold`. Requires `market_cap` to be stored as a numeric value; it is stored as an integer in the demo data but imported as a string — cast with `toInteger(company.market_cap)` if querying the CSV-imported graph.

## Patent intelligence templates

- **Patent competitive overlap** — finds company pairs sharing the same protein target and disease in patents. Requires both `TARGETS` and `TREATS` relationships on `Patent` nodes. Returns pairs ordered by overlap score.

## Publication intelligence templates

- **Institutional publication hotspots** — traverses Publication → Gene → Disease and Publication → Author → Institution. Requires `MENTIONS` relationships on publications and `AFFILIATED_WITH` on authors.

## Unified cross-domain template

- **Unified intelligence path** — traverses all three layers. Requires `Gene.CODES_FOR.Protein` links to be present; without them, the publication layer does not connect to the pipeline layer. Run a validation query first: `MATCH (g:Gene)-[:CODES_FOR]->(p:Protein) RETURN count(*)`.

## General guidance

- All protein/disease name filters are case-sensitive; use the exact strings from the demo data (e.g. `'BACE1'`, `"Alzheimer's Disease"`).
- For large production graphs, add `LIMIT` before returning results from population-wide queries (disease pipeline intensity, patent overlap).
- Phase number comparisons (`phase.number >= 2`) are more robust than name string comparisons for filtering advanced programs.
- APOC is not required for any of the core templates.
