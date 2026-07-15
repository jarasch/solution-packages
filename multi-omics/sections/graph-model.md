# Graph Model

## Node Types (12)

### Experimental Layer

| Label | Key Property | Source Ontology | Description |
|-------|-------------|-----------------|-------------|
| `Project` | `sid` | Internal | Study or research program grouping samples |
| `Tissue` | `sid` | UBERON | Anatomical tissue of sample origin (e.g., `UBERON:0002107` = Liver) |
| `Disease` | `sid` | MONDO | Disease or condition under study (e.g., `MONDO:0005359` = NAFLD) |
| `EFO` | `sid` | EFO | Phenotype or trait annotation (e.g., `EFO:0004465` = Hepatic steatosis) |
| `Sample` | `sid` | Internal | Individual patient or control sample with disease condition |
| `Experiment` | `sid` | Internal | A single omics measurement run (RNA-seq or proteomics) |
| `Comparison` | `sid` | Internal | A statistical differential analysis across two or more sample groups |

### Molecular Layer

| Label | Key Property | Source Ontology | Description |
|-------|-------------|-----------------|-------------|
| `Gene` | `sid` | Ensembl | Gene with Ensembl ID (e.g., `ENSG00000105851` = PIK3CG) |
| `ID` | `sid` | NCBI / HGNC | Cross-reference identifier for a gene |
| `Protein` | `sid` | UniProt | Protein with UniProt accession (e.g., `P48736` = PIK3CG) |

### Knowledge / Ontology Layer

| Label | Key Property | Source Ontology | Description |
|-------|-------------|-----------------|-------------|
| `GO` | `sid` | Gene Ontology | Biological process, molecular function, or cellular component term |
| `Pathway` | `sid` | KEGG / Reactome / WikiPathways | Curated biological pathway |

---

## Relationship Types

### Experimental Relationships

| Relationship | From | To | Key Properties |
|-------------|------|-----|----------------|
| `HAS_SAMPLE` | `Project` | `Sample` | — |
| `TAKEN_FROM` | `Sample` | `Tissue` | — |
| `HAS_PHENOTYPE` | `Sample` | `EFO` | — |
| `HAS_EXPERIMENT` | `Sample` | `Experiment` | — |
| `COMPARES` | `Comparison` | `Experiment` | — |
| `INCLUDES_CASE` | `Comparison` | `Sample` | — |
| `INCLUDES_CONTROL` | `Comparison` | `Sample` | — |
| `STUDIES_DISEASE` | `Comparison` | `Disease` | — |

### Molecular Relationships

| Relationship | From | To | Key Properties |
|-------------|------|-----|----------------|
| `HAS_VALUE` | `Experiment` | `Gene` | `logFC`, `pValue`, `regulated`, `baseMean` (RNA-seq) |
| `HAS_VALUE` | `Experiment` | `Protein` | `logFC`, `pValue`, `regulated`, `intensity`, `peptides`, `coverage` (proteomics) |
| `FOUND_DIFFERENTIAL` | `Comparison` | `Gene` | `logFC`, `pValue`, `adjPValue`, `regulated`, `significance`, `data_type="transcriptomics"` |
| `FOUND_DIFFERENTIAL` | `Comparison` | `Protein` | `logFC`, `pValue`, `adjPValue`, `regulated`, `significance`, `data_type="proteomics"` |
| `CODES` | `Gene` | `Protein` | — |
| `MAPPED` | `Gene` | `ID` | — |
| `RELATED_TO` | `Gene` | `Disease` | `source`, `score` |

### Ontology / Knowledge Relationships

| Relationship | From | To | Key Properties |
|-------------|------|-----|----------------|
| `ASSOCIATED_WITH` | `Protein` | `GO` | `source` |
| `INTERACTS_WITH` | `Protein` | `Protein` | `source`, `score`, `evidence` |
| `IS_PART_OF` | `GO` | `Pathway` | — |
| `INVOLVES_PATHWAY` | `Disease` | `Pathway` | `evidence` |

---

## Critical Design Notes

### Heterogeneous `FOUND_DIFFERENTIAL`

`FOUND_DIFFERENTIAL` connects a `Comparison` to either a `Gene` (when `data_type="transcriptomics"`) or a `Protein` (when `data_type="proteomics"`). Both variants carry identical property keys. This deliberate design enables the headline concordant dysregulation query with a single Cypher pattern:

```cypher
MATCH (comp)-[rna:FOUND_DIFFERENTIAL]->(gene:Gene)-[:CODES]->(protein:Protein)<-[prot:FOUND_DIFFERENTIAL]-(comp)
WHERE rna.regulated = prot.regulated
```

### Heterogeneous `HAS_VALUE`

`HAS_VALUE` connects an `Experiment` to either a `Gene` (RNA-seq) or a `Protein` (proteomics). The RNA-seq variant includes `baseMean`; the proteomics variant adds `intensity`, `peptides`, and `coverage`. These measurement-level properties support per-experiment raw value lookups, whereas `FOUND_DIFFERENTIAL` carries the statistically tested comparison results.

### Multi-Omics Comparison (COMP009)

COMP009 is the integration point. It connects to three experiments — EXP001 (RNA-seq, Illumina NovaSeq), EXP004 (TMT-MS, Orbitrap Fusion), and EXP007 (DIA-PASEF, timsTOF Pro) — and carries `FOUND_DIFFERENTIAL` relationships to both genes and proteins with an additional `correlation` property (0.85–0.92) encoding the mRNA-protein concordance score.

### Many-to-Many Relationships

Several relationships are many-to-many and cannot be expressed as CSV foreign-key columns:
- `Sample → Experiment` (HAS_EXPERIMENT)
- `Comparison → Experiment` (COMPARES)
- `Comparison → Sample` (INCLUDES_CASE / INCLUDES_CONTROL)
- `GO → Pathway` (IS_PART_OF)
- `Disease → Pathway` (INVOLVES_PATHWAY)

These are loaded via `demo-seed.cypher` only. The `graph-spec.json` covers the relationships that can be represented via single-column foreign keys (HAS_SAMPLE, TAKEN_FROM, CODES, MAPPED, FOUND_DIFFERENTIAL).
