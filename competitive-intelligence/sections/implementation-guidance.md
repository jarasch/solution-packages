When adapting this model to real competitive intelligence data:

## Data sourcing

**Pipeline intelligence:**
- ClinicalTrials.gov provides CSV export of trial records at `https://clinicaltrials.gov/search`. Key fields: `NCTId`, `BriefTitle`, `OverallStatus`, `StartDate`, `EnrollmentCount`, `Phase`, `InterventionName`, `Condition`, `SponsorName`. Download filtered by disease area and intervention type.
- Company press releases and investor presentations (10-K filings) disclose internal pipeline stages and market cap.
- Evaluate Pharma, GlobalData, and Citeline are commercial databases with pre-structured pipeline data.

**Patent intelligence:**
- USPTO PatentsView (https://patentsview.org) provides bulk CSV downloads of patents, claims, inventors, and assignees.
- EPO Open Patent Services provides XML feeds for European patents.
- Google Patents and Lens.org provide free structured patent data with gene/protein entity extraction.
- Commercial databases: Derwent Innovation, Orbit Intelligence.

**Publication intelligence:**
- PubMed E-utilities API (`https://eutils.ncbi.nlm.nih.gov`) provides structured XML/JSON for publications, authors, and MeSH terms.
- Europe PMC provides bulk download with full-text and citation data.
- Commercial databases: Web of Science, Scopus.

## Schema mapping steps

1. Map company names consistently across all three sources — the same company may appear as "Pfizer Inc.", "Pfizer", and "PFIZER INC" depending on the source. Normalise to a canonical name before loading.
2. Confirm protein/target identifiers: use UniProt IDs as the stable cross-database identifier; map HGNC gene symbols for the publication layer.
3. Map clinical phases: ClinicalTrials.gov uses "Phase 1", "Phase 2", "Phase 2/Phase 3" (combined) — create a `Phase 2/3` node or map to Phase 2 conservatively.
4. Map trial status: "Recruiting", "Active, not recruiting", "Completed" → `Active`; "Terminated", "Withdrawn" → `Discontinued`.
5. For the unified model: connect `Drug.mechanism` to `Patent.mechanism` where the mechanism name matches, and ensure `Gene.symbol` matches between publications and the gene annotations on proteins.

## Recommended constraints

```cypher
CREATE CONSTRAINT company_name_unique IF NOT EXISTS
FOR (c:Company) REQUIRE c.name IS UNIQUE;

CREATE CONSTRAINT drug_id_unique IF NOT EXISTS
FOR (d:Drug) REQUIRE d.id IS UNIQUE;

CREATE CONSTRAINT trial_nct_id_unique IF NOT EXISTS
FOR (t:ClinicalTrial) REQUIRE t.nct_id IS UNIQUE;

CREATE CONSTRAINT protein_name_unique IF NOT EXISTS
FOR (p:Protein) REQUIRE p.name IS UNIQUE;

CREATE CONSTRAINT disease_name_unique IF NOT EXISTS
FOR (d:Disease) REQUIRE d.name IS UNIQUE;

CREATE CONSTRAINT phase_name_unique IF NOT EXISTS
FOR (p:Phase) REQUIRE p.name IS UNIQUE;

CREATE CONSTRAINT patent_id_unique IF NOT EXISTS
FOR (p:Patent) REQUIRE p.id IS UNIQUE;

CREATE CONSTRAINT publication_pmid_unique IF NOT EXISTS
FOR (p:Publication) REQUIRE p.pmid IS UNIQUE;

CREATE CONSTRAINT gene_symbol_unique IF NOT EXISTS
FOR (g:Gene) REQUIRE g.symbol IS UNIQUE;
```

## TREATS relationship on Drug vs. ClinicalTrial

The demo model stores `(:Drug)-[:TREATS]->(:Disease)` and `(:ClinicalTrial)-[:FOR_DISEASE]->(:Disease)`. In production data a drug may be trialled for multiple diseases across different trials; rely on `ClinicalTrial.FOR_DISEASE` for disease-specific pipeline queries rather than the drug-level `TREATS` relationship, which may reflect the primary indication only.
