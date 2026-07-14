When helping users adapt this model to their own data:

1. Map source schema to `Patient`, `Encounter`, `Observation`, `Condition`, `Drug`, `Provider`, `Speciality`, `Organisation` and their relationships.
2. Confirm identifier fields: `Patient.id` must be globally unique; `Encounter.id` must be unique per encounter; `Condition.code` and `Drug.code` are shared identifiers — verify they use standardised coding systems (SNOMED CT, RxNorm, LOINC).
3. Build the `NEXT` chain by ordering each patient's encounters by date and linking consecutive ones. Verify ordering before import.
4. Check date and value data types — `Encounter.date` should be `DATE`, `Observation.value` may be numeric or string depending on measurement type.
5. Start with a single patient, run all five query templates, and validate results before loading the full population.
6. Return Cypher plus a short clinical interpretation of what the pattern surfaces.

Common source systems and their mapping:

- **FHIR R4**: `Patient` resource → `Patient` node; `Encounter` resource → `Encounter` node; `Observation` resource → `Observation` node; `Condition` resource → `Condition` node (`code.coding[0].code` = SNOMED); `MedicationRequest` resource → `Drug` node + `PRESCRIBED` relationship.
- **OMOP CDM**: `person` → `Patient`; `visit_occurrence` → `Encounter`; `condition_occurrence` → `Condition` + `DIAGNOSED`; `drug_exposure` → `Drug` + `PRESCRIBED`; `measurement` → `Observation`.
- **Synthea CSV export**: `patients.csv` → `Patient`; `encounters.csv` → `Encounter`; `conditions.csv` → `Condition`; `medications.csv` → `Drug`; `observations.csv` → `Observation`; `providers.csv` → `Provider`; `organizations.csv` → `Organisation`.

Recommended constraints:

```cypher
CREATE CONSTRAINT patient_id_unique IF NOT EXISTS
FOR (p:Patient)
REQUIRE p.id IS UNIQUE;

CREATE CONSTRAINT encounter_id_unique IF NOT EXISTS
FOR (e:Encounter)
REQUIRE e.id IS UNIQUE;

CREATE CONSTRAINT condition_code_key IF NOT EXISTS
FOR (c:Condition)
REQUIRE c.code IS UNIQUE;

CREATE CONSTRAINT drug_code_key IF NOT EXISTS
FOR (d:Drug)
REQUIRE d.code IS UNIQUE;

CREATE CONSTRAINT provider_id_unique IF NOT EXISTS
FOR (p:Provider)
REQUIRE p.id IS UNIQUE;

CREATE CONSTRAINT organisation_id_unique IF NOT EXISTS
FOR (o:Organisation)
REQUIRE o.id IS UNIQUE;
```
