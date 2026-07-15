# Multi-Omics Query Templates

Proven Cypher queries for multi-omics data integration. All queries run against the demo dataset seeded by `demo-seed.cypher`. Adapt `sid` and threshold values to your own data.

---

## 1. Concordant mRNA and Protein Overexpression

The headline multi-omics query. Starting from a `Comparison`, find genes upregulated at both the transcript and protein level. The `data_type` property on `FOUND_DIFFERENTIAL` distinguishes the two omics layers across a single relationship type.

```cypher
WITH
  "COMP001" AS sid,
  0 AS logFCThreshold
MATCH (c:Comparison {sid: sid})-[fd1:FOUND_DIFFERENTIAL]->(g:Gene)-[:CODES]->(p:Protein)<-[fd2:FOUND_DIFFERENTIAL]-(c)
RETURN
  g.symbol AS Gene,
  g.name AS GeneName,
  fd1.logFC AS `mRNA Fold Change`,
  fd2.logFC AS `Protein Fold Change`,
  CASE WHEN fd1.logFC > logFCThreshold AND fd2.logFC > logFCThreshold THEN 'Concordant (Overexpression)'
       WHEN fd1.logFC < logFCThreshold AND fd2.logFC < logFCThreshold THEN 'Concordant (Underexpression)'
       ELSE 'Discordant' END AS Regulation
```

---

## 2. Multi-Omics Correlation in Integration Comparison

Query COMP009 — the dedicated multi-omics comparison combining RNA-seq (EXP001), TMT-MS proteomics (EXP004), and DIA-PASEF proteomics (EXP007). The `correlation` property captures mRNA-protein concordance.

```cypher
MATCH (c:Comparison {sid: 'COMP009'})-[fd:FOUND_DIFFERENTIAL]->(p:Protein)
WHERE fd.correlation >= 0.85 AND fd.correlation <= 0.92
RETURN c, fd, p
```

---

## 3. Multi-Omics Gene Signature for a Disease

Starting with a disease MONDO ID, find genes upregulated at both the transcript and protein level, returning the average fold change across both layers.

```cypher
WITH
  "MONDO:0005359" AS diseaseSid,
  "up" AS regulationDirection,
  "transcriptomics" AS rnaDataType,
  "proteomics" AS proteomicsDataType
MATCH
  (disease:Disease {sid: diseaseSid})<-[:STUDIES_DISEASE]-(comp:Comparison)-[rnaR:FOUND_DIFFERENTIAL]->(gene:Gene)
WHERE rnaR.regulated = regulationDirection AND rnaR.data_type = rnaDataType
MATCH
  (gene)-[:CODES]->(protein:Protein)<-[protR:FOUND_DIFFERENTIAL]-(comp)
WHERE protR.regulated = regulationDirection AND protR.data_type = proteomicsDataType
RETURN
  disease.name AS Disease,
  gene.symbol AS Gene,
  rnaR.logFC AS Transcript_FC,
  protR.logFC AS Protein_FC,
  (rnaR.logFC + protR.logFC) / 2.0 AS Avg_logFC,
  round(abs(rnaR.logFC - protR.logFC), 2) AS mRNA_Protein_Delta
ORDER BY Avg_logFC DESC
```

---

## 4. Post-Transcriptional Regulation Detection

Find proteins that change significantly in a proteomics experiment without a matching mRNA change direction — evidence of post-transcriptional regulation.

```cypher
WITH
  "Proteomics" AS experimentType,
  1.5 AS logFCThreshold,
  0.05 AS pValueThreshold
MATCH
  (exp:Experiment {type: experimentType})-[r:HAS_VALUE]->(protein:Protein),
  (protein)<-[:CODES]-(gene:Gene)<-[fd:FOUND_DIFFERENTIAL]-(comp:Comparison)-[:COMPARES]->(exp)
WHERE
  r.pValue < pValueThreshold AND abs(r.logFC) > logFCThreshold
  AND fd.regulated <> r.regulated
RETURN
  protein.name AS Protein,
  gene.symbol AS Gene,
  r.logFC AS Protein_logFC,
  r.pValue AS PValue,
  r.regulated AS ProteinDirection,
  fd.regulated AS mRNADirection
```

---

## 5. Proteins and Genes Associated with a Disease

Starting with a disease of interest, trace through gene-disease associations to proteins and their GO biological processes.

```cypher
WITH "Non-alcoholic fatty liver disease" AS diseaseName
MATCH (d:Disease {name: diseaseName})<-[:RELATED_TO]-(g:Gene)-[:CODES]->(p:Protein)-[:ASSOCIATED_WITH]->(go:GO)
RETURN
  g.symbol AS Gene,
  p.sid AS Protein,
  go.name AS `Biological Process`
ORDER BY Gene
```

---

## 6. Genes and Proteins Linked to a Phenotype

Starting from an EFO phenotype (e.g., elevated triglycerides), find measured genes in samples carrying that phenotype.

```cypher
WITH "Elevated triglycerides" AS phenotypeName
MATCH (ph:EFO {name: phenotypeName})<-[:HAS_PHENOTYPE]-(s:Sample)-[:HAS_EXPERIMENT]->(e:Experiment)-[hv:HAS_VALUE]->(g:Gene)
WHERE hv.pValue < 0.05
RETURN
  g.symbol AS Gene,
  hv.logFC AS logFC,
  hv.pValue AS PValue
ORDER BY hv.pValue
```

---

## 7. Diseases Linked to a Given Gene

Starting from a gene of interest, find all diseases it is associated with. Useful for safety / off-target assessment before selecting a therapeutic target.

```cypher
WITH "PIK3CG" AS geneSymbol
MATCH (g:Gene {symbol: geneSymbol})-[:RELATED_TO]-(d:Disease)
RETURN d.name AS Disease
ORDER BY Disease
```

---

## 8. Protein Interaction Neighborhood of a Candidate Gene

Starting from a gene, traverse to its protein and explore the STRING interaction network one hop out.

```cypher
WITH "PIK3CG" AS targetGeneSymbol
MATCH
  (g:Gene {symbol: targetGeneSymbol})-[:CODES]->(p:Protein)-[i:INTERACTS_WITH]-(neighbor:Protein)<-[:CODES]-(ng:Gene)
RETURN
  g.symbol AS TargetGene,
  ng.symbol AS NeighborGene,
  neighbor.sid AS NeighborProtein,
  i.score AS InteractionScore
ORDER BY i.score DESC
```

---

## 9. PPI Network of Overexpressed Genes (1–2 Hops)

From overexpressed genes measured in an RNA-seq experiment, expand through the protein-protein interaction network up to 2 hops to find potential co-targets.

```cypher
WITH
  "PIK3CG" AS geneSymbol,
  0 AS logFCThreshold
MATCH
  path=(:Comparison)-[fd1:FOUND_DIFFERENTIAL]->(gene:Gene {symbol: geneSymbol})-[:CODES]->(p:Protein)-[i:INTERACTS_WITH*1..2]-(neighbor:Protein)<-[:CODES]-(neighbourGene:Gene)<-[fd2:FOUND_DIFFERENTIAL]-(:Comparison)
WHERE
  fd1.logFC > logFCThreshold AND fd2.logFC > logFCThreshold
RETURN
  gene.symbol AS TargetGene,
  neighbourGene.symbol AS NeighborGene,
  neighbor.sid AS NeighborProtein,
  length(path) AS Distance
ORDER BY Distance
```

---

## 10. Novel Drug Target Candidates via Shared GO Terms

Find genes that share GO biological process terms with known disease-associated genes but are not yet linked to the disease. Scores candidates by the number of shared pathways.

```cypher
WITH
  "Type 2 Diabetes" AS diseaseName,
  1 AS minSharedPathways
MATCH
  (disease:Disease {name: diseaseName})<-[:RELATED_TO]-(known:Gene)-[:CODES]->(kp:Protein)-[:ASSOCIATED_WITH]->(go:GO),
  (go)<-[:ASSOCIATED_WITH]-(cp:Protein)<-[:CODES]-(candidate:Gene)
WHERE
  NOT (candidate)-[:RELATED_TO]->(disease)
  AND candidate <> known
WITH
  candidate, disease, minSharedPathways,
  count(DISTINCT go) AS sharedPathways,
  collect(DISTINCT go.name) AS pathways
WHERE sharedPathways >= minSharedPathways
RETURN
  candidate.symbol AS `Novel Candidate`,
  candidate.name AS `Candidate Name`,
  sharedPathways AS `Shared Pathway Count`,
  pathways AS `Shared Pathways`
ORDER BY `Shared Pathway Count` DESC
LIMIT 10
```

---

## 11. Co-Expressed Genes Across Experiments

Find genes that are co-expressed (same regulation direction, same significance) with known disease-associated genes across multiple experiments. Surfaces candidates functionally related to disease processes.

```cypher
WITH
  0.05 AS pValueThreshold,
  2 AS minCoExpressionCount
MATCH (disease:Disease)<-[:RELATED_TO]-(known:Gene)<-[hv1:HAS_VALUE]-(experiment:Experiment)-[hv2:HAS_VALUE]->(candidate:Gene)
WHERE
  NOT (candidate)-[:RELATED_TO]->(disease)
  AND hv1.regulated = hv2.regulated
  AND hv1.pValue < pValueThreshold AND hv2.pValue < pValueThreshold
WITH
  candidate,
  disease,
  count(DISTINCT experiment) AS coExpressionCount
WHERE coExpressionCount >= minCoExpressionCount
RETURN
  candidate.symbol AS NovelCandidate,
  disease.name AS Disease,
  coExpressionCount AS TimesCoExpressed
ORDER BY coExpressionCount DESC
```

---

## 12. Cross-Omics Pathway Enrichment

Find pathways enriched by genes/proteins differentially expressed at both transcriptomic and proteomic levels. Returns pathways with the strongest multi-layer support.

```cypher
WITH 2 AS geneCount
MATCH (gene:Gene)<-[:FOUND_DIFFERENTIAL]-(:Comparison)
MATCH (gene)-[:CODES]->(protein:Protein)-[:ASSOCIATED_WITH]->(go:GO)-[:IS_PART_OF]->(pathway:Pathway)
WITH
  pathway,
  go,
  count(DISTINCT gene) AS GeneCount,
  collect(DISTINCT gene.symbol) AS Genes
WHERE GeneCount >= geneCount
RETURN
  pathway.name AS Pathway,
  pathway.source AS Source,
  go.name AS GOTerm,
  GeneCount AS GenesInPathway,
  Genes
ORDER BY GeneCount DESC
```
