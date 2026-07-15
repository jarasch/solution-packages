// ==========================================================================
// MULTI-OMICS DEMO SEED
// Metabolic disease scenario: NAFLD / T2D / Metabolic Syndrome
// Covers: transcriptomics (RNA-seq) + proteomics (TMT-MS, Label-free, DIA-PASEF)
// + GO ontology + Pathway hierarchy + protein-protein interactions
//
// Source: https://github.com/neo4j-documentation/field-industry-use-cases/
//         blob/main/modules/ROOT/pages/life-sciences/research-development/multi-omics.adoc
// ==========================================================================

// ============================================
// SECTION 1: CORE ENTITIES
// ============================================

// Projects
MERGE (p1:Project {sid: "PROJ001", name: "Liver Disease Study"})
MERGE (p2:Project {sid: "PROJ002", name: "Diabetes Research"})
MERGE (p3:Project {sid: "PROJ003", name: "Cross-Disease Metabolic Study"})

// Tissues (UBERON ontology)
MERGE (t1:Tissue {sid: "UBERON:0002107", name: "Liver"})
MERGE (t2:Tissue {sid: "UBERON:0001264", name: "Pancreas"})
MERGE (t3:Tissue {sid: "UBERON:0000945", name: "Adipose tissue"})

// Diseases (MONDO ontology)
MERGE (d1:Disease {sid: "MONDO:0005359", name: "Non-alcoholic fatty liver disease"})
MERGE (d2:Disease {sid: "MONDO:0005015", name: "Type 2 Diabetes"})
MERGE (d3:Disease {sid: "MONDO:0011382", name: "Metabolic Syndrome"})

// Phenotypes (EFO ontology)
MERGE (ph1:EFO {sid: "EFO:0004220", name: "Insulin resistance"})
MERGE (ph2:EFO {sid: "EFO:0001421", name: "Elevated triglycerides"})
MERGE (ph3:EFO {sid: "EFO:0004465", name: "Hepatic steatosis"})
MERGE (ph4:EFO {sid: "EFO:0000685", name: "Obesity"})

// ============================================
// SECTION 2: SAMPLES
// ============================================

MERGE (s1:Sample {sid: "SAMPLE001", name: "Patient_001_Liver", condition: "NAFLD"})
MERGE (s2:Sample {sid: "SAMPLE002", name: "Control_001_Liver", condition: "Healthy"})
MERGE (s3:Sample {sid: "SAMPLE003", name: "Patient_002_Pancreas", condition: "T2D"})
MERGE (s4:Sample {sid: "SAMPLE004", name: "Control_002_Pancreas", condition: "Healthy"})
MERGE (s5:Sample {sid: "SAMPLE005", name: "Patient_003_Liver", condition: "NAFLD"})
MERGE (s6:Sample {sid: "SAMPLE006", name: "Patient_004_Adipose", condition: "MetSyn"})
MERGE (s7:Sample {sid: "SAMPLE007", name: "Control_003_Adipose", condition: "Healthy"})

// ============================================
// SECTION 3: EXPERIMENTS
// RNA-seq (transcriptomics) + Proteomics (4 platforms)
// ============================================

MERGE (e1:Experiment {sid: "EXP001", type: "RNA-seq", platform: "Illumina NovaSeq"})
MERGE (e2:Experiment {sid: "EXP002", type: "RNA-seq", platform: "Illumina NovaSeq"})
MERGE (e3:Experiment {sid: "EXP003", type: "RNA-seq", platform: "Illumina NovaSeq"})
MERGE (e4:Experiment {sid: "EXP004", type: "Proteomics", platform: "Orbitrap Fusion", method: "TMT-MS"})
MERGE (e5:Experiment {sid: "EXP005", type: "Proteomics", platform: "Orbitrap Fusion", method: "TMT-MS"})
MERGE (e6:Experiment {sid: "EXP006", type: "Proteomics", platform: "Q Exactive HF", method: "Label-free quantification"})
MERGE (e7:Experiment {sid: "EXP007", type: "Proteomics", platform: "timsTOF Pro", method: "DIA-PASEF"})

// ============================================
// SECTION 4: COMPARISONS
// ============================================

MERGE (comp1:Comparison {
  sid: "COMP001",
  name: "NAFLD vs Control (Liver)",
  type: "disease_vs_control",
  tissue: "Liver",
  n_case: 2,
  n_control: 1,
  analysis_date: "2024-01-15"
})

MERGE (comp2:Comparison {
  sid: "COMP002",
  name: "T2D vs Control (Pancreas)",
  type: "disease_vs_control",
  tissue: "Pancreas",
  n_case: 1,
  n_control: 1,
  analysis_date: "2024-01-20"
})

MERGE (comp3:Comparison {
  sid: "COMP003",
  name: "Metabolic Syndrome vs Control (Adipose)",
  type: "disease_vs_control",
  tissue: "Adipose",
  n_case: 1,
  n_control: 1,
  analysis_date: "2024-02-01"
})

MERGE (comp4:Comparison {
  sid: "COMP004",
  name: "NAFLD Liver vs T2D Pancreas",
  type: "cross_tissue_disease",
  tissue: "Liver vs Pancreas",
  description: "Compare molecular signatures between NAFLD and T2D",
  analysis_date: "2024-02-10"
})

MERGE (comp6:Comparison {
  sid: "COMP006",
  name: "Insulin Resistant vs Non-Resistant",
  type: "phenotype_stratified",
  stratification: "Insulin resistance status",
  description: "Compare samples with vs without insulin resistance",
  analysis_date: "2024-02-20"
})

MERGE (comp8:Comparison {
  sid: "COMP008",
  name: "Pan-Metabolic Disease Signature",
  type: "meta_analysis",
  diseases: "NAFLD, T2D, MetSyn",
  description: "Common molecular signatures across metabolic diseases",
  analysis_date: "2024-03-05"
})

// COMP009: the flagship multi-omics integration comparison
// Combines EXP001 (RNA-seq) + EXP004 (TMT-MS) + EXP007 (DIA-PASEF)
MERGE (comp9:Comparison {
  sid: "COMP009",
  name: "Multi-omics NAFLD Integration",
  type: "multi_omics_integration",
  tissue: "Liver",
  description: "Integrated transcriptomics and proteomics analysis of NAFLD",
  analysis_date: "2024-03-10"
})

// ============================================
// SECTION 5: GENES AND CROSS-REFERENCE IDs
// ============================================

MERGE (g1:Gene {sid: "ENSG00000105851", symbol: "PIK3CG", name: "Phosphatidylinositol-3-kinase catalytic gamma", source: "Ensembl"})
MERGE (g2:Gene {sid: "ENSG00000169245", symbol: "CXCL10", name: "C-X-C motif chemokine ligand 10", source: "Ensembl"})
MERGE (g3:Gene {sid: "ENSG00000198793", symbol: "MTOR", name: "Mechanistic target of rapamycin kinase", source: "Ensembl"})
MERGE (g4:Gene {sid: "ENSG00000134108", symbol: "AKT1", name: "AKT serine/threonine kinase 1", source: "Ensembl"})
MERGE (g5:Gene {sid: "ENSG00000171408", symbol: "PPARG", name: "Peroxisome proliferator activated receptor gamma", source: "Ensembl"})
MERGE (g6:Gene {sid: "ENSG00000108932", symbol: "CD36", name: "CD36 molecule", source: "Ensembl"})
MERGE (g7:Gene {sid: "ENSG00000163631", symbol: "ALB", name: "Albumin", source: "Ensembl"})
MERGE (g8:Gene {sid: "ENSG00000169429", symbol: "CXCL8", name: "C-X-C motif chemokine ligand 8", source: "Ensembl"})

// NCBI cross-reference IDs
MERGE (id1:ID {sid: "5294", source: "NCBI"})
MERGE (id2:ID {sid: "3627", source: "NCBI"})
MERGE (id3:ID {sid: "2475", source: "NCBI"})
MERGE (id4:ID {sid: "207", source: "NCBI"})
MERGE (id5:ID {sid: "5468", source: "NCBI"})

// ============================================
// SECTION 6: PROTEINS
// 7 gene-coded + 5 additional context proteins
// ============================================

MERGE (pr1:Protein {sid: "P48736", source: "UniProt", name: "PIK3CG", gene_name: "PIK3CG"})
MERGE (pr2:Protein {sid: "P02778", source: "UniProt", name: "CXCL10", gene_name: "CXCL10"})
MERGE (pr3:Protein {sid: "P42345", source: "UniProt", name: "MTOR", gene_name: "MTOR"})
MERGE (pr4:Protein {sid: "P31749", source: "UniProt", name: "AKT1", gene_name: "AKT1"})
MERGE (pr5:Protein {sid: "P37231", source: "UniProt", name: "PPARG", gene_name: "PPARG"})
MERGE (pr6:Protein {sid: "P16671", source: "UniProt", name: "CD36", gene_name: "CD36"})
MERGE (pr7:Protein {sid: "P02768", source: "UniProt", name: "ALB", gene_name: "ALB"})
MERGE (pr8:Protein {sid: "P05067", source: "UniProt", name: "APP", gene_name: "APP"})
MERGE (pr9:Protein {sid: "P01308", source: "UniProt", name: "INS", gene_name: "INS"})
MERGE (pr10:Protein {sid: "P10636", source: "UniProt", name: "MAPT", gene_name: "MAPT"})
MERGE (pr11:Protein {sid: "P35354", source: "UniProt", name: "PTGS2", gene_name: "PTGS2"})
MERGE (pr12:Protein {sid: "P01375", source: "UniProt", name: "TNF", gene_name: "TNF"})

// ============================================
// SECTION 7: GO TERMS (Gene Ontology)
// ============================================

MERGE (go1:GO {sid: "GO:0005158", name: "insulin receptor binding"})
MERGE (go2:GO {sid: "GO:0006954", name: "inflammatory response"})
MERGE (go3:GO {sid: "GO:0043066", name: "negative regulation of apoptosis"})
MERGE (go4:GO {sid: "GO:0008286", name: "insulin receptor signaling pathway"})
MERGE (go5:GO {sid: "GO:0006629", name: "lipid metabolic process"})
MERGE (go6:GO {sid: "GO:0006955", name: "immune response"})
MERGE (go7:GO {sid: "GO:0071356", name: "cellular response to tumor necrosis factor"})
MERGE (go8:GO {sid: "GO:0042593", name: "glucose homeostasis"})
MERGE (go9:GO {sid: "GO:0006006", name: "glucose metabolic process"})
MERGE (go10:GO {sid: "GO:0030154", name: "cell differentiation"})
MERGE (go11:GO {sid: "GO:0051091", name: "positive regulation of transcription factor activity"})

// ============================================
// SECTION 8: PATHWAYS
// KEGG + Reactome + WikiPathways
// ============================================

MERGE (pw1:Pathway {sid: "KEGG:04910", name: "Insulin signaling pathway", source: "KEGG"})
MERGE (pw2:Pathway {sid: "KEGG:04064", name: "NF-kappa B signaling pathway", source: "KEGG"})
MERGE (pw3:Pathway {sid: "KEGG:04151", name: "PI3K-Akt signaling pathway", source: "KEGG"})
MERGE (pw4:Pathway {sid: "KEGG:04150", name: "mTOR signaling pathway", source: "KEGG"})
MERGE (pw5:Pathway {sid: "KEGG:04920", name: "Adipocytokine signaling pathway", source: "KEGG"})
MERGE (pw6:Pathway {sid: "KEGG:03320", name: "PPAR signaling pathway", source: "KEGG"})
MERGE (pw7:Pathway {sid: "REACTOME:R-HSA-74751", name: "Insulin receptor signaling cascade", source: "Reactome"})
MERGE (pw8:Pathway {sid: "REACTOME:R-HSA-449147", name: "Signaling by Interleukins", source: "Reactome"})
MERGE (pw9:Pathway {sid: "WIKIPATHWAYS:WP1471", name: "Inflammatory Response Pathway", source: "WikiPathways"})

// ============================================
// SECTION 9: RELATIONSHIPS — PROJECT → SAMPLE
// ============================================

MATCH (p:Project {sid: "PROJ001"}), (s:Sample {sid: "SAMPLE001"})
MERGE (p)-[:HAS_SAMPLE]->(s);
MATCH (p:Project {sid: "PROJ001"}), (s:Sample {sid: "SAMPLE002"})
MERGE (p)-[:HAS_SAMPLE]->(s);
MATCH (p:Project {sid: "PROJ001"}), (s:Sample {sid: "SAMPLE005"})
MERGE (p)-[:HAS_SAMPLE]->(s);

MATCH (p:Project {sid: "PROJ002"}), (s:Sample {sid: "SAMPLE003"})
MERGE (p)-[:HAS_SAMPLE]->(s);
MATCH (p:Project {sid: "PROJ002"}), (s:Sample {sid: "SAMPLE004"})
MERGE (p)-[:HAS_SAMPLE]->(s);

MATCH (p:Project {sid: "PROJ003"}), (s:Sample {sid: "SAMPLE006"})
MERGE (p)-[:HAS_SAMPLE]->(s);
MATCH (p:Project {sid: "PROJ003"}), (s:Sample {sid: "SAMPLE007"})
MERGE (p)-[:HAS_SAMPLE]->(s);

// ============================================
// SECTION 10: RELATIONSHIPS — SAMPLE → TISSUE
// ============================================

MATCH (s:Sample {sid: "SAMPLE001"}), (t:Tissue {sid: "UBERON:0002107"})
MERGE (s)-[:TAKEN_FROM]->(t);
MATCH (s:Sample {sid: "SAMPLE002"}), (t:Tissue {sid: "UBERON:0002107"})
MERGE (s)-[:TAKEN_FROM]->(t);
MATCH (s:Sample {sid: "SAMPLE005"}), (t:Tissue {sid: "UBERON:0002107"})
MERGE (s)-[:TAKEN_FROM]->(t);

MATCH (s:Sample {sid: "SAMPLE003"}), (t:Tissue {sid: "UBERON:0001264"})
MERGE (s)-[:TAKEN_FROM]->(t);
MATCH (s:Sample {sid: "SAMPLE004"}), (t:Tissue {sid: "UBERON:0001264"})
MERGE (s)-[:TAKEN_FROM]->(t);

MATCH (s:Sample {sid: "SAMPLE006"}), (t:Tissue {sid: "UBERON:0000945"})
MERGE (s)-[:TAKEN_FROM]->(t);
MATCH (s:Sample {sid: "SAMPLE007"}), (t:Tissue {sid: "UBERON:0000945"})
MERGE (s)-[:TAKEN_FROM]->(t);

// ============================================
// SECTION 11: RELATIONSHIPS — SAMPLE → PHENOTYPE
// ============================================

MATCH (s:Sample {sid: "SAMPLE001"}), (ph:EFO {sid: "EFO:0001421"})
MERGE (s)-[:HAS_PHENOTYPE]->(ph);
MATCH (s:Sample {sid: "SAMPLE001"}), (ph:EFO {sid: "EFO:0004465"})
MERGE (s)-[:HAS_PHENOTYPE]->(ph);

MATCH (s:Sample {sid: "SAMPLE003"}), (ph:EFO {sid: "EFO:0004220"})
MERGE (s)-[:HAS_PHENOTYPE]->(ph);

MATCH (s:Sample {sid: "SAMPLE005"}), (ph:EFO {sid: "EFO:0004465"})
MERGE (s)-[:HAS_PHENOTYPE]->(ph);

MATCH (s:Sample {sid: "SAMPLE006"}), (ph:EFO {sid: "EFO:0000685"})
MERGE (s)-[:HAS_PHENOTYPE]->(ph);
MATCH (s:Sample {sid: "SAMPLE006"}), (ph:EFO {sid: "EFO:0004220"})
MERGE (s)-[:HAS_PHENOTYPE]->(ph);

// ============================================
// SECTION 12: RELATIONSHIPS — SAMPLE → EXPERIMENT
// RNA-seq assignments
// ============================================

MATCH (s:Sample {sid: "SAMPLE001"}), (e:Experiment {sid: "EXP001"})
MERGE (s)-[:HAS_EXPERIMENT]->(e);
MATCH (s:Sample {sid: "SAMPLE002"}), (e:Experiment {sid: "EXP001"})
MERGE (s)-[:HAS_EXPERIMENT]->(e);
MATCH (s:Sample {sid: "SAMPLE005"}), (e:Experiment {sid: "EXP001"})
MERGE (s)-[:HAS_EXPERIMENT]->(e);

MATCH (s:Sample {sid: "SAMPLE003"}), (e:Experiment {sid: "EXP002"})
MERGE (s)-[:HAS_EXPERIMENT]->(e);
MATCH (s:Sample {sid: "SAMPLE004"}), (e:Experiment {sid: "EXP002"})
MERGE (s)-[:HAS_EXPERIMENT]->(e);

MATCH (s:Sample {sid: "SAMPLE006"}), (e:Experiment {sid: "EXP003"})
MERGE (s)-[:HAS_EXPERIMENT]->(e);
MATCH (s:Sample {sid: "SAMPLE007"}), (e:Experiment {sid: "EXP003"})
MERGE (s)-[:HAS_EXPERIMENT]->(e);

// Proteomics experiment assignments
MATCH (s:Sample {sid: "SAMPLE001"}), (e:Experiment {sid: "EXP004"})
MERGE (s)-[:HAS_EXPERIMENT]->(e);
MATCH (s:Sample {sid: "SAMPLE002"}), (e:Experiment {sid: "EXP004"})
MERGE (s)-[:HAS_EXPERIMENT]->(e);
MATCH (s:Sample {sid: "SAMPLE005"}), (e:Experiment {sid: "EXP004"})
MERGE (s)-[:HAS_EXPERIMENT]->(e);

MATCH (s:Sample {sid: "SAMPLE003"}), (e:Experiment {sid: "EXP005"})
MERGE (s)-[:HAS_EXPERIMENT]->(e);
MATCH (s:Sample {sid: "SAMPLE004"}), (e:Experiment {sid: "EXP005"})
MERGE (s)-[:HAS_EXPERIMENT]->(e);

MATCH (s:Sample {sid: "SAMPLE006"}), (e:Experiment {sid: "EXP006"})
MERGE (s)-[:HAS_EXPERIMENT]->(e);
MATCH (s:Sample {sid: "SAMPLE007"}), (e:Experiment {sid: "EXP006"})
MERGE (s)-[:HAS_EXPERIMENT]->(e);

// DIA-PASEF cross-platform validation (NAFLD liver samples)
MATCH (s:Sample {sid: "SAMPLE001"}), (e:Experiment {sid: "EXP007"})
MERGE (s)-[:HAS_EXPERIMENT]->(e);
MATCH (s:Sample {sid: "SAMPLE002"}), (e:Experiment {sid: "EXP007"})
MERGE (s)-[:HAS_EXPERIMENT]->(e);

// ============================================
// SECTION 13: RELATIONSHIPS — COMPARISON → EXPERIMENT
// ============================================

MATCH (c:Comparison {sid: "COMP001"}), (e:Experiment {sid: "EXP001"})
MERGE (c)-[:COMPARES]->(e);
MATCH (c:Comparison {sid: "COMP001"}), (e:Experiment {sid: "EXP004"})
MERGE (c)-[:COMPARES]->(e);

MATCH (c:Comparison {sid: "COMP002"}), (e:Experiment {sid: "EXP002"})
MERGE (c)-[:COMPARES]->(e);
MATCH (c:Comparison {sid: "COMP002"}), (e:Experiment {sid: "EXP005"})
MERGE (c)-[:COMPARES]->(e);

MATCH (c:Comparison {sid: "COMP003"}), (e:Experiment {sid: "EXP003"})
MERGE (c)-[:COMPARES]->(e);
MATCH (c:Comparison {sid: "COMP003"}), (e:Experiment {sid: "EXP006"})
MERGE (c)-[:COMPARES]->(e);

MATCH (c:Comparison {sid: "COMP004"}), (e:Experiment {sid: "EXP001"})
MERGE (c)-[:COMPARES]->(e);
MATCH (c:Comparison {sid: "COMP004"}), (e:Experiment {sid: "EXP002"})
MERGE (c)-[:COMPARES]->(e);

MATCH (c:Comparison {sid: "COMP008"}), (e:Experiment {sid: "EXP001"})
MERGE (c)-[:COMPARES]->(e);
MATCH (c:Comparison {sid: "COMP008"}), (e:Experiment {sid: "EXP002"})
MERGE (c)-[:COMPARES]->(e);
MATCH (c:Comparison {sid: "COMP008"}), (e:Experiment {sid: "EXP003"})
MERGE (c)-[:COMPARES]->(e);
MATCH (c:Comparison {sid: "COMP008"}), (e:Experiment {sid: "EXP004"})
MERGE (c)-[:COMPARES]->(e);
MATCH (c:Comparison {sid: "COMP008"}), (e:Experiment {sid: "EXP005"})
MERGE (c)-[:COMPARES]->(e);
MATCH (c:Comparison {sid: "COMP008"}), (e:Experiment {sid: "EXP006"})
MERGE (c)-[:COMPARES]->(e);

// COMP009: multi-omics integration — RNA-seq + two proteomics platforms
MATCH (c:Comparison {sid: "COMP009"}), (e:Experiment {sid: "EXP001"})
MERGE (c)-[:COMPARES]->(e);
MATCH (c:Comparison {sid: "COMP009"}), (e:Experiment {sid: "EXP004"})
MERGE (c)-[:COMPARES]->(e);
MATCH (c:Comparison {sid: "COMP009"}), (e:Experiment {sid: "EXP007"})
MERGE (c)-[:COMPARES]->(e);

// ============================================
// SECTION 14: RELATIONSHIPS — COMPARISON → SAMPLE
// ============================================

MATCH (c:Comparison {sid: "COMP001"}), (s:Sample {sid: "SAMPLE001"})
MERGE (c)-[:INCLUDES_CASE]->(s);
MATCH (c:Comparison {sid: "COMP001"}), (s:Sample {sid: "SAMPLE005"})
MERGE (c)-[:INCLUDES_CASE]->(s);
MATCH (c:Comparison {sid: "COMP001"}), (s:Sample {sid: "SAMPLE002"})
MERGE (c)-[:INCLUDES_CONTROL]->(s);

MATCH (c:Comparison {sid: "COMP002"}), (s:Sample {sid: "SAMPLE003"})
MERGE (c)-[:INCLUDES_CASE]->(s);
MATCH (c:Comparison {sid: "COMP002"}), (s:Sample {sid: "SAMPLE004"})
MERGE (c)-[:INCLUDES_CONTROL]->(s);

MATCH (c:Comparison {sid: "COMP003"}), (s:Sample {sid: "SAMPLE006"})
MERGE (c)-[:INCLUDES_CASE]->(s);
MATCH (c:Comparison {sid: "COMP003"}), (s:Sample {sid: "SAMPLE007"})
MERGE (c)-[:INCLUDES_CONTROL]->(s);

MATCH (c:Comparison {sid: "COMP006"}), (s:Sample)-[:HAS_PHENOTYPE]->(ph:EFO {sid: "EFO:0004220"})
MERGE (c)-[:INCLUDES_CASE]->(s);
MATCH (c:Comparison {sid: "COMP006"}), (s:Sample)
WHERE NOT (s)-[:HAS_PHENOTYPE]->(:EFO {sid: "EFO:0004220"})
  AND s.condition = "Healthy"
MERGE (c)-[:INCLUDES_CONTROL]->(s);

// ============================================
// SECTION 15: RELATIONSHIPS — COMPARISON → DISEASE
// ============================================

MATCH (c:Comparison {sid: "COMP001"}), (d:Disease {sid: "MONDO:0005359"})
MERGE (c)-[:STUDIES_DISEASE]->(d);

MATCH (c:Comparison {sid: "COMP002"}), (d:Disease {sid: "MONDO:0005015"})
MERGE (c)-[:STUDIES_DISEASE]->(d);

MATCH (c:Comparison {sid: "COMP003"}), (d:Disease {sid: "MONDO:0011382"})
MERGE (c)-[:STUDIES_DISEASE]->(d);

MATCH (c:Comparison {sid: "COMP004"}), (d:Disease {sid: "MONDO:0005359"})
MERGE (c)-[:STUDIES_DISEASE]->(d);
MATCH (c:Comparison {sid: "COMP004"}), (d:Disease {sid: "MONDO:0005015"})
MERGE (c)-[:STUDIES_DISEASE]->(d);

MATCH (c:Comparison {sid: "COMP008"}), (d:Disease {sid: "MONDO:0005359"})
MERGE (c)-[:STUDIES_DISEASE]->(d);
MATCH (c:Comparison {sid: "COMP008"}), (d:Disease {sid: "MONDO:0005015"})
MERGE (c)-[:STUDIES_DISEASE]->(d);
MATCH (c:Comparison {sid: "COMP008"}), (d:Disease {sid: "MONDO:0011382"})
MERGE (c)-[:STUDIES_DISEASE]->(d);

MATCH (c:Comparison {sid: "COMP009"}), (d:Disease {sid: "MONDO:0005359"})
MERGE (c)-[:STUDIES_DISEASE]->(d);

// ============================================
// SECTION 16: EXPERIMENT → GENE (RNA-seq HAS_VALUE)
// ============================================

MATCH (e:Experiment {sid: "EXP001"}), (g:Gene {symbol: "PIK3CG"})
MERGE (e)-[:HAS_VALUE {logFC: 2.5, pValue: 0.001, regulated: "up", baseMean: 1250.3}]->(g);

MATCH (e:Experiment {sid: "EXP001"}), (g:Gene {symbol: "CXCL10"})
MERGE (e)-[:HAS_VALUE {logFC: 3.2, pValue: 0.0005, regulated: "up", baseMean: 890.5}]->(g);

MATCH (e:Experiment {sid: "EXP001"}), (g:Gene {symbol: "CD36"})
MERGE (e)-[:HAS_VALUE {logFC: 2.8, pValue: 0.0008, regulated: "up", baseMean: 3200.1}]->(g);

MATCH (e:Experiment {sid: "EXP001"}), (g:Gene {symbol: "ALB"})
MERGE (e)-[:HAS_VALUE {logFC: -1.5, pValue: 0.02, regulated: "down", baseMean: 45000.8}]->(g);

MATCH (e:Experiment {sid: "EXP002"}), (g:Gene {symbol: "MTOR"})
MERGE (e)-[:HAS_VALUE {logFC: -1.8, pValue: 0.01, regulated: "down", baseMean: 1580.2}]->(g);

MATCH (e:Experiment {sid: "EXP002"}), (g:Gene {symbol: "AKT1"})
MERGE (e)-[:HAS_VALUE {logFC: 2.1, pValue: 0.002, regulated: "up", baseMean: 2100.4}]->(g);

MATCH (e:Experiment {sid: "EXP002"}), (g:Gene {symbol: "PPARG"})
MERGE (e)-[:HAS_VALUE {logFC: -2.3, pValue: 0.0003, regulated: "down", baseMean: 980.6}]->(g);

MATCH (e:Experiment {sid: "EXP002"}), (g:Gene {symbol: "CXCL8"})
MERGE (e)-[:HAS_VALUE {logFC: 2.9, pValue: 0.0006, regulated: "up", baseMean: 1340.2}]->(g);

MATCH (e:Experiment {sid: "EXP003"}), (g:Gene {symbol: "CD36"})
MERGE (e)-[:HAS_VALUE {logFC: 3.5, pValue: 0.0001, regulated: "up", baseMean: 2890.7}]->(g);

MATCH (e:Experiment {sid: "EXP003"}), (g:Gene {symbol: "PIK3CG"})
MERGE (e)-[:HAS_VALUE {logFC: 1.9, pValue: 0.004, regulated: "up", baseMean: 1100.3}]->(g);

// ============================================
// SECTION 17: EXPERIMENT → PROTEIN (Proteomics HAS_VALUE)
// Properties: logFC, pValue, regulated, intensity, peptides, coverage
// ============================================

// EXP004 — NAFLD proteomics (TMT-MS, Orbitrap Fusion)
MATCH (e:Experiment {sid: "EXP004"}), (p:Protein {sid: "P48736"})
MERGE (e)-[:HAS_VALUE {logFC: -2.3, pValue: 0.002, regulated: "down", intensity: 25000000.0, peptides: 12, coverage: 45.2}]->(p);

MATCH (e:Experiment {sid: "EXP004"}), (p:Protein {sid: "P16671"})
MERGE (e)-[:HAS_VALUE {logFC: 3.1, pValue: 0.0003, regulated: "up", intensity: 58000000.0, peptides: 18, coverage: 62.1}]->(p);

MATCH (e:Experiment {sid: "EXP004"}), (p:Protein {sid: "P02778"})
MERGE (e)-[:HAS_VALUE {logFC: 2.8, pValue: 0.0008, regulated: "up", intensity: 1200000.0, peptides: 8, coverage: 38.5}]->(p);

MATCH (e:Experiment {sid: "EXP004"}), (p:Protein {sid: "P02768"})
MERGE (e)-[:HAS_VALUE {logFC: -1.6, pValue: 0.015, regulated: "down", intensity: 890000000.0, peptides: 35, coverage: 72.3}]->(p);

MATCH (e:Experiment {sid: "EXP004"}), (p:Protein {sid: "P01375"})
MERGE (e)-[:HAS_VALUE {logFC: 2.5, pValue: 0.001, regulated: "up", intensity: 3200000.0, peptides: 6, coverage: 42.1}]->(p);

MATCH (e:Experiment {sid: "EXP004"}), (p:Protein {sid: "P35354"})
MERGE (e)-[:HAS_VALUE {logFC: 3.4, pValue: 0.0002, regulated: "up", intensity: 4500000.0, peptides: 14, coverage: 56.8}]->(p);

// EXP005 — T2D proteomics (TMT-MS, Orbitrap Fusion)
MATCH (e:Experiment {sid: "EXP005"}), (p:Protein {sid: "P42345"})
MERGE (e)-[:HAS_VALUE {logFC: -1.7, pValue: 0.012, regulated: "down", intensity: 18000000.0, peptides: 22, coverage: 38.2}]->(p);

MATCH (e:Experiment {sid: "EXP005"}), (p:Protein {sid: "P31749"})
MERGE (e)-[:HAS_VALUE {logFC: 2.0, pValue: 0.003, regulated: "up", intensity: 21000000.0, peptides: 16, coverage: 52.4}]->(p);

MATCH (e:Experiment {sid: "EXP005"}), (p:Protein {sid: "P37231"})
MERGE (e)-[:HAS_VALUE {logFC: -2.1, pValue: 0.0005, regulated: "down", intensity: 8500000.0, peptides: 11, coverage: 41.3}]->(p);

MATCH (e:Experiment {sid: "EXP005"}), (p:Protein {sid: "P01308"})
MERGE (e)-[:HAS_VALUE {logFC: -3.2, pValue: 0.0001, regulated: "down", intensity: 520000.0, peptides: 4, coverage: 48.6}]->(p);

MATCH (e:Experiment {sid: "EXP005"}), (p:Protein {sid: "P48736"})
MERGE (e)-[:HAS_VALUE {logFC: 1.8, pValue: 0.008, regulated: "up", intensity: 19000000.0, peptides: 10, coverage: 43.7}]->(p);

// EXP006 — MetSyn proteomics (Label-free, Q Exactive HF)
MATCH (e:Experiment {sid: "EXP006"}), (p:Protein {sid: "P16671"})
MERGE (e)-[:HAS_VALUE {logFC: 4.2, pValue: 0.00005, regulated: "up", intensity: 78000000.0, peptides: 21, coverage: 68.9}]->(p);

MATCH (e:Experiment {sid: "EXP006"}), (p:Protein {sid: "P48736"})
MERGE (e)-[:HAS_VALUE {logFC: 2.1, pValue: 0.002, regulated: "up", intensity: 28000000.0, peptides: 13, coverage: 47.2}]->(p);

MATCH (e:Experiment {sid: "EXP006"}), (p:Protein {sid: "P37231"})
MERGE (e)-[:HAS_VALUE {logFC: -1.9, pValue: 0.006, regulated: "down", intensity: 6500000.0, peptides: 9, coverage: 38.1}]->(p);

MATCH (e:Experiment {sid: "EXP006"}), (p:Protein {sid: "P01375"})
MERGE (e)-[:HAS_VALUE {logFC: 3.6, pValue: 0.0001, regulated: "up", intensity: 5100000.0, peptides: 7, coverage: 51.3}]->(p);

// EXP007 — NAFLD DIA-PASEF (timsTOF Pro) — used in COMP009 multi-omics integration
MATCH (e:Experiment {sid: "EXP007"}), (p:Protein {sid: "P48736"})
MERGE (e)-[:HAS_VALUE {logFC: 2.4, pValue: 0.0015, regulated: "up", intensity: 32000000.0, peptides: 15, coverage: 51.8}]->(p);

MATCH (e:Experiment {sid: "EXP007"}), (p:Protein {sid: "P16671"})
MERGE (e)-[:HAS_VALUE {logFC: 2.9, pValue: 0.0006, regulated: "up", intensity: 61000000.0, peptides: 19, coverage: 64.5}]->(p);

MATCH (e:Experiment {sid: "EXP007"}), (p:Protein {sid: "P31749"})
MERGE (e)-[:HAS_VALUE {logFC: 1.7, pValue: 0.01, regulated: "up", intensity: 15000000.0, peptides: 12, coverage: 46.3}]->(p);

MATCH (e:Experiment {sid: "EXP007"}), (p:Protein {sid: "P05067"})
MERGE (e)-[:HAS_VALUE {logFC: 1.4, pValue: 0.025, regulated: "up", intensity: 8200000.0, peptides: 24, coverage: 28.7}]->(p);

MATCH (e:Experiment {sid: "EXP007"}), (p:Protein {sid: "P10636"})
MERGE (e)-[:HAS_VALUE {logFC: 1.6, pValue: 0.018, regulated: "up", intensity: 5500000.0, peptides: 11, coverage: 35.2}]->(p);

MATCH (e:Experiment {sid: "EXP007"}), (p:Protein {sid: "P02768"})
MERGE (e)-[:HAS_VALUE {logFC: -1.5, pValue: 0.02, regulated: "down", intensity: 920000000.0, peptides: 38, coverage: 75.6}]->(p);

// ============================================
// SECTION 18: COMPARISON → GENE (FOUND_DIFFERENTIAL, transcriptomics)
// data_type="transcriptomics" on all these
// ============================================

// COMP001 — NAFLD transcriptomics
MATCH (c:Comparison {sid: "COMP001"}), (g:Gene {symbol: "PIK3CG"})
MERGE (c)-[:FOUND_DIFFERENTIAL {logFC: 2.5, pValue: 0.001, adjPValue: 0.015, regulated: "up", significance: "significant", data_type: "transcriptomics"}]->(g);

MATCH (c:Comparison {sid: "COMP001"}), (g:Gene {symbol: "CXCL10"})
MERGE (c)-[:FOUND_DIFFERENTIAL {logFC: 3.2, pValue: 0.0005, adjPValue: 0.008, regulated: "up", significance: "significant", data_type: "transcriptomics"}]->(g);

MATCH (c:Comparison {sid: "COMP001"}), (g:Gene {symbol: "CD36"})
MERGE (c)-[:FOUND_DIFFERENTIAL {logFC: 2.8, pValue: 0.0008, adjPValue: 0.012, regulated: "up", significance: "significant", data_type: "transcriptomics"}]->(g);

MATCH (c:Comparison {sid: "COMP001"}), (g:Gene {symbol: "ALB"})
MERGE (c)-[:FOUND_DIFFERENTIAL {logFC: -1.5, pValue: 0.02, adjPValue: 0.048, regulated: "down", significance: "significant", data_type: "transcriptomics"}]->(g);

// COMP002 — T2D transcriptomics
MATCH (c:Comparison {sid: "COMP002"}), (g:Gene {symbol: "MTOR"})
MERGE (c)-[:FOUND_DIFFERENTIAL {logFC: -1.8, pValue: 0.01, adjPValue: 0.045, regulated: "down", significance: "significant", data_type: "transcriptomics"}]->(g);

MATCH (c:Comparison {sid: "COMP002"}), (g:Gene {symbol: "AKT1"})
MERGE (c)-[:FOUND_DIFFERENTIAL {logFC: 2.1, pValue: 0.002, adjPValue: 0.018, regulated: "up", significance: "significant", data_type: "transcriptomics"}]->(g);

MATCH (c:Comparison {sid: "COMP002"}), (g:Gene {symbol: "PPARG"})
MERGE (c)-[:FOUND_DIFFERENTIAL {logFC: -2.3, pValue: 0.0003, adjPValue: 0.006, regulated: "down", significance: "significant", data_type: "transcriptomics"}]->(g);

MATCH (c:Comparison {sid: "COMP002"}), (g:Gene {symbol: "CXCL8"})
MERGE (c)-[:FOUND_DIFFERENTIAL {logFC: 2.9, pValue: 0.0006, adjPValue: 0.01, regulated: "up", significance: "significant", data_type: "transcriptomics"}]->(g);

// COMP008 — meta-analysis
MATCH (c:Comparison {sid: "COMP008"}), (g:Gene {symbol: "PIK3CG"})
MERGE (c)-[:FOUND_DIFFERENTIAL {logFC: 2.2, pValue: 0.0001, adjPValue: 0.005, regulated: "up", significance: "significant", data_type: "meta_analysis", note: "Shared across NAFLD and MetSyn"}]->(g);

MATCH (c:Comparison {sid: "COMP008"}), (p:Protein {sid: "P48736"})
MERGE (c)-[:FOUND_DIFFERENTIAL {logFC: 2.1, pValue: 0.0002, adjPValue: 0.006, regulated: "up", significance: "significant", data_type: "meta_analysis", note: "Consistent protein-level validation"}]->(p);

// COMP009 — multi-omics integration (transcriptomics layer with correlation values)
MATCH (c:Comparison {sid: "COMP009"}), (g:Gene {symbol: "PIK3CG"})
MERGE (c)-[:FOUND_DIFFERENTIAL {logFC: 2.5, pValue: 0.001, adjPValue: 0.015, regulated: "up", significance: "significant", data_type: "transcriptomics", correlation: 0.85}]->(g);

MATCH (c:Comparison {sid: "COMP009"}), (g:Gene {symbol: "CD36"})
MERGE (c)-[:FOUND_DIFFERENTIAL {logFC: 2.8, pValue: 0.0008, adjPValue: 0.012, regulated: "up", significance: "significant", data_type: "transcriptomics", correlation: 0.92}]->(g);

// ============================================
// SECTION 19: COMPARISON → PROTEIN (FOUND_DIFFERENTIAL, proteomics)
// data_type="proteomics" on all these
// ============================================

// COMP001 — NAFLD proteomics layer
MATCH (c:Comparison {sid: "COMP001"}), (p:Protein {sid: "P48736"})
MERGE (c)-[:FOUND_DIFFERENTIAL {logFC: 2.3, pValue: 0.002, adjPValue: 0.018, regulated: "up", significance: "significant", data_type: "proteomics"}]->(p);

MATCH (c:Comparison {sid: "COMP001"}), (p:Protein {sid: "P16671"})
MERGE (c)-[:FOUND_DIFFERENTIAL {logFC: 3.1, pValue: 0.0003, adjPValue: 0.006, regulated: "up", significance: "significant", data_type: "proteomics"}]->(p);

MATCH (c:Comparison {sid: "COMP001"}), (p:Protein {sid: "P02778"})
MERGE (c)-[:FOUND_DIFFERENTIAL {logFC: 2.8, pValue: 0.0008, adjPValue: 0.012, regulated: "up", significance: "significant", data_type: "proteomics"}]->(p);

MATCH (c:Comparison {sid: "COMP001"}), (p:Protein {sid: "P01375"})
MERGE (c)-[:FOUND_DIFFERENTIAL {logFC: 2.5, pValue: 0.001, adjPValue: 0.015, regulated: "up", significance: "significant", data_type: "proteomics"}]->(p);

MATCH (c:Comparison {sid: "COMP001"}), (p:Protein {sid: "P35354"})
MERGE (c)-[:FOUND_DIFFERENTIAL {logFC: 3.4, pValue: 0.0002, adjPValue: 0.005, regulated: "up", significance: "significant", data_type: "proteomics"}]->(p);

// COMP002 — T2D proteomics layer
MATCH (c:Comparison {sid: "COMP002"}), (p:Protein {sid: "P42345"})
MERGE (c)-[:FOUND_DIFFERENTIAL {logFC: -1.7, pValue: 0.012, adjPValue: 0.048, regulated: "down", significance: "significant", data_type: "proteomics"}]->(p);

MATCH (c:Comparison {sid: "COMP002"}), (p:Protein {sid: "P31749"})
MERGE (c)-[:FOUND_DIFFERENTIAL {logFC: 2.0, pValue: 0.003, adjPValue: 0.022, regulated: "up", significance: "significant", data_type: "proteomics"}]->(p);

MATCH (c:Comparison {sid: "COMP002"}), (p:Protein {sid: "P37231"})
MERGE (c)-[:FOUND_DIFFERENTIAL {logFC: -2.1, pValue: 0.0005, adjPValue: 0.008, regulated: "down", significance: "significant", data_type: "proteomics"}]->(p);

// COMP009 — multi-omics integration (proteomics layer with correlation values)
MATCH (c:Comparison {sid: "COMP009"}), (p:Protein {sid: "P48736"})
MERGE (c)-[:FOUND_DIFFERENTIAL {logFC: 2.35, pValue: 0.0018, adjPValue: 0.017, regulated: "up", significance: "significant", data_type: "proteomics", correlation: 0.85}]->(p);

MATCH (c:Comparison {sid: "COMP009"}), (p:Protein {sid: "P16671"})
MERGE (c)-[:FOUND_DIFFERENTIAL {logFC: 3.0, pValue: 0.0005, adjPValue: 0.008, regulated: "up", significance: "significant", data_type: "proteomics", correlation: 0.92}]->(p);

// ============================================
// SECTION 20: GENE → PROTEIN (CODES)
// ============================================

MATCH (g:Gene {symbol: "PIK3CG"}), (p:Protein {sid: "P48736"})
MERGE (g)-[:CODES]->(p);
MATCH (g:Gene {symbol: "CXCL10"}), (p:Protein {sid: "P02778"})
MERGE (g)-[:CODES]->(p);
MATCH (g:Gene {symbol: "MTOR"}), (p:Protein {sid: "P42345"})
MERGE (g)-[:CODES]->(p);
MATCH (g:Gene {symbol: "AKT1"}), (p:Protein {sid: "P31749"})
MERGE (g)-[:CODES]->(p);
MATCH (g:Gene {symbol: "PPARG"}), (p:Protein {sid: "P37231"})
MERGE (g)-[:CODES]->(p);
MATCH (g:Gene {symbol: "CD36"}), (p:Protein {sid: "P16671"})
MERGE (g)-[:CODES]->(p);
MATCH (g:Gene {symbol: "ALB"}), (p:Protein {sid: "P02768"})
MERGE (g)-[:CODES]->(p);

// ============================================
// SECTION 21: GENE → ID (MAPPED, cross-references)
// ============================================

MATCH (g:Gene {symbol: "PIK3CG"}), (id:ID {sid: "5294"})
MERGE (g)-[:MAPPED]->(id);
MATCH (g:Gene {symbol: "CXCL10"}), (id:ID {sid: "3627"})
MERGE (g)-[:MAPPED]->(id);
MATCH (g:Gene {symbol: "MTOR"}), (id:ID {sid: "2475"})
MERGE (g)-[:MAPPED]->(id);
MATCH (g:Gene {symbol: "AKT1"}), (id:ID {sid: "207"})
MERGE (g)-[:MAPPED]->(id);
MATCH (g:Gene {symbol: "PPARG"}), (id:ID {sid: "5468"})
MERGE (g)-[:MAPPED]->(id);

// ============================================
// SECTION 22: GENE → DISEASE (RELATED_TO)
// Sources: DisGeNET, OpenTargets
// ============================================

MATCH (g:Gene {symbol: "PIK3CG"}), (d:Disease {sid: "MONDO:0005359"})
MERGE (g)-[:RELATED_TO {source: "DisGeNET", score: 0.75}]->(d);

MATCH (g:Gene {symbol: "PPARG"}), (d:Disease {sid: "MONDO:0005015"})
MERGE (g)-[:RELATED_TO {source: "OpenTargets", score: 0.85}]->(d);

MATCH (g:Gene {symbol: "MTOR"}), (d:Disease {sid: "MONDO:0005015"})
MERGE (g)-[:RELATED_TO {source: "DisGeNET", score: 0.68}]->(d);

MATCH (g:Gene {symbol: "CD36"}), (d:Disease {sid: "MONDO:0011382"})
MERGE (g)-[:RELATED_TO {source: "OpenTargets", score: 0.72}]->(d);

MATCH (g:Gene {symbol: "AKT1"}), (d:Disease {sid: "MONDO:0005015"})
MERGE (g)-[:RELATED_TO {source: "DisGeNET", score: 0.81}]->(d);

// ============================================
// SECTION 23: PROTEIN → GO (ASSOCIATED_WITH)
// ============================================

MATCH (p:Protein {sid: "P48736"}), (go:GO {sid: "GO:0008286"})
MERGE (p)-[:ASSOCIATED_WITH {source: "GO"}]->(go);
MATCH (p:Protein {sid: "P48736"}), (go:GO {sid: "GO:0042593"})
MERGE (p)-[:ASSOCIATED_WITH {source: "GO"}]->(go);

MATCH (p:Protein {sid: "P02778"}), (go:GO {sid: "GO:0006954"})
MERGE (p)-[:ASSOCIATED_WITH {source: "GO"}]->(go);
MATCH (p:Protein {sid: "P02778"}), (go:GO {sid: "GO:0071356"})
MERGE (p)-[:ASSOCIATED_WITH {source: "GO"}]->(go);

MATCH (p:Protein {sid: "P42345"}), (go:GO {sid: "GO:0008286"})
MERGE (p)-[:ASSOCIATED_WITH {source: "GO"}]->(go);
MATCH (p:Protein {sid: "P42345"}), (go:GO {sid: "GO:0042593"})
MERGE (p)-[:ASSOCIATED_WITH {source: "GO"}]->(go);

MATCH (p:Protein {sid: "P31749"}), (go:GO {sid: "GO:0008286"})
MERGE (p)-[:ASSOCIATED_WITH {source: "GO"}]->(go);
MATCH (p:Protein {sid: "P31749"}), (go:GO {sid: "GO:0042593"})
MERGE (p)-[:ASSOCIATED_WITH {source: "GO"}]->(go);

MATCH (p:Protein {sid: "P37231"}), (go:GO {sid: "GO:0005158"})
MERGE (p)-[:ASSOCIATED_WITH {source: "GO"}]->(go);
MATCH (p:Protein {sid: "P37231"}), (go:GO {sid: "GO:0006629"})
MERGE (p)-[:ASSOCIATED_WITH {source: "GO"}]->(go);
MATCH (p:Protein {sid: "P37231"}), (go:GO {sid: "GO:0030154"})
MERGE (p)-[:ASSOCIATED_WITH {source: "GO"}]->(go);
MATCH (p:Protein {sid: "P37231"}), (go:GO {sid: "GO:0051091"})
MERGE (p)-[:ASSOCIATED_WITH {source: "GO"}]->(go);

MATCH (p:Protein {sid: "P16671"}), (go:GO {sid: "GO:0006629"})
MERGE (p)-[:ASSOCIATED_WITH {source: "GO"}]->(go);

MATCH (p:Protein {sid: "P02768"}), (go:GO {sid: "GO:0006955"})
MERGE (p)-[:ASSOCIATED_WITH {source: "GO"}]->(go);

MATCH (p:Protein {sid: "P01375"}), (go:GO {sid: "GO:0071356"})
MERGE (p)-[:ASSOCIATED_WITH {source: "GO"}]->(go);

MATCH (p:Protein {sid: "P35354"}), (go:GO {sid: "GO:0071356"})
MERGE (p)-[:ASSOCIATED_WITH {source: "GO"}]->(go);

MATCH (p:Protein {sid: "P01308"}), (go:GO {sid: "GO:0006006"})
MERGE (p)-[:ASSOCIATED_WITH {source: "GO"}]->(go);
MATCH (p:Protein {sid: "P01308"}), (go:GO {sid: "GO:0042593"})
MERGE (p)-[:ASSOCIATED_WITH {source: "GO"}]->(go);

// ============================================
// SECTION 24: PROTEIN-PROTEIN INTERACTIONS (STRING)
// PI3K → AKT → mTOR → PPARG signalling cascade
// + inflammatory network (CXCL10, TNF, PTGS2)
// ============================================

MATCH (p1:Protein {sid: "P48736"}), (p2:Protein {sid: "P31749"})
MERGE (p1)-[:INTERACTS_WITH {source: "STRING", score: 0.9}]->(p2);
MERGE (p2)-[:INTERACTS_WITH {source: "STRING", score: 0.9}]->(p1);

MATCH (p1:Protein {sid: "P31749"}), (p2:Protein {sid: "P42345"})
MERGE (p1)-[:INTERACTS_WITH {source: "STRING", score: 0.95}]->(p2);
MERGE (p2)-[:INTERACTS_WITH {source: "STRING", score: 0.95}]->(p1);

MATCH (p1:Protein {sid: "P31749"}), (p2:Protein {sid: "P37231"})
MERGE (p1)-[:INTERACTS_WITH {source: "STRING", score: 0.78}]->(p2);
MERGE (p2)-[:INTERACTS_WITH {source: "STRING", score: 0.78}]->(p1);

MATCH (p1:Protein {sid: "P16671"}), (p2:Protein {sid: "P48736"})
MERGE (p1)-[:INTERACTS_WITH {source: "STRING", score: 0.65}]->(p2);
MERGE (p2)-[:INTERACTS_WITH {source: "STRING", score: 0.65}]->(p1);

MATCH (p1:Protein {sid: "P48736"}), (p2:Protein {sid: "P42345"})
MERGE (p1)-[:INTERACTS_WITH {source: "STRING", score: 0.72, evidence: "experimental"}]->(p2);

MATCH (p1:Protein {sid: "P42345"}), (p2:Protein {sid: "P37231"})
MERGE (p1)-[:INTERACTS_WITH {source: "STRING", score: 0.81, evidence: "experimental"}]->(p2);

MATCH (p1:Protein {sid: "P31749"}), (p2:Protein {sid: "P01308"})
MERGE (p1)-[:INTERACTS_WITH {source: "STRING", score: 0.88, evidence: "experimental"}]->(p2);

MATCH (p1:Protein {sid: "P37231"}), (p2:Protein {sid: "P01308"})
MERGE (p1)-[:INTERACTS_WITH {source: "STRING", score: 0.76, evidence: "database"}]->(p2);

MATCH (p1:Protein {sid: "P16671"}), (p2:Protein {sid: "P31749"})
MERGE (p1)-[:INTERACTS_WITH {source: "STRING", score: 0.68, evidence: "experimental"}]->(p2);

MATCH (p1:Protein {sid: "P16671"}), (p2:Protein {sid: "P37231"})
MERGE (p1)-[:INTERACTS_WITH {source: "STRING", score: 0.55, evidence: "co-expression"}]->(p2);

MATCH (p1:Protein {sid: "P02778"}), (p2:Protein {sid: "P01375"})
MERGE (p1)-[:INTERACTS_WITH {source: "STRING", score: 0.82, evidence: "experimental"}]->(p2);

MATCH (p1:Protein {sid: "P01375"}), (p2:Protein {sid: "P35354"})
MERGE (p1)-[:INTERACTS_WITH {source: "STRING", score: 0.91, evidence: "experimental"}]->(p2);

MATCH (p1:Protein {sid: "P02778"}), (p2:Protein {sid: "P35354"})
MERGE (p1)-[:INTERACTS_WITH {source: "STRING", score: 0.73, evidence: "co-expression"}]->(p2);

MATCH (p1:Protein {sid: "P05067"}), (p2:Protein {sid: "P10636"})
MERGE (p1)-[:INTERACTS_WITH {source: "STRING", score: 0.85, evidence: "experimental"}]->(p2);

// ============================================
// SECTION 25: GO → PATHWAY (IS_PART_OF hierarchy)
// ============================================

// Insulin signaling pathway
MATCH (go:GO {sid: "GO:0008286"}), (pw:Pathway {sid: "KEGG:04910"})
MERGE (go)-[:IS_PART_OF]->(pw);
MATCH (go:GO {sid: "GO:0005158"}), (pw:Pathway {sid: "KEGG:04910"})
MERGE (go)-[:IS_PART_OF]->(pw);
MATCH (go:GO {sid: "GO:0042593"}), (pw:Pathway {sid: "KEGG:04910"})
MERGE (go)-[:IS_PART_OF]->(pw);
MATCH (go:GO {sid: "GO:0008286"}), (pw:Pathway {sid: "REACTOME:R-HSA-74751"})
MERGE (go)-[:IS_PART_OF]->(pw);
MATCH (go:GO {sid: "GO:0006006"}), (pw:Pathway {sid: "KEGG:04910"})
MERGE (go)-[:IS_PART_OF]->(pw);

// PI3K-Akt signaling
MATCH (go:GO {sid: "GO:0008286"}), (pw:Pathway {sid: "KEGG:04151"})
MERGE (go)-[:IS_PART_OF]->(pw);
MATCH (go:GO {sid: "GO:0042593"}), (pw:Pathway {sid: "KEGG:04151"})
MERGE (go)-[:IS_PART_OF]->(pw);
MATCH (go:GO {sid: "GO:0043066"}), (pw:Pathway {sid: "KEGG:04151"})
MERGE (go)-[:IS_PART_OF]->(pw);

// mTOR signaling
MATCH (go:GO {sid: "GO:0042593"}), (pw:Pathway {sid: "KEGG:04150"})
MERGE (go)-[:IS_PART_OF]->(pw);

// Inflammatory pathways
MATCH (go:GO {sid: "GO:0006954"}), (pw:Pathway {sid: "KEGG:04064"})
MERGE (go)-[:IS_PART_OF]->(pw);
MATCH (go:GO {sid: "GO:0071356"}), (pw:Pathway {sid: "KEGG:04064"})
MERGE (go)-[:IS_PART_OF]->(pw);
MATCH (go:GO {sid: "GO:0006954"}), (pw:Pathway {sid: "WIKIPATHWAYS:WP1471"})
MERGE (go)-[:IS_PART_OF]->(pw);
MATCH (go:GO {sid: "GO:0071356"}), (pw:Pathway {sid: "WIKIPATHWAYS:WP1471"})
MERGE (go)-[:IS_PART_OF]->(pw);
MATCH (go:GO {sid: "GO:0006955"}), (pw:Pathway {sid: "WIKIPATHWAYS:WP1471"})
MERGE (go)-[:IS_PART_OF]->(pw);
MATCH (go:GO {sid: "GO:0006954"}), (pw:Pathway {sid: "REACTOME:R-HSA-449147"})
MERGE (go)-[:IS_PART_OF]->(pw);
MATCH (go:GO {sid: "GO:0071356"}), (pw:Pathway {sid: "REACTOME:R-HSA-449147"})
MERGE (go)-[:IS_PART_OF]->(pw);

// Lipid metabolism / PPAR / Adipocytokine pathways
MATCH (go:GO {sid: "GO:0006629"}), (pw:Pathway {sid: "KEGG:04920"})
MERGE (go)-[:IS_PART_OF]->(pw);
MATCH (go:GO {sid: "GO:0006629"}), (pw:Pathway {sid: "KEGG:03320"})
MERGE (go)-[:IS_PART_OF]->(pw);
MATCH (go:GO {sid: "GO:0030154"}), (pw:Pathway {sid: "KEGG:03320"})
MERGE (go)-[:IS_PART_OF]->(pw);
MATCH (go:GO {sid: "GO:0051091"}), (pw:Pathway {sid: "KEGG:03320"})
MERGE (go)-[:IS_PART_OF]->(pw);
MATCH (go:GO {sid: "GO:0006006"}), (pw:Pathway {sid: "KEGG:04920"})
MERGE (go)-[:IS_PART_OF]->(pw);

// ============================================
// SECTION 26: DISEASE → PATHWAY (INVOLVES_PATHWAY)
// ============================================

MATCH (d:Disease {sid: "MONDO:0005359"}), (pw:Pathway {sid: "KEGG:04920"})
MERGE (d)-[:INVOLVES_PATHWAY {evidence: "literature"}]->(pw);
MATCH (d:Disease {sid: "MONDO:0005359"}), (pw:Pathway {sid: "KEGG:03320"})
MERGE (d)-[:INVOLVES_PATHWAY {evidence: "literature"}]->(pw);
MATCH (d:Disease {sid: "MONDO:0005359"}), (pw:Pathway {sid: "KEGG:04151"})
MERGE (d)-[:INVOLVES_PATHWAY {evidence: "literature"}]->(pw);

MATCH (d:Disease {sid: "MONDO:0005015"}), (pw:Pathway {sid: "KEGG:04910"})
MERGE (d)-[:INVOLVES_PATHWAY {evidence: "literature"}]->(pw);
MATCH (d:Disease {sid: "MONDO:0005015"}), (pw:Pathway {sid: "KEGG:04151"})
MERGE (d)-[:INVOLVES_PATHWAY {evidence: "literature"}]->(pw);
MATCH (d:Disease {sid: "MONDO:0005015"}), (pw:Pathway {sid: "KEGG:04920"})
MERGE (d)-[:INVOLVES_PATHWAY {evidence: "literature"}]->(pw);

MATCH (d:Disease {sid: "MONDO:0011382"}), (pw:Pathway {sid: "KEGG:04920"})
MERGE (d)-[:INVOLVES_PATHWAY {evidence: "literature"}]->(pw);
MATCH (d:Disease {sid: "MONDO:0011382"}), (pw:Pathway {sid: "KEGG:04910"})
MERGE (d)-[:INVOLVES_PATHWAY {evidence: "literature"}]->(pw);
