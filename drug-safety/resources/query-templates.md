# Drug Safety Query Templates

Proven Cypher queries for FAERS adverse event analysis. All queries run against the demo dataset seeded by `demo-seed.cypher`. Substitute drug names, reaction terms, and outcome codes to explore your own data.

---

## Drug-Focused Queries

### 1. Drugs Reported Most by Consumers

Get all drugs reported by consumers (excluding drugs that were not administered) and return the drug name, active ingredient, and number of times reported. Useful for surfacing which drugs have the highest consumer-reported adverse event counts.

```cypher
MATCH (:Case {reporterOccupation:'Consumer'})-[:!DRUG_NOT_ADMINISTERED]->(:DrugCase)-[:CONCERNS_DRUG]->(d:Drug)
RETURN d.name AS Name, d.activeIngredient AS `Active Ingredient`, count(d) AS `Num times Reported`
ORDER BY `Num times Reported` DESC
```

---

### 2. Drugs with the Most Side Effects (Primary Suspect)

Starting from `Drug` nodes, pull all reactions (`MedDraTerm`) connected via `Case` nodes where the drug is the primary suspect. Returns the drug name, active ingredient, reaction list, and reaction count.

```cypher
MATCH (d:Drug)<--(:DrugCase)<-[:PRIMARY_SUSPECT_DRUG]-(:Case)-[:HAS_REACTION]->(m:MedDraTerm)
WITH d.name AS drugName, d.activeIngredient AS activeIngredient, COLLECT(DISTINCT m.name) AS Reactions
RETURN drugName, activeIngredient, size(Reactions) AS numReactions, Reactions
ORDER BY numReactions DESC
```

---

### 3. Drugs with Most Side Effects (Primary and Secondary Suspect)

Extends the previous query to include secondary suspects, giving a broader picture of which drugs appear most frequently in adverse event reports regardless of their suspected role.

```cypher
MATCH
    (d:Drug)<--(:DrugCase)<-[:PRIMARY_SUSPECT_DRUG|SECONDARY_SUSPECT_DRUG]-(:Case)-[:HAS_REACTION]->(m:MedDraTerm)
WITH d.name AS drugName, d.activeIngredient AS activeIngredient, COLLECT(DISTINCT m.name) AS Reactions
RETURN drugName, activeIngredient, size(Reactions) AS numReactions, Reactions
ORDER BY numReactions DESC
```

---

### 4. Primary and Secondary Reactions for a Specific Drug

For a named drug, separately collect its primary and secondary reactions and return both lists with counts. Useful for understanding the full adverse event profile of a specific compound.

```cypher
WITH "Aspirin" AS searchTerm
OPTIONAL MATCH
    (d:Drug {name:searchTerm})<--(:DrugCase)<-[:PRIMARY_SUSPECT_DRUG]-(:Case)-[:HAS_REACTION]->(m:MedDraTerm)
WITH
    d,
    COLLECT(DISTINCT m.name) AS primaryReactions,
    d.name AS drugName,
    d.activeIngredient AS activeIngredient
OPTIONAL MATCH
    (d)<--(:DrugCase)<-[:SECONDARY_SUSPECT_DRUG]-(:Case)-[:HAS_REACTION]->(m:MedDraTerm)
WITH
    d, primaryReactions,
    COLLECT(DISTINCT m.name) AS secondaryReactions,
    drugName,
    activeIngredient
RETURN
    drugName,
    activeIngredient,
    size(primaryReactions) AS numPrimaryReactions,
    primaryReactions,
    size(secondaryReactions) AS numSecondaryReactions,
    secondaryReactions
```

---

### 5. Most Common Adverse Events for a Given Drug

Taking a particular drug, returns the most frequently occurring adverse reactions in descending order of frequency.

```cypher
WITH "Ibuprofen" AS searchTerm
MATCH
    (d:Drug {name:searchTerm})<--(:DrugCase)<-[:PRIMARY_SUSPECT_DRUG]-(:Case)-[:HAS_REACTION]->(m:MedDraTerm)
RETURN m.name AS reaction, count(m) AS numberOfTimes
ORDER BY numberOfTimes DESC
```

---

### 6. Most Common Adverse Events Across All Drugs

Returns the reaction frequency for every drug in the database, enabling a global signal overview.

```cypher
MATCH (d:Drug)<--(:DrugCase)<-[:PRIMARY_SUSPECT_DRUG]-(:Case)-[:HAS_REACTION]->(m:MedDraTerm)
RETURN d.name, m.name AS reaction, count(m) AS numberOfTimes
ORDER BY numberOfTimes DESC
```

---

### 7. Top Drug Combinations with the Most Reactions

Find drug pairings (primary suspect + concomitant or secondary suspect) that co-occur most frequently with adverse reactions. A high count for a given pair may indicate a clinically significant drug-drug interaction worth investigating.

```cypher
MATCH
    (ssd:DrugCase)<-[:CONCOMITANT_DRUG|SECONDARY_SUSPECT_DRUG]-(c:Case)-[:PRIMARY_SUSPECT_DRUG]->(psd:DrugCase),
    (c)-[:HAS_REACTION]->(r:MedDraTerm)
RETURN ssd.name, psd.name, COLLECT(DISTINCT r.name) AS reactions, count(DISTINCT r.name) AS numberOfReactions
ORDER BY numberOfReactions DESC LIMIT 10
```

---

## Adverse Event-Focused Queries

### 8. Age Group with the Highest Side Effects

Returns total adverse reaction counts grouped by patient age category. Uses secondary labels on `Case` nodes (`Adult`, `Elderly`, `Child`, `Adolescent`, `Neonate`, `Infant`).

```cypher
UNWIND ['Adult', 'Elderly', 'Child', 'Adolescent', 'Neonate', 'Infant'] AS ageGroup
MATCH (c:Case)-[:HAS_REACTION]->(r:MedDraTerm)
WHERE ageGroup IN labels(c)
RETURN DISTINCT ageGroup, count(r)
ORDER BY count(r) DESC
```

---

### 9. Adverse Reactions by Age Group and Sex

Breaks down adverse reaction counts by both age group and sex secondary labels, enabling demographic signal stratification.

```cypher
UNWIND ['Male', 'Female'] AS sex
UNWIND ['Adult', 'Elderly', 'Child', 'Adolescent', 'Neonate', 'Infant'] AS ageGroup
MATCH (c:Case)-[:HAS_REACTION]->(r:MedDraTerm)
WHERE ageGroup IN labels(c) AND sex IN labels(c)
RETURN DISTINCT sex, ageGroup, count(r)
ORDER BY count(r) DESC
```

---

### 10. Drugs Associated with a Specific Adverse Event

Starting from a named adverse event, find the drugs most frequently identified as the primary suspect in cases reporting that reaction.

```cypher
WITH "Nausea" AS adverseEffect
MATCH
    (d:Drug)<--(:DrugCase)<-[:PRIMARY_SUSPECT_DRUG]-(:Case)-[:HAS_REACTION]->(m:MedDraTerm {name: adverseEffect})
WITH m.name AS reaction, d.name AS drugName, count(d) AS numberOfTimes
RETURN reaction, drugName, numberOfTimes
ORDER BY numberOfTimes DESC
```

---

### 11. Global Reaction-to-Drug Association Map

For every reaction in the database, return all drugs associated with it as primary suspects and the count of distinct drugs per reaction. Identifies which reactions are associated with the broadest drug exposure.

```cypher
MATCH (d:Drug)<--(:DrugCase)<-[:PRIMARY_SUSPECT_DRUG]-(:Case)-[:HAS_REACTION]->(m:MedDraTerm)
WITH m.name AS reaction, COLLECT(DISTINCT d.name) AS drugsAssociated
RETURN reaction, size(drugsAssociated) AS numberOfDrugs, drugsAssociated
ORDER BY numberOfDrugs DESC
```

---

### 12. Most Common Adverse Events for a Given Reporter Type

Adverse reactions are reported by manufacturers, healthcare professionals, and consumers. Filtering by reporter type surfaces whether specific reactions are concentrated within a particular reporting population.

```cypher
WITH "Healthcare Professional" AS reporterType
MATCH (c:Case {reporterOccupation: reporterType})-[:HAS_REACTION]->(m:MedDraTerm)
RETURN m.name AS reaction, count(m) AS numberOfTimes
ORDER BY numberOfTimes DESC
```

---

### 13. Most Common Adverse Events for a Given Outcome

The `Outcome` node represents the clinical result of the adverse event (e.g., hospitalization, death). This query returns which reactions are most frequently associated with a specific outcome code.

```cypher
WITH "HO" AS outcomeCode  // "Hospitalization - Initial or Prolonged"
MATCH (o:Outcome {code: outcomeCode})<-[:HAS_OUTCOME]-(:Case)-[:HAS_REACTION]->(m:MedDraTerm)
RETURN m.name AS reaction, count(m) AS numberOfTimes
ORDER BY numberOfTimes DESC
```

---

## Manufacturer-Focused Queries

### 14. Most Common Reactions Reported by a Manufacturer

Returns the adverse reactions most frequently appearing in cases reported by a specific manufacturer. Useful for comparative reporting-pattern analysis across companies.

```cypher
WITH "Sanofi S.A." AS manufacturer
MATCH (m:Manufacturer {name: manufacturer})<-[:REPORTED_BY]-(:Case)-[:HAS_REACTION]->(reaction:MedDraTerm)
RETURN reaction.name AS reaction, count(reaction) AS numberOfTimes
ORDER BY numberOfTimes DESC
```

---

### 15. Most Common Drugs Reported by a Manufacturer

Returns the drugs appearing most frequently as primary suspects in cases reported by a specific manufacturer, enabling manufacturer-level pharmacovigilance review.

```cypher
WITH "Sanofi S.A." AS manufacturer
MATCH
    (m:Manufacturer {name: manufacturer})<-[:REPORTED_BY]-(:Case)-[:PRIMARY_SUSPECT_DRUG]->(:DrugCase)-[:CONCERNS_DRUG]->(drug:Drug)
RETURN drug.name AS drug, drug.activeIngredient AS activeIngredient, count(drug) AS numberOfTimes
ORDER BY numberOfTimes DESC
```
