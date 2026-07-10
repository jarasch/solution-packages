Insurance claims fraud is a coordinated or opportunistic pattern where claimants, medical professionals, and vehicles recur across claims in combinations that legitimate business rarely produces — staged accidents, exaggerated injuries, inflated losses, and organised crash-for-cash rings.

Use this skill for graph-based claims fraud investigation and operational query design in insurance contexts (motor and injury claims especially).

Core objective:

```text
Claimant -> Claim <- Vehicle / MedicalProfessional <- other Claims <- other Claimants
```

Fraud surfaces as shared intermediaries: the same vehicle in multiple claims, the same doctor behind many high-value claims, or clusters of claimants connected through both.

Treat all outputs as investigative leads, not direct proof of fraud. Repeat claims, busy providers, and shared vehicles all have legitimate explanations; the graph ranks where to look first.
