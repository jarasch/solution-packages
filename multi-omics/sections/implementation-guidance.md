# Implementation Guidance

## Data Sources

### Transcriptomics

| Data Type | Source | Notes |
|-----------|--------|-------|
| Gene identifiers | [Ensembl BioMart](https://www.ensembl.org/biomart) | Ensembl IDs, gene symbols, HGNC cross-references |
| NCBI cross-references | [NCBI Gene](https://www.ncbi.nlm.nih.gov/gene) | Map Ensembl IDs to NCBI Gene IDs |
| Raw RNA-seq counts | Internal pipeline (STAR, HISAT2, salmon) | FASTQ → BAM → count matrix |
| Differential expression results | DESeq2, edgeR, limma-voom | CSV output with `logFC`, `pValue`, `adjPValue` |
| Disease-gene associations | [DisGeNET](https://www.disgenet.org) | `score` ≥ 0.3 recommended |
| Disease-gene associations | [OpenTargets](https://platform.opentargets.org) | Evidence API or data download |

### Proteomics

| Data Type | Source | Notes |
|-----------|--------|-------|
| Protein identifiers | [UniProt](https://www.uniprot.org) | SwissProt entries recommended for reviewed annotations |
| Raw proteomics data | MaxQuant, Proteome Discoverer, DIA-NN | TMT, label-free, or DIA workflows |
| Differential abundance | limma (R), MSstats | CSV output with `logFC`, `pValue`, `intensity`, `peptides`, `coverage` |
| Gene-protein mapping | UniProt FASTA headers | Use the `gene_name` field for CODES relationship derivation |

### Ontologies and Knowledge Graphs

| Data Type | Source | Notes |
|-----------|--------|-------|
| GO terms (Biological Process) | [Gene Ontology Consortium](https://geneontology.org) | Download `go-basic.obo` for the slim hierarchy |
| Protein-GO associations | [UniProt-GOA](https://www.ebi.ac.uk/GOA) | Filter to `Biological Process` aspect |
| KEGG pathways | [KEGG PATHWAY](https://www.genome.jp/kegg/pathway.html) | Download via KEGG REST API |
| Reactome pathways | [Reactome](https://reactome.org) | Protein2Reactome.txt maps UniProt to Pathway |
| WikiPathways | [WikiPathways](https://www.wikipathways.org) | GMT or GPML format |
| Protein interactions | [STRING](https://string-db.org) | Use `protein.links.v12.txt`; filter `combined_score` ≥ 700 |
| Disease-pathway associations | [KEGG DISEASE](https://www.genome.jp/kegg/disease.html), Reactome Disease module | Manual curation recommended for high-confidence use |

---

## CSV Mapping Steps

### 1. Preparing `genes.csv` and `gene_ids.csv`

Export a gene list from DESeq2 (or your analysis pipeline) and map Ensembl IDs to NCBI cross-references using BioMart:

```r
library(biomaRt)
mart <- useMart("ensembl", dataset = "hsapiens_gene_ensembl")
ids <- getBM(attributes = c("ensembl_gene_id", "hgnc_symbol", "description", "entrezgene_id"),
             filters = "ensembl_gene_id",
             values = your_gene_list,
             mart = mart)
```

Write to `genes.csv` (Ensembl ID as `sid`) and `gene_ids.csv` (NCBI entrezgene as `sid`, with `geneSid` pointing back to the Ensembl ID).

### 2. Preparing `proteins.csv`

Export the protein list from UniProt for your organism. The `geneSid` column must contain the corresponding Ensembl gene ID. Proteins without a direct gene mapping (e.g., context proteins like APP or INS when not in the gene list) should have an empty `geneSid` — the import tool will skip the `CODES` relationship for those rows.

### 3. Preparing `differential_genes.csv` and `differential_proteins.csv`

Output from DESeq2 / limma should be post-processed to add `comparisonSid`, `data_type`, and `significance` columns:

```r
deseq_results <- as.data.frame(results(dds, contrast = c("condition", "NAFLD", "Healthy")))
deseq_results$comparisonSid <- "COMP001"
deseq_results$data_type <- "transcriptomics"
deseq_results$significance <- ifelse(deseq_results$padj < 0.05, "significant", "not_significant")
deseq_results$geneSid <- rownames(deseq_results)
write.csv(deseq_results[, c("comparisonSid", "geneSid", "log2FoldChange",
                              "pvalue", "padj", "significance", "data_type")],
          "differential_genes.csv", row.names = FALSE)
```

---

## Recommended Constraints and Indexes

Run these before loading data to enforce data integrity and accelerate imports:

```cypher
CREATE CONSTRAINT sid_Project_key IF NOT EXISTS FOR (n:Project) REQUIRE n.sid IS NODE KEY;
CREATE CONSTRAINT sid_Tissue_key IF NOT EXISTS FOR (n:Tissue) REQUIRE n.sid IS NODE KEY;
CREATE CONSTRAINT sid_Disease_key IF NOT EXISTS FOR (n:Disease) REQUIRE n.sid IS NODE KEY;
CREATE CONSTRAINT sid_EFO_key IF NOT EXISTS FOR (n:EFO) REQUIRE n.sid IS NODE KEY;
CREATE CONSTRAINT sid_Sample_key IF NOT EXISTS FOR (n:Sample) REQUIRE n.sid IS NODE KEY;
CREATE CONSTRAINT sid_Experiment_key IF NOT EXISTS FOR (n:Experiment) REQUIRE n.sid IS NODE KEY;
CREATE CONSTRAINT sid_Comparison_key IF NOT EXISTS FOR (n:Comparison) REQUIRE n.sid IS NODE KEY;
CREATE CONSTRAINT sid_Gene_key IF NOT EXISTS FOR (n:Gene) REQUIRE n.sid IS NODE KEY;
CREATE CONSTRAINT sid_ID_key IF NOT EXISTS FOR (n:ID) REQUIRE n.sid IS NODE KEY;
CREATE CONSTRAINT sid_Protein_key IF NOT EXISTS FOR (n:Protein) REQUIRE n.sid IS NODE KEY;
CREATE CONSTRAINT sid_GO_key IF NOT EXISTS FOR (n:GO) REQUIRE n.sid IS NODE KEY;
CREATE CONSTRAINT sid_Pathway_key IF NOT EXISTS FOR (n:Pathway) REQUIRE n.sid IS NODE KEY;

CREATE INDEX gene_symbol IF NOT EXISTS FOR (g:Gene) ON (g.symbol);
CREATE INDEX disease_name IF NOT EXISTS FOR (d:Disease) ON (d.name);
CREATE INDEX efo_name IF NOT EXISTS FOR (ph:EFO) ON (ph.name);
CREATE INDEX protein_gene_name IF NOT EXISTS FOR (p:Protein) ON (p.gene_name);
```

---

## Production Scale Considerations

- For genome-wide studies (20,000+ genes, 10,000+ proteins), use `CALL apoc.periodic.iterate` to batch `FOUND_DIFFERENTIAL` relationship creation in chunks of 10,000
- Pre-aggregate `STRING` interactions to reduce edge count: keep only `combined_score ≥ 700` and remove duplicate undirected pairs before loading
- Consider loading GO terms from the slim set (`go-basic.obo`) rather than the full ontology to limit GO hierarchy depth; full GO has ~45,000 terms
- The `INTERACTS_WITH` network can be sparse or dense depending on the species and confidence cutoff; benchmark query 9 against your dataset before exposing to users
