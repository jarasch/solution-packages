# Query Patterns

This section explains when to use each of the 12 query templates in `resources/query-templates.md`, including performance guidance and important caveats about the data model.

---

## Query Selection Guide

| Query | Best used when | Required data | Typical result size |
|-------|---------------|---------------|-------------------|
| 1. Concordant mRNA + protein | You have COMP001 loaded, want the top multi-omics signature | Stage 2+ | ~3–10 genes |
| 2. T2D concordant overexpression | Disease-specific cross-omics signature | Stage 2+ | ~3–8 genes |
| 3. Multi-omics correlation (COMP009) | High-confidence mRNA-protein concordance with correlation score | Stage 3 | ~2–5 genes |
| 4. Post-transcriptional regulation | Investigating regulatory mechanisms beyond transcription | Stage 2+ | Varies |
| 5. Proteins/genes by disease | Broad disease-to-target traversal | Stage 4 | ~5–20 proteins |
| 6. Genes/proteins by phenotype | EFO phenotype-driven exploration | Stage 1+ | ~3–15 genes |
| 7. Diseases linked to a gene | Safety / off-target assessment of a specific gene | Stage 1+ | ~1–10 diseases |
| 8. PPI neighborhood (1 hop) | Identifying co-targets of a known hit | Stage 4 | ~5–15 proteins |
| 9. PPI expansion (1–2 hops) | Broader co-expression + interaction network | Stage 4 | ~10–50 nodes |
| 10. Novel candidates via GO | Target discovery — finding unexplored biology | Stage 4 | ~5–20 candidates |
| 11. Co-expressed genes | Hypothesis-free discovery of co-regulated genes | Stage 1+ | ~5–20 genes |
| 12. Multi-omics pathway enrichment | Final pathway-level prioritization across both layers | Stage 4 | ~3–9 pathways |

---

## `data_type` Filter Is Mandatory for Concordance Queries

Queries 1–3 depend on traversing `FOUND_DIFFERENTIAL` relationships in both directions from a `Comparison` — once to a `Gene` node and once to a `Protein` node. This works because `FOUND_DIFFERENTIAL` is heterogeneous: it points to `Gene` when `data_type="transcriptomics"` and to `Protein` when `data_type="proteomics"`.

If you add a WHERE clause filtering by `data_type`, specify it per-relationship binding, not on the common pattern anchor:

```cypher
// Correct: filter each binding independently
MATCH (c)-[r1:FOUND_DIFFERENTIAL]->(g:Gene)
WHERE r1.data_type = "transcriptomics"
MATCH (c)-[r2:FOUND_DIFFERENTIAL]->(p:Protein)
WHERE r2.data_type = "proteomics"

// Incorrect: a single WHERE on the heterogeneous pattern will return nothing
MATCH (c)-[r:FOUND_DIFFERENTIAL]->(g:Gene)-[:CODES]->(p:Protein)<-[r2:FOUND_DIFFERENTIAL]-(c)
WHERE r.data_type = "transcriptomics" AND r2.data_type = "proteomics"
```

The second form (implicit from the node label anchors in the MATCH pattern) is what the query templates use and is correct.

---

## Variable-Length `INTERACTS_WITH` Paths (Queries 8–9)

The STRING protein-protein interaction network can be large. Variable-length pattern matching (`[:INTERACTS_WITH*1..2]`) can be expensive on dense graphs. Apply these safeguards:

- Always start from a known gene or protein (use a `Gene.symbol` or `Protein.sid` anchor)
- Apply a minimum `score` filter on `INTERACTS_WITH` before expanding (e.g., `score >= 0.7`)
- Keep depth at 1–2 hops for interactive queries; use `apoc.path.subgraphNodes` for larger traversals
- Add `LIMIT` to avoid unbounded result sets in exploratory queries

---

## Aggregation Queries (10–12)

Queries 10–12 aggregate across many nodes and should be run with `LIMIT` in exploratory contexts. In production, these are best run as scheduled procedures or persisted as derived graph structures (e.g., `MERGED_TARGET` nodes) rather than executed interactively.

Query 12 (pathway enrichment) traverses four relationship types — `FOUND_DIFFERENTIAL`, `CODES`, `ASSOCIATED_WITH`, `IS_PART_OF` — and groups by pathway. Create indexes on `Gene.symbol`, `Protein.sid`, `GO.sid`, and `Pathway.sid` before running this query at scale.

---

## Recommended Indexes

```cypher
CREATE INDEX gene_symbol IF NOT EXISTS FOR (g:Gene) ON (g.symbol);
CREATE INDEX protein_sid IF NOT EXISTS FOR (p:Protein) ON (p.sid);
CREATE INDEX comparison_sid IF NOT EXISTS FOR (c:Comparison) ON (c.sid);
CREATE INDEX disease_name IF NOT EXISTS FOR (d:Disease) ON (d.name);
CREATE INDEX efo_name IF NOT EXISTS FOR (ph:EFO) ON (ph.name);
CREATE INDEX pathway_source IF NOT EXISTS FOR (pw:Pathway) ON (pw.source);
```

The `KEY` constraints defined in `graph-spec.json` create unique indexes on all `sid` properties automatically.
