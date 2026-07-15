# Integration Workflow

The multi-omics graph is built in four progressive stages. Each stage adds biological context and enables progressively more powerful queries. The stages can be loaded independently — teams without proteomics data can still run all transcriptomics-layer queries.

---

## Stage 1: Load Single-Omics Transcriptomics Foundation

Load the core entities and RNA-seq experimental layer. This stage alone supports differential expression queries, phenotype-driven gene searches, disease associations, and co-expression analysis.

**Data loaded:**
- Projects, Tissues, Diseases, EFO Phenotypes
- Samples with `HAS_SAMPLE` → Project and `TAKEN_FROM` → Tissue
- RNA-seq Experiments (EXP001–003, Illumina NovaSeq)
- Comparisons (COMP001–003, COMP006)
- Genes with Ensembl IDs and NCBI cross-references
- `HAS_VALUE` (Experiment → Gene) with `logFC`, `pValue`, `baseMean`, `regulated`
- `FOUND_DIFFERENTIAL` (Comparison → Gene, `data_type="transcriptomics"`)
- `GENE → DISEASE` (RELATED_TO from DisGeNET / OpenTargets)

**Enabled queries (from `query-templates.md`):**
- Query 1 (transcriptomics-only version)
- Query 6 (phenotype-linked genes)
- Query 7 (diseases linked to a gene)
- Query 11 (co-expressed genes)

---

## Stage 2: Add Proteomics Experiments

Add the four proteomics experiments and their protein measurements. This unlocks protein-level differential expression queries and post-transcriptional regulation detection.

**Data loaded:**
- Proteins (UniProt accessions, gene_name)
- Proteomics Experiments (EXP004–007: TMT-MS, Label-free, DIA-PASEF)
- `HAS_VALUE` (Experiment → Protein) with `logFC`, `pValue`, `intensity`, `peptides`, `coverage`
- `FOUND_DIFFERENTIAL` (Comparison → Protein, `data_type="proteomics"`)
- `CODES` (Gene → Protein, derived from `proteins.csv` geneSid column)

**Enabled queries:**
- Query 2 (T2D concordant overexpression)
- Query 4 (post-transcriptional regulation)
- Query 5 (proteins/genes associated with a disease)

---

## Stage 3: Create the Multi-Omics Integration Comparison

Create COMP009 — the flagship multi-omics comparison. This comparison explicitly links the RNA-seq and proteomics experiments for the same biological condition (NAFLD liver), adds `correlation` properties to `FOUND_DIFFERENTIAL` relationships, and provides the anchor for all cross-layer queries.

**Data loaded:**
- COMP009 node with `type="multi_omics_integration"`
- COMP009 → EXP001, EXP004, EXP007 (`COMPARES`)
- COMP009 `FOUND_DIFFERENTIAL` → Gene (`data_type="transcriptomics"`, with `correlation`)
- COMP009 `FOUND_DIFFERENTIAL` → Protein (`data_type="proteomics"`, with `correlation`)

**The headline query this enables:**

```cypher
MATCH (c:Comparison {sid: "COMP001"})-[rna:FOUND_DIFFERENTIAL]->(g:Gene)-[:CODES]->(p:Protein)<-[prot:FOUND_DIFFERENTIAL]-(c)
WHERE rna.regulated = prot.regulated
RETURN g.symbol, rna.logFC AS mRNA_FC, prot.logFC AS Protein_FC
```

**Concordantly dysregulated genes/proteins in COMP001 (NAFLD):**

| Gene | mRNA logFC | Protein logFC | Direction |
|------|-----------|---------------|-----------|
| PIK3CG | 2.5 | 2.3 | Concordant (up) |
| CD36 | 2.8 | 3.1 | Concordant (up) |
| CXCL10 | 3.2 | 2.8 | Concordant (up) |

---

## Stage 4: Enrich with Ontologies and Interaction Networks

Add the GO term hierarchy, pathway mappings, protein-protein interaction (STRING) network, and disease-pathway associations. This enables the target discovery, pathway enrichment, and novel candidate queries.

**Data loaded:**
- GO terms (11 terms covering insulin signaling, inflammation, lipid metabolism)
- Pathways (9 pathways: KEGG, Reactome, WikiPathways)
- `ASSOCIATED_WITH` (Protein → GO)
- `IS_PART_OF` (GO → Pathway)
- `INVOLVES_PATHWAY` (Disease → Pathway)
- `INTERACTS_WITH` (Protein → Protein, STRING network)

**Enabled queries:**
- Query 8 (PPI neighborhood)
- Query 9 (PPI expansion 1–2 hops)
- Query 10 (novel candidates via shared GO)
- Query 12 (multi-omics pathway enrichment)

---

## Loading Order for Production

When loading production data via `graph-spec.json` + CSV files, use this order to respect foreign key dependencies:

1. `projects.csv` → `tissues.csv` → `diseases.csv` → `phenotypes.csv`
2. `genes.csv` → `gene_ids.csv` → `proteins.csv`
3. `experiments.csv` → `comparisons.csv`
4. `samples.csv` (creates Sample nodes + HAS_SAMPLE + TAKEN_FROM)
5. `differential_genes.csv` (creates FOUND_DIFFERENTIAL → Gene)
6. `differential_proteins.csv` (creates FOUND_DIFFERENTIAL → Protein)
7. `go_terms.csv` → `pathways.csv`
8. Run `demo-seed.cypher` for many-to-many relationships not expressible in CSV

Use Neo4j's `CALL apoc.periodic.iterate` or the import tool's batch processing for large datasets (>1M rows per CSV).
