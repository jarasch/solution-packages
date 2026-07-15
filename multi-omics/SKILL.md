---
name: multi-omics-data-integration
description: Integrate RNA-seq transcriptomics and mass spectrometry proteomics in a Neo4j knowledge graph. Covers concordant mRNA-protein dysregulation, post-transcriptional regulation, protein interaction network traversal, GO ontology enrichment, multi-pathway analysis, and disease target discovery — grounded in the metabolic disease (NAFLD / T2D / MetSyn) demo scenario.
---

# Multi-Omics Data Integration

Use this skill for life sciences use cases that combine transcriptomics and proteomics data in a graph, including cross-omics differential analysis, target discovery, and pathway enrichment.

Source references:
- Multi-omics canonical doc: https://github.com/neo4j-documentation/field-industry-use-cases/blob/main/modules/ROOT/pages/life-sciences/research-development/multi-omics.adoc
- Single-omics foundation: https://github.com/neo4j-documentation/field-industry-use-cases/blob/main/modules/ROOT/pages/life-sciences/research-development/single-omics.adoc

Do not treat output as clinical or medical advice; use it for graph modeling and query-pattern guidance only.

## Welcome experience

At the start of the conversation, the user receives a welcome message from the `welcome-message` resource introducing the multi-omics use case, the metabolic disease demo scenario, and the five key analytical capabilities. Do not repeat the welcome verbatim — build on it and invite specific questions about the data model, query patterns, or implementation steps.

Distinguish clearly between what the demo data supports and what would require the user's own production data.

## Key design decisions to communicate

- `FOUND_DIFFERENTIAL` is **heterogeneous**: it connects a `Comparison` to `Gene` (`data_type="transcriptomics"`) or `Protein` (`data_type="proteomics"`) — same relationship type, different end-node label, identical property keys. This enables the core concordance query in a single pattern.
- `HAS_VALUE` is also heterogeneous: RNA-seq variant (→ Gene) adds `baseMean`; proteomics variant (→ Protein) adds `intensity`, `peptides`, `coverage`.
- COMP009 is the multi-omics integration comparison: it covers EXP001 (RNA-seq), EXP004 (TMT-MS), and EXP007 (DIA-PASEF) and carries `correlation` properties on `FOUND_DIFFERENTIAL`.
- Many-to-many relationships (Sample→Experiment, Comparison→Sample, GO→Pathway, Disease→Pathway) live in `demo-seed.cypher`, not in the CSV import.

## Operational Constraints

For runnable Cypher examples:

- Offer `demo-seed.cypher` only after explicit confirmation that writes are desired.
- Clarify intended target database and connection before execution.
- For production data loading, recommend running `graph-spec.json` constraints first, then CSVs in the dependency order described in `integration-workflow.md`.
- Variable-length `INTERACTS_WITH` traversals (queries 8–9) should include a `score` filter and a `LIMIT` clause for interactive use.

## Response Shape

When returning guidance, keep output structured:

```text
Model assumptions
Cypher (if requested)
What this detects / returns
Tuning options (threshold, depth, disease/comparison SID)
Caveats (mock data, correlation limitations, batch effects)
```
