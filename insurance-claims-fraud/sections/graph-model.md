Use four core node labels:

- `Claimant`
- `Claim`
- `MedicalProfessional`
- `Vehicle`

Use five relationship types:

- `(:Claimant)-[:HAS_CLAIM]->(:Claim)`
- `(:Claim)-[:TREATED_BY]->(:MedicalProfessional)`
- `(:Claimant)-[:OWNS]->(:Vehicle)`
- `(:Vehicle)-[:INVOLVED_IN]->(:Claim)`
- `(:MedicalProfessional)-[:TREATS]->(:Claimant)`

Minimum useful properties:

```text
Claimant.claimantId
Claimant.name
Claim.claimID
Claim.date
Claim.amountClaimed
MedicalProfessional.professionalId
MedicalProfessional.name
Vehicle.VIN
```

Field meanings:

- `Claimant.claimantId`: stable claimant identifier (policyholder/customer key). TODO(review): the source page keys claimants and professionals on `name` only; `claimantId`/`professionalId` were added so the import model has proper keys — replace with the institution's identifiers.
- `Claimant.name`: name of the claimant.
- `Claim.claimID`: unique claim identifier.
- `Claim.date`: claim filing date (stored as zoned datetime).
- `Claim.amountClaimed`: amount of money claimed.
- `MedicalProfessional.name`: name of the treating professional.
- `Vehicle.VIN`: Vehicle Identification Number.

Notes:

- `TREATS` is derivable from `HAS_CLAIM` + `TREATED_BY`; it is kept because the source model includes it and it makes claimant–provider queries one hop shorter. Omit it if you prefer a normalised model.
- Not every real claim involves a vehicle (property claims); in the sample data all claims are motor claims. Make `INVOLVED_IN` optional when adapting to mixed portfolios.
- The baseline model needs no relationship properties.
