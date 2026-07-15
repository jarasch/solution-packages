## 1. Company Therapeutic Focus

What diseases does a company have in their pipeline? The base-level query for understanding a company's strategic focus areas.

```cypher
WITH 'Pfizer Inc.' AS companyName
MATCH (company:Company {name: companyName})-[:IN_PIPELINE]->(drug:Drug)-[:TREATS]->(disease:Disease)
RETURN company.name AS Company, collect(DISTINCT disease.name) AS Diseases;
```

## 2. Competitive Landscape for a Target

Who else is targeting a specific protein? What clinical phase are they in? Reveals direct competition and validates or invalidates a target based on competitor activity.

```cypher
WITH 'BACE1' AS targetName
MATCH
    (drug:Drug)-[:TARGETS]->(target:Protein {name: targetName}),
    (drug)<-[:IN_PIPELINE]-(company:Company),
    (drug)-[:INVESTIGATED_IN]->(trial:ClinicalTrial)-[:HAS_PHASE]->(phase:Phase),
    (drug)-[:TREATS]->(disease:Disease)
RETURN
    company.name AS Company,
    drug.name AS Drug,
    drug.mechanism AS Mechanism,
    phase.name AS CurrentPhase,
    trial.status AS TrialStatus,
    disease.name AS Disease,
    trial.nct_id AS ClinicalTrialID
ORDER BY phase.number DESC;
```

## 3. Disease Pipeline Intensity

How crowded is a specific disease space? Who are the major players and how advanced are they? Useful for market-entry and competitive-intensity assessment.

```cypher
WITH "Alzheimer's Disease" AS targetDisease
MATCH
    (:Disease {name: targetDisease})<-[:TREATS]-(drug:Drug),
    (drug)<-[:IN_PIPELINE]-(company:Company),
    (drug)-[:INVESTIGATED_IN]->(:ClinicalTrial)-[:HAS_PHASE]->(phase:Phase)
WITH
    company,
    count(DISTINCT drug) AS PipelineAssets,
    collect(DISTINCT phase.name) AS Phases,
    max(phase.number) AS HighestPhase
MATCH (phase:Phase {number: HighestPhase})
RETURN
    company.name AS Company,
    PipelineAssets,
    Phases AS DevelopmentPhases,
    phase.name AS MostAdvancedPhase
ORDER BY HighestPhase DESC, PipelineAssets DESC;
```

## 4. Failed Programs Analysis

What programs were discontinued, and why? Learning from competitor failures avoids repeating costly mistakes and may surface opportunities where the mechanism was sound but execution failed.

```cypher
WITH 'Discontinued' AS phaseName
MATCH
    (trial:ClinicalTrial)-[:HAS_PHASE]->(phase:Phase {name: phaseName}),
    (drug:Drug)-[:INVESTIGATED_IN]->(trial),
    (drug)-[:TARGETS]->(target:Protein),
    (drug)-[:TREATS]->(disease:Disease),
    (drug)<-[:IN_PIPELINE]-(company:Company)
RETURN
    company.name AS Company,
    drug.name AS FailedDrug,
    target.name AS Target,
    drug.mechanism AS Mechanism,
    disease.name AS Disease,
    trial.termination_reason AS ReasonForFailure,
    trial.start_date AS TrialStart
ORDER BY trial.start_date DESC;
```

## 5. Acquisition Target Analysis

Which small-cap biotechs have promising early-stage assets? Identifies potential acquisition targets with innovative approaches before they become expensive.

```cypher
MATCH (company:Company)
WHERE toInteger(company.market_cap) < 5000000000
MATCH
    (company)-[:IN_PIPELINE]->(drug:Drug),
    (drug)-[:INVESTIGATED_IN]->(trial:ClinicalTrial)-[:HAS_PHASE]->(phase:Phase),
    (drug)-[:TREATS]->(disease:Disease),
    (drug)-[:TARGETS]->(target:Protein)
WHERE 1 <= phase.number <= 2
RETURN
    company.name AS PotentialTarget,
    toInteger(company.market_cap) / 1000000 AS MarketCapMillions,
    company.focus AS Focus,
    count(DISTINCT drug) AS PipelineSize,
    collect(DISTINCT drug.name) AS Drugs,
    collect(DISTINCT target.name) AS Targets,
    collect(DISTINCT disease.name) AS Diseases,
    max(phase.number) AS HighestPhase
ORDER BY MarketCapMillions ASC, PipelineSize DESC;
```

## 6. Patent Competitive Overlap

Which company pairs have patents on the same biological target for the same disease? Indicates direct IP competition, potential patent disputes, or areas where differentiation is needed.

```cypher
MATCH
    (p1:Patent)-[:HAS_OWNER]->(c1:Company),
    (p1)-[:TARGETS]->(target:Protein),
    (p1)-[:TREATS]->(disease:Disease),
    (p2:Patent)-[:HAS_OWNER]->(c2:Company),
    (p2)-[:TARGETS]->(target),
    (p2)-[:TREATS]->(disease)
WHERE c1.name < c2.name
RETURN
    c1.name AS Company1,
    c2.name AS Company2,
    target.name AS SharedTarget,
    disease.name AS SharedDisease,
    count(*) AS OverlapScore
ORDER BY OverlapScore DESC;
```

## 7. Institutional Publication Hotspots

Which institutions are publishing most on a specific target and disease? Identifies leading research centres for potential collaborations and monitors competitor research activity.

```cypher
WITH
    'TREM2' AS targetGene,
    "Alzheimer's Disease" AS targetDisease
MATCH
    (pub:Publication)-[:MENTIONS]->(gene:Gene {symbol: targetGene}),
    (pub)-[:MENTIONS]->(disease:Disease {name: targetDisease}),
    (pub)-[:HAS_AUTHOR]->(author:Author)-[:AFFILIATED_WITH]->(inst:Institution)
RETURN
    inst.name AS Institution,
    inst.type AS Type,
    count(DISTINCT pub) AS Publications,
    collect(DISTINCT author.name) AS Researchers,
    avg(pub.citations) AS AvgCitations
ORDER BY Publications DESC, AvgCitations DESC;
```

## 8. Unified Intelligence Path

Companies where drug pipeline, patent filing, and publication evidence all converge on the same protein. The most powerful cross-domain query — surfaces targets with the highest validated competitive activity across all three intelligence streams.

```cypher
MATCH
    (company:Company)-[:IN_PIPELINE]->(drug:Drug)-[:TARGETS]->(protein:Protein),
    (drug)-[:INVESTIGATED_IN]->(:ClinicalTrial)-[:HAS_PHASE]->(phase:Phase),
    (patent:Patent)-[:HAS_OWNER]->(company),
    (patent)-[:TARGETS]->(protein),
    (gene:Gene)-[:CODES_FOR]->(protein),
    (pub:Publication)-[:MENTIONS]->(gene)
WHERE phase.number >= 1
RETURN
    company.name AS Company,
    protein.name AS Protein,
    collect(DISTINCT drug.name) AS PipelineDrugs,
    collect(DISTINCT patent.id) AS Patents,
    count(DISTINCT pub) AS SupportingPublications,
    max(phase.number) AS HighestPhase
ORDER BY HighestPhase DESC, SupportingPublications DESC;
```
