# Caveats

## Mock Data Disclaimer

All biological data in `demo-seed.cypher` and the 14 CSV files is synthetic. Gene symbols, UniProt accessions, Ensembl IDs, MONDO codes, and UBERON codes are real identifiers drawn from public databases, but the differential expression values (logFC, p-values), protein intensities, interaction scores, and disease associations have been constructed for demo purposes. They are internally consistent — the concordant dysregulation queries will return rows, the pathway enrichment query will return pathways, and the correlation values for COMP009 are plausible — but they do not reflect real experimental findings.

Do not cite the demo data in biological conclusions.

---

## mRNA-Protein Correlation Limitations

Multi-omics studies routinely observe low-to-moderate mRNA-protein correlation (Pearson r ≈ 0.4–0.6 in most tissues). A concordant mRNA-protein change does not mean the gene is causally driving the disease phenotype; it may reflect a shared regulatory program or a downstream inflammatory response. Use mRNA-protein concordance as a filter for prioritization, not as evidence of causality.

The `correlation` property in COMP009 (0.85–0.92 for PIK3CG and CD36) is unusually high for a real dataset — it is set this way in the demo to make query 3 clearly illustrative.

---

## Batch Effects in Multi-Platform Proteomics

The demo includes four proteomics experiments across three instrument platforms (Orbitrap Fusion, Q Exactive HF, timsTOF Pro). Real cross-platform proteomics data requires normalization and batch effect correction before combining logFC values. Common approaches include:
- TMT isobaric labeling (EXP004, EXP005) — already normalized within a multiplexed set
- Label-free quantification (EXP006) — intensity-based, requires separate normalization (quantile, median, or variance stabilizing normalization)
- DIA-PASEF (EXP007) — data-independent acquisition; use library-based or library-free search (Spectronaut, DIA-NN) with separate normalization

The demo does not apply cross-platform normalization. For production use, normalize intensities within each platform before loading, and treat cross-platform comparisons with caution.

---

## Ontology Version Drift

GO, KEGG, Reactome, and MONDO release updates regularly. GO term relationships (the `IS_PART_OF` hierarchy) and pathway gene memberships change between versions. When comparing results across time points or studies, ensure all data is mapped against the same ontology release. Tag your `GO` and `Pathway` nodes with a `version` property during loading to track this.

---

## False Positive Risk in Target Discovery

Queries 9 and 10 (PPI expansion and novel candidates via GO) are hypothesis-generating, not hypothesis-confirming. The longer the traversal path and the lower the STRING score threshold, the higher the false positive rate. Follow up any candidate from these queries with:
- Literature validation (does the candidate have prior evidence in the disease context?)
- Orthogonal data (CRISPR screen, genetic association, or independent proteomics dataset)
- Druggability assessment (is the protein accessible to a small molecule or biologic?)

---

## Single-Condition Demo Bias

The demo focuses on three closely related metabolic diseases in three metabolically active tissues. This reflects the source `multi-omics.adoc` scenario. The graph model supports any combination of diseases, tissues, and omics layers — the model is not metabolic-disease-specific. For other use cases (e.g., oncology, neuroscience), replace the demo data with domain-appropriate disease, tissue, and gene/protein sets while keeping the same graph structure.
