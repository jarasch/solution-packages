Competitive intelligence in life sciences means monitoring competitor activity across three interconnected data streams: drug pipelines, patent filings, and scientific publications. Each stream reveals strategic intent at a different point in the innovation timeline — publications signal emerging research directions years before patents appear, patents signal strategic intent before clinical trials start, and clinical trials reveal committed R&D investment.

Use this skill for graph-based competitive intelligence: mapping pharmaceutical pipeline landscapes, identifying patent overlaps, discovering institutional research hotspots, screening acquisition targets, and connecting all three intelligence streams into a unified knowledge graph.

Core structure:

```text
Publication → Gene → Protein ← Patent
                       ↑
                      Drug ← Company → Pipeline
                       ↓
                    Disease ← ClinicalTrial
```

**Why graph excels here:** A single competitor may have dozens of drugs, each targeting multiple proteins, each covered by multiple patents, each supported by dozens of publications. Traditional spreadsheets require manually joining information across disconnected sources. A graph traverses these multi-hop relationships natively — "show me all companies patenting the same protein our lead drug targets, and which publications their inventors co-authored" becomes a single Cypher query.

**Three intelligence layers:**

- **Pipeline intelligence** — what drugs competitors are developing, at what clinical stage, for which diseases, targeting which biological mechanisms. Primary source: ClinicalTrials.gov. Most actionable for business development teams evaluating competitive threats or partnership opportunities.
- **Patent intelligence** — what competitors are claiming in patent filings: genes, targets, mechanisms, indications. Primary sources: USPTO PatentsView, EPO Open Patent Services. Signals strategic intent 2–5 years before clinical programs appear.
- **Publication intelligence** — which institutions and authors publish on specific genes and diseases, and which clinical variants they report. Primary source: PubMed/NCBI E-utilities. Reveals emerging research priorities and key opinion leaders before they become mainstream.

**Unified knowledge graph:** The three layers share `Company`, `Disease`, `Protein`, and `Gene` nodes. A `Patent` cites `Publications`; `Publications` mention `Genes` that `CODES_FOR` `Proteins` that `Drugs` target. This means a single query can traverse from a publication hotspot through to a competitor's active clinical trial.

Treat query results as competitive signals requiring analyst judgment, not as definitive market intelligence.
