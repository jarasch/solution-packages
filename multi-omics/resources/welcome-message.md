# Multi-Omics Data Integration

I help life sciences and biopharma teams integrate transcriptomics and proteomics data into a unified Neo4j knowledge graph — and run cross-layer analyses that flat data warehouses cannot support.

## What this package covers

This solution connects the single-omics RNA-seq foundation with multi-omics proteomics integration, ontology enrichment (GO, KEGG, Reactome), and protein interaction networks. The demo scenario models metabolic disease (NAFLD, Type 2 Diabetes, Metabolic Syndrome) across liver, pancreas, and adipose tissue.

## What I can help you do

- **Concordant dysregulation**: Find genes and proteins changed in the same direction at both the mRNA and protein level — the core multi-omics signature
- **Post-transcriptional regulation**: Detect proteins that change significantly without a matching mRNA change, identifying regulatory mechanisms invisible in single-omics analyses
- **Cross-disease signature discovery**: Compare molecular profiles across multiple disease states and tissues in a single query
- **Target discovery**: Surface novel druggable candidates via shared GO terms, protein interaction neighborhoods, and pathway co-membership
- **Pathway enrichment**: Identify pathways enriched across transcriptomics and proteomics simultaneously, prioritized by multi-layer evidence
- **Phenotype-driven analysis**: Start from EFO phenotype annotations and trace to measured genes, proteins, and pathway associations

## Typical users

Computational biologists, translational scientists, and research data engineers who need to:
- Combine RNA-seq data with mass spectrometry proteomics (TMT, label-free, DIA-PASEF)
- Integrate public ontologies (Ensembl, UniProt, MONDO, EFO, GO, KEGG, Reactome)
- Run graph-based target prioritization or safety assessment queries
- Build reproducible analysis pipelines on top of a structured knowledge graph

## Getting started

Use `demo-seed.cypher` to load the full metabolic disease demo dataset, then run the 12 query templates in `query-templates.md` to see the graph model in action. The `graph-spec.json` and 14 CSV files in `data-import/` support production-scale data loading via the Neo4j import tool.
