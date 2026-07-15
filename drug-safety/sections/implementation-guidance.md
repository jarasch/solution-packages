# Implementation Guidance

## Data Sources

### FAERS Public Data

The FDA releases FAERS quarterly data extracts as ASCII files at:
[https://www.fda.gov/drugs/surveillance/questions-and-answers-fdas-adverse-event-reporting-system-faers](https://www.fda.gov/drugs/surveillance/questions-and-answers-fdas-adverse-event-reporting-system-faers)

Each quarterly download includes the following files:

| FAERS File | Maps to |
|-----------|--------|
| `DEMO` (demographics) | `Case` nodes |
| `DRUG` (drug information) | `DrugCase` nodes + `CONCERNS_DRUG` relationships |
| `REAC` (reactions) | `MedDraTerm` nodes + `HAS_REACTION` relationships |
| `OUTC` (outcomes) | `Outcome` nodes + `HAS_OUTCOME` relationships |
| `RPSR` (report sources) | Enriches `Case` source information |
| `INDI` (indications) | `INDICATION_FOR_USE` relationships |

The FAERS quarterly download does not include a manufacturers table. Manufacturer names appear on the `DEMO` file as free-text strings. Normalize and deduplicate them before loading as `Manufacturer` nodes.

### MedDRA Terminology

MedDRA (Medical Dictionary for Regulatory Activities) is a licensed terminology. To use real MedDRA term names in production, obtain a MedDRA license at [https://www.meddra.org](https://www.meddra.org). The demo dataset uses a subset of real MedDRA Preferred Terms (PTs) from the publicly described FAERS reaction data.

### Drug Name Normalization

FAERS drug names are free-text and frequently inconsistent (brand name, generic name, abbreviated, misspelled). Before loading `Drug` nodes:
1. Normalize case (`UPPER()` or a reference drug dictionary)
2. Map trade names to active ingredients using a reference like the [FDA NDC Database](https://www.fda.gov/drugs/drug-approvals-and-databases/national-drug-code-directory)
3. Set `isValidatedTradeNameUsed = true` for validated trade name matches

---

## CSV Mapping Steps

### 1. `cases.csv` from FAERS `DEMO`

Key mapping from FAERS `DEMO` columns:

| FAERS Field | CSV Field | Notes |
|------------|----------|-------|
| `primaryid` | `caseId` | Main case identifier |
| `caseversion` | `caseVersion` | Version number of the report |
| `sex` | `sex` | M/F |
| `age` | `ageInYears` | Convert using `age_cod` units |
| `wt` | `weight` | Convert using `wt_cod` units |
| `reporter_country` | `reporterCountry` | ISO country code |
| `occp_cod` | `reporterOccupation` | HP=Healthcare Professional, CN=Consumer, etc. |
| `outc_cod` | `outcomeCode` | FK to `outcomes.csv` |
| `mfr_sndr` | `manufacturerName` | Normalize to `manufacturers.csv` |

Derive secondary labels (`Adult`, `Elderly`, etc.) during Cypher import based on `ageInYears` value — this cannot be expressed as a CSV foreign key.

### 2. `drug_cases.csv` from FAERS `DRUG`

| FAERS Field | CSV Field | Notes |
|------------|----------|-------|
| `primaryid` | `primaryId` | FK to `cases.csv.caseId` |
| `drug_seq` | `drugSeq` | Sequence number within case |
| `drugname` | `name` | Drug name (normalize first) |
| `route` | `routeOfAdministration` | |
| `dose_amt` | `doseAmount` | |
| `dose_unit` | `doseUnit` | |
| `dose_freq` | `doseFrequency` | |
| `dose_form` | `doseForm` | |
| `role_cod` | — | PS=Primary Suspect, SS=Secondary Suspect, C=Concomitant, X=Not Administered — determines relationship type |

The `role_cod` field determines which relationship type to create between `Case` and `DrugCase`. Post-process with separate Cypher statements per role.

### 3. Loading Secondary Labels

After loading `Case` nodes from `cases.csv`, apply secondary labels in a separate Cypher pass:

```cypher
MATCH (c:Case)
CALL {
  WITH c
  CALL apoc.create.addLabels(c,
    CASE
      WHEN c.ageInYears < 2                    THEN ['Infant']
      WHEN c.ageInYears >= 2  AND c.ageInYears < 12  THEN ['Child']
      WHEN c.ageInYears >= 12 AND c.ageInYears < 18  THEN ['Adolescent']
      WHEN c.ageInYears >= 18 AND c.ageInYears < 65  THEN ['Adult']
      ELSE ['Elderly']
    END +
    CASE c.sex WHEN 'M' THEN ['Male'] WHEN 'F' THEN ['Female'] ELSE [] END
  ) YIELD node RETURN node
} IN TRANSACTIONS OF 10000 ROWS
```

---

## Recommended Constraints and Indexes

```cypher
CREATE CONSTRAINT caseId_Case_key IF NOT EXISTS FOR (n:Case) REQUIRE n.caseId IS NODE KEY;
CREATE CONSTRAINT code_Outcome_key IF NOT EXISTS FOR (n:Outcome) REQUIRE n.code IS NODE KEY;
CREATE CONSTRAINT name_Manufacturer_key IF NOT EXISTS FOR (n:Manufacturer) REQUIRE n.name IS NODE KEY;
CREATE CONSTRAINT name_Drug_key IF NOT EXISTS FOR (n:Drug) REQUIRE n.name IS NODE KEY;
CREATE CONSTRAINT name_MedDraTerm_key IF NOT EXISTS FOR (n:MedDraTerm) REQUIRE n.name IS NODE KEY;
CREATE CONSTRAINT primaryId_drugSeq_DrugCase_key IF NOT EXISTS FOR (n:DrugCase) REQUIRE (n.primaryId, n.drugSeq) IS NODE KEY;

CREATE INDEX case_reporter IF NOT EXISTS FOR (c:Case) ON (c.reporterOccupation);
CREATE INDEX case_country IF NOT EXISTS FOR (c:Case) ON (c.reporterCountry);
CREATE INDEX drug_active IF NOT EXISTS FOR (d:Drug) ON (d.activeIngredient);
```

---

## Production Scale Considerations

FAERS contains over 20 million case reports as of 2024. At this scale:
- Load data in quarterly batches; do not attempt a full historical load in a single transaction
- Use `CALL apoc.periodic.iterate` for relationship creation in batches of 50,000–100,000
- The `DrugCase` → `Drug` `CONCERNS_DRUG` relationship is the highest-volume relationship in the model — index `Drug.name` before loading
- `MedDraTerm` nodes may number only ~25,000 unique terms; load them once and reuse across all case loads
- Consider partitioning `Case` nodes by year if your queries are primarily time-bounded
