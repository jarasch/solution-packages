The unified competitive intelligence model spans three domains with shared hub nodes.

## Shared nodes (all three domains)

- `Company` — pharmaceutical or biotech company. Properties: `name`, `country`, `market_cap`, `focus`. Serves as the `Owner` node in patent intelligence.
- `Disease` — therapeutic area. Properties: `name`, `icd10`, `prevalence`, `market_size`.
- `Protein` — drug target or protein. Properties: `name`, `uniprot`, `function`, `type`. Serves as the `Target` node in patent intelligence.
- `Gene` — gene entry. Properties: `symbol`, `name`, `chromosome`. Connects to `Protein` via `CODES_FOR`.

## Pipeline nodes

- `Drug` — development asset or approved product. Properties: `id`, `name`, `mechanism`, `administration`, `status` (Active / Approved / Discontinued).
- `ClinicalTrial` — registered trial. Properties: `nct_id`, `title`, `status`, `start_date`, `enrollment`, optional `termination_reason`.
- `Phase` — development stage. Properties: `name`, `number` (1/2/3 = clinical phases; 4 = Approved; -1 = Discontinued).

## Patent nodes

- `Patent` — filing. Properties: `id`, `title`, `filing_date`, `status`.
- `Claim` — patent claim. Properties: `number`, `text`, `independent`.
- `Mechanism` — drug mechanism class. Properties: `name`, `class` (Small molecule / Biologic / Antibody).
- `Inventor` — named inventor. Properties: `name`, `expertise`.
- `Family` — patent family. Properties: `id`, `priority_date`.

## Publication nodes

- `Publication` — scientific paper. Properties: `pmid`, `title`, `year`, `citations`.
- `Author` — researcher. Properties: `name`, `h_index`, `expertise`.
- `Institution` — academic or industry organisation. Properties: `name`, `type`, `country`.
- `Journal` — publication venue. Properties: `name`, `impact_factor`.
- `SNP` — clinical variant from ClinVar. Properties: `rsid`, `variant`, `clinical_significance`, `allele_freq`.
- `Keyword` — research theme. Properties: `term`.

## Relationships

**Pipeline:**
```text
(:Company)-[:IN_PIPELINE]->(:Drug)
(:Drug)-[:TARGETS]->(:Protein)
(:Drug)-[:TREATS]->(:Disease)
(:Drug)-[:INVESTIGATED_IN]->(:ClinicalTrial)
(:ClinicalTrial)-[:HAS_PHASE]->(:Phase)
(:ClinicalTrial)-[:FOR_DISEASE]->(:Disease)
```

**Patent:**
```text
(:Patent)-[:HAS_OWNER]->(:Company)
(:Patent)-[:TARGETS]->(:Protein)
(:Patent)-[:TREATS]->(:Disease)
(:Patent)-[:USES_MECHANISM]->(:Mechanism)
(:Patent)-[:HAS_INVENTOR]->(:Inventor)
(:Patent)-[:BELONGS_TO]->(:Family)
(:Patent)-[:CITES]->(:Publication)
```

**Publication:**
```text
(:Publication)-[:HAS_AUTHOR]->(:Author)
(:Author)-[:AFFILIATED_WITH]->(:Institution)
(:Publication)-[:PUBLISHED_IN]->(:Journal)
(:Publication)-[:MENTIONS]->(:Gene)
(:Publication)-[:MENTIONS]->(:Disease)
(:Publication)-[:MENTIONS_VARIANT]->(:SNP)
(:Publication)-[:HAS_KEYWORD]->(:Keyword)
(:Publication)-[:CITES]->(:Publication)
(:Gene)-[:CODES_FOR]->(:Protein)
(:SNP)-[:ASSOCIATED_WITH]->(:Gene)
```

**Cross-domain bridge relationships:**
- `(:Gene)-[:CODES_FOR]->(:Protein)` — connects publication gene mentions to pipeline drug targets and patent targets.
- `(:Patent)-[:CITES]->(:Publication)` — connects patent prior-art citations to the publication layer.
- `(:Drug)-[:TARGETS]->(:Protein)` and `(:Patent)-[:TARGETS]->(:Protein)` share the same `Protein` nodes, enabling unified queries across pipeline and patent intelligence.

## Key identifiers (for constraints)

| Node | Key property |
|---|---|
| Company | name |
| Drug | id |
| ClinicalTrial | nct_id |
| Protein | name |
| Disease | name |
| Phase | name |
| Patent | id |
| Publication | pmid |
| Gene | symbol |
