Use eight core node labels:

- `Patient` — a unique individual receiving healthcare services.
- `Encounter` — a specific interaction between a patient and the healthcare system (hospital visit, outpatient appointment, emergency visit).
- `Observation` — a clinical measurement or finding recorded during an encounter (vital signs, lab results).
- `Condition` — a medical diagnosis or health condition identified during an encounter.
- `Drug` — a medication prescribed during an encounter; uniquely identified by code.
- `Provider` — a healthcare professional involved in the patient's care.
- `Speciality` — a medical speciality associated with a provider (e.g. Cardiology, General Practice).
- `Organisation` — a healthcare institution or facility that a `Provider` is affiliated with.

Use eight core relationship types:

- `(:Patient)-[:HAS_ENCOUNTER]->(:Encounter)` — links a patient to each of their encounters.
- `(:Encounter)-[:NEXT]->(:Encounter)` — connects sequential encounters in a patient's journey (chronological order).
- `(:Encounter)-[:HAS_OBSERVATION]->(:Observation)` — links an encounter to its recorded measurements.
- `(:Encounter)-[:DIAGNOSED]->(:Condition)` — links an encounter to conditions identified during it.
- `(:Encounter)-[:PRESCRIBED]->(:Drug)` — links an encounter to medications prescribed during it.
- `(:Encounter)-[:ATTENDED_BY]->(:Provider)` — links an encounter to the attending provider.
- `(:Provider)-[:HAS_SPECIALITY]->(:Speciality)` — links a provider to their medical speciality.
- `(:Provider)-[:BELONGS_TO]->(:Organisation)` — links a provider to their affiliated organisation.

Minimum useful properties:

```text
Patient.id              unique patient identifier
Patient.name            full name
Patient.birthDate       date of birth

Encounter.id            unique encounter identifier
Encounter.date          encounter date
Encounter.type          class (wellness, outpatient, inpatient, emergency, ambulatory)

Observation.id          unique observation identifier
Observation.code        LOINC code (e.g. 8480-6 = Systolic BP)
Observation.description human-readable measurement name
Observation.value       recorded value
Observation.units       unit of measure (e.g. mm[Hg], kg)

Condition.code          SNOMED CT code (e.g. 59621000 = Hypertension)
Condition.description   human-readable condition name

Drug.code               RxNorm code
Drug.name               medication name

Provider.id             unique provider identifier
Provider.name           provider full name

Speciality.name         speciality name (shared node — not per-provider-instance)

Organisation.id         unique organisation identifier
Organisation.name       facility name
Organisation.address    facility address
```

`Condition` and `Drug` nodes are shared: multiple patients can be linked to the same `Condition` or `Drug` node via different `Encounter` relationships. This shared structure enables comorbidity and population-level queries.
