# Query Templates — Insurance Claims Fraud

Queries are ordered from simplest to most constrained. All labels, relationship types, and properties match `data-import/graph-spec.json`. No APOC required. `Claim.date` is a `ZONED DATETIME`; `Claim.amountClaimed` is a `FLOAT`.

Thresholds (`numClaims > 1`, `claimCount > 2`, `totalAmount > 15000`) are tuned to the sample data — adjust for real portfolios. The source page uses `claimCount > 1 OR totalAmount > 5000`.

## Repeat Claimants

Claimants with more than one claim — the simplest red flag and the usual triage starting point.

```cypher
MATCH (c:Claimant)-[:HAS_CLAIM]->(cl:Claim)
WITH c, count(cl) AS numClaims, sum(cl.amountClaimed) AS totalClaimed
WHERE numClaims > 1
RETURN c.claimantId AS claimantId, c.name AS claimant, numClaims, totalClaimed
ORDER BY numClaims DESC, totalClaimed DESC;
```

## High-Volume Medical Professionals

Professionals tied to unusually many claims or unusually large claim totals — a signal of exaggerated-injury or complicit-provider fraud.

```cypher
MATCH (m:MedicalProfessional)<-[:TREATED_BY]-(cl:Claim)
WITH m, count(cl) AS claimCount, sum(cl.amountClaimed) AS totalAmount
WHERE claimCount > 2 OR totalAmount > 15000
RETURN m.professionalId AS professionalId, m.name AS professional, claimCount, totalAmount
ORDER BY totalAmount DESC;
```

## Vehicles in Multiple Claims (Crash-for-Cash Signal)

The same vehicle recurring across claims is the classic staged-accident pattern.

```cypher
MATCH (v:Vehicle)-[:INVOLVED_IN]->(cl:Claim)
WITH v, count(cl) AS claimCount, sum(cl.amountClaimed) AS totalAmount,
     collect(cl.claimID) AS claims
WHERE claimCount > 1
RETURN v.VIN AS vin, claimCount, totalAmount, claims
ORDER BY claimCount DESC;
```

## Claims on Vehicles the Claimant Does Not Own

Cross-claimant vehicle use — a claim involving someone else's vehicle links otherwise unrelated claimants and often exposes ring participants.

```cypher
MATCH (c:Claimant)-[:HAS_CLAIM]->(cl:Claim)<-[:INVOLVED_IN]-(v:Vehicle)
WHERE NOT (c)-[:OWNS]->(v)
RETURN c.claimantId AS claimantId, c.name AS claimant,
       cl.claimID AS claimID, cl.amountClaimed AS amountClaimed, v.VIN AS vin
ORDER BY cl.amountClaimed DESC;
```

## Shared Doctor + Shared Vehicle Ring

The most constrained pattern: pairs of claimants whose separate claims share both the same medical professional and the same vehicle. Legitimate coincidence of both is rare.

```cypher
MATCH (c1:Claimant)-[:HAS_CLAIM]->(cl1:Claim)-[:TREATED_BY]->(m:MedicalProfessional)
        <-[:TREATED_BY]-(cl2:Claim)<-[:HAS_CLAIM]-(c2:Claimant)
WHERE c1.claimantId < c2.claimantId
MATCH (v:Vehicle)-[:INVOLVED_IN]->(cl1), (v)-[:INVOLVED_IN]->(cl2)
RETURN c1.name AS claimantA, c2.name AS claimantB,
       m.name AS sharedProfessional, v.VIN AS sharedVehicle,
       cl1.claimID AS claimA, cl2.claimID AS claimB
ORDER BY sharedVehicle, claimA;
```

## Ring Subgraph View

Path-returning variant for visual investigation of a flagged vehicle in Browser/Bloom.

```cypher
MATCH path = (c:Claimant)-[:HAS_CLAIM]->(cl:Claim)<-[:INVOLVED_IN]-(v:Vehicle)
WHERE v.VIN = $vin  // e.g. "VIN-10001"
RETURN path;
```
