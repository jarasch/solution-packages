# Query Patterns

This section explains when to use each of the 15 query templates in `resources/query-templates.md`, including performance guidance and FAERS-specific interpretation notes.

---

## Query Selection Guide

| Query | Best used when | Starting point | Result type |
|-------|---------------|---------------|-------------|
| 1. Consumer-reported drugs | Identifying drugs with high consumer visibility | Reporter occupation | Drug + count |
| 2. Most side effects (primary) | Global drug safety ranking | All drugs | Drug + reaction list |
| 3. Most side effects (primary + secondary) | Broader exposure ranking | All drugs | Drug + reaction list |
| 4. Primary + secondary reactions for one drug | Detailed drug profile | Named drug | Two reaction lists |
| 5. Most common reactions for one drug | Finding top signals for a drug | Named drug | Reaction + count |
| 6. Reactions across all drugs | Global reaction heatmap | All drugs | Drug + reaction + count |
| 7. Drug combinations with most reactions | Interaction signal detection | All cases | Drug pair + reactions |
| 8. Age group with most side effects | Demographic vulnerability | Age group labels | Count by group |
| 9. Age group + sex breakdown | Fine-grained demographic profiling | Age + sex labels | Count by group + sex |
| 10. Drugs associated with an adverse event | Reverse lookup from symptom | Named reaction | Drug + count |
| 11. Global reaction-to-drug map | Building a reaction portfolio | All drugs | Reaction + drug list |
| 12. Reactions by reporter type | Reporter-stratified signal review | Reporter occupation | Reaction + count |
| 13. Reactions by outcome | Severity-linked reaction analysis | Outcome code | Reaction + count |
| 14. Reactions reported by a manufacturer | Manufacturer pharmacovigilance | Manufacturer name | Reaction + count |
| 15. Drugs reported by a manufacturer | Manufacturer drug portfolio | Manufacturer name | Drug + count |

---

## Excluding `DRUG_NOT_ADMINISTERED`

Query 1 uses the relationship negation pattern `[:!DRUG_NOT_ADMINISTERED]` to exclude drugs that were listed but not given. This is essential for consumer-reported analysis: a drug marked as not administered should not count toward its adverse event burden. Always apply this filter in any query that traverses from `Case` to `DrugCase` to `Drug` when the intent is to measure drug exposure.

```cypher
// Correct — excludes not-administered drugs
MATCH (:Case {reporterOccupation:'Consumer'})-[:!DRUG_NOT_ADMINISTERED]->(:DrugCase)-[:CONCERNS_DRUG]->(d:Drug)

// Incorrect — includes drugs that were never given
MATCH (:Case {reporterOccupation:'Consumer'})-->(:DrugCase)-[:CONCERNS_DRUG]->(d:Drug)
```

---

## Secondary Label Queries (Templates 8–9)

Templates 8 and 9 use `UNWIND` to iterate over age group and sex label strings, then check `ageGroup IN labels(c)` for each case. This is the idiomatic way to query secondary labels in Neo4j when the label set is known at query time. For single-label filtering, use label syntax directly:

```cypher
// Filter to elderly female patients only
MATCH (c:Case:Elderly:Female)-[:HAS_REACTION]->(r:MedDraTerm)
RETURN r.name, count(r)
```

---

## Drug Combination Analysis (Template 7)

Template 7 uses a two-relationship MATCH to find cases where a drug appears as both primary suspect and as a concomitant or secondary suspect drug. The result is a drug pair with reaction list. The query uses `count(DISTINCT r.name)` rather than `count(r)` to avoid counting the same reaction multiple times when a case has multiple reaction entries.

Note: this query finds drug-reaction co-occurrence, not pharmacological interaction. Use `INTERACTING_DRUG` relationships to cross-reference whether the co-occurring drug pair has a known mechanism.

---

## Performance Notes

- Templates 2–3 scan all `Drug` → `DrugCase` → `Case` paths. On datasets with millions of FAERS reports, add a `LIMIT` for interactive use and pre-aggregate results as derived graph properties for dashboards.
- Templates 8–9 use label existence checks on `Case` nodes. Secondary labels improve this from a full scan to a label index lookup when filtering on a single label.
- Template 7 (drug combinations) is the most expensive pattern in this set. Apply a minimum `numberOfReactions` threshold in WHERE to prune low-signal pairs before returning.
- An index on `Case.reporterOccupation` and `Drug.name` significantly accelerates templates 1, 5, 12, and 14–15.
