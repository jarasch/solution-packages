# Overview: Multi-Omics Data Integration

## What Is Multi-Omics?

Multi-omics refers to the simultaneous analysis of molecular data from multiple biological layers — most commonly transcriptomics (mRNA expression measured by RNA-seq) and proteomics (protein abundance and modification measured by mass spectrometry). Each layer captures a different aspect of cellular activity: the transcriptome reflects gene regulation and transcriptional programs, while the proteome reflects the functional output, including post-transcriptional and post-translational modifications that mRNA abundance cannot reveal.

The power of multi-omics lies in the combination. A gene that is upregulated at the mRNA level and also produces elevated protein represents a high-confidence dysregulation event. A gene with elevated mRNA but unchanged or reduced protein suggests active post-transcriptional suppression — a distinct biological mechanism that would be invisible in an RNA-seq-only study.

## Why Graphs Beat Relational Systems for Omics Data

Omics analyses produce heterogeneous, highly connected data:
- Genes map to multiple proteins, IDs, diseases, and ontology terms
- Proteins interact with other proteins in networks of variable depth
- Comparisons span multiple experiments, samples, and disease states
- GO terms link to pathways across KEGG, Reactome, and WikiPathways

Relational databases handle each of these connections as a join across separate tables. As the number of layers grows, query complexity explodes. In a property graph, every node and relationship is a first-class citizen. The concordant dysregulation query — find genes upregulated at both mRNA and protein level — is a single Cypher pattern, not a five-table join with multiple CTEs.

## The Demo Scenario

This package models a metabolic disease research program studying three related conditions:
- **Non-alcoholic fatty liver disease (NAFLD)** — chronic liver inflammation driven by lipid accumulation
- **Type 2 Diabetes (T2D)** — insulin resistance and impaired glucose homeostasis
- **Metabolic Syndrome (MetSyn)** — a cluster of cardiovascular risk factors including obesity and insulin resistance

The demo spans three tissues (liver, pancreas, adipose), seven patient and control samples, three RNA-seq experiments on an Illumina NovaSeq platform, and four proteomics experiments using three mass spectrometry platforms: Orbitrap Fusion (TMT-MS), Q Exactive HF (label-free quantification), and timsTOF Pro (DIA-PASEF).

The flagship analysis — **COMP009: Multi-omics NAFLD Integration** — combines RNA-seq (EXP001), TMT-MS proteomics (EXP004), and DIA-PASEF proteomics (EXP007) to identify concordantly dysregulated genes and proteins with high mRNA-protein correlation (0.85–0.92 for PIK3CG and CD36).

## Single-Omics as a Foundation

This package is self-contained: it builds from the single-omics RNA-seq layer upward. The three RNA-seq experiments and their differentially expressed genes are fully modeled before the proteomics layer is added. Users can start with transcriptomics-only queries and progressively expand to multi-omics once the proteomics data is loaded. The `integration-workflow.md` section describes this progressive loading strategy in detail.
