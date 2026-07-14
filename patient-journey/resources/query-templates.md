## Patient's Prescribed Drugs

Get every drug prescribed to a patient across their entire journey.

```cypher
MATCH (p:Patient {id: 'fd65a941-3fa1-337f-28e2-6c9d3922c1af'})-[:HAS_ENCOUNTER]->(:Encounter)-[:PRESCRIBED]->(d:Drug)
RETURN p.name AS Name, collect(DISTINCT d.name) AS `Prescribed Drugs`;
```

## Patient's Diagnosed Conditions

Retrieve all conditions a patient has been diagnosed with during their healthcare journey.

```cypher
MATCH (p:Patient {id: 'fd65a941-3fa1-337f-28e2-6c9d3922c1af'})-[:HAS_ENCOUNTER]->(:Encounter)-[:DIAGNOSED]->(c:Condition)
RETURN p.name AS Name, collect(DISTINCT c.description) AS Conditions;
```

## Comorbidities of Other Patients with the Same Condition

Given a patient's conditions, find the comorbidities of other patients who share the same condition. Useful for proactive investigation and treatment targeting.

```cypher
MATCH
    (p:Patient {id: 'fd65a941-3fa1-337f-28e2-6c9d3922c1af'})-[:HAS_ENCOUNTER]->(:Encounter)-[:DIAGNOSED]->(c:Condition),
    (c)<-[:DIAGNOSED]-(:Encounter)<-[:HAS_ENCOUNTER]-(other:Patient)-[:HAS_ENCOUNTER]->(:Encounter)-[:DIAGNOSED]->(c2:Condition)
WHERE c <> c2
RETURN c2.code AS Code, c2.description AS Description, count(DISTINCT other) AS PatientCount
ORDER BY PatientCount DESC;
```

## Comorbidities Associated with a Condition

Get all conditions that co-occur with a specific condition across the patient population. Ordered by frequency — useful for clinical decision support to identify the most common co-occurring conditions.

```cypher
MATCH (c1:Condition {code: '59621000'})<-[:DIAGNOSED]-(:Encounter)-[:DIAGNOSED]->(c2:Condition)
WHERE c1 <> c2
RETURN c2.code AS Code, c2.description AS Description, count(*) AS Occurrences
ORDER BY Occurrences DESC;
```

## Provider Workload — Patients Seen and Encounter Count

Identify which patients a provider has seen and how often. Useful for resource allocation and care-coordination analysis.

```cypher
MATCH (p:Provider {id: 'e2edaa6b-9fea-3a37-8581-df6a8b8f64f5'})<-[:ATTENDED_BY]-(:Encounter)<-[:HAS_ENCOUNTER]-(pt:Patient)
RETURN pt.id AS PatientId, pt.name AS `Patient Name`, count(*) AS Encounters
ORDER BY Encounters DESC;
```
