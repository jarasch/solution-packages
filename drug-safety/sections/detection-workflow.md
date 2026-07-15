# Signal Detection Workflow

Pharmacovigilance signal detection moves from broad population-level surveillance toward increasingly specific case analysis. The following workflow mirrors how a drug safety analyst would progress through FAERS data using the graph.

---

## Stage 1: Global Signal Survey

Start with the entire dataset to identify which drugs, reactions, and combinations have the highest frequency. These are not necessarily causal signals — they are candidates for further investigation.

**Key queries:**
- Which drugs appear most frequently as primary suspects? (Template 2)
- Which reactions are associated with the most distinct drugs? (Template 11)
- Which drug combinations produce the most reactions? (Template 7)

At this stage, flag drugs with unusually high reaction counts or drugs that appear repeatedly in the same cases as known interactors.

---

## Stage 2: Drug-Specific Investigation

For a drug of interest, examine its adverse event profile in detail.

**Key queries:**
- What are the most common reactions for this drug as primary suspect? (Template 5)
- What reactions appear when this drug is primary vs. secondary suspect? (Template 4)
- Are there co-administered drugs with known interactions? (check `INTERACTING_DRUG` network)

Compare the reaction profile against known pharmacology. Pay attention to serious reactions (anaphylaxis, Stevens-Johnson syndrome, hepatotoxicity, acute renal failure) and reactions that appear across both primary and secondary suspect roles.

---

## Stage 3: Demographic Stratification

Determine whether the signal is concentrated in a particular demographic group.

**Key queries:**
- Which age group has the most adverse reactions? (Template 8)
- How does the reaction count break down by age group and sex? (Template 9)

Elevated rates in elderly patients, pediatric patients, or a specific sex can indicate differential metabolism, dose-weight considerations, or under-studied populations. Use secondary label filters (`c:Elderly:Female`, `c:Child`) directly in WHERE clauses or label predicates.

---

## Stage 4: Outcome-Severity Profiling

Identify which reactions and drugs are linked to the most serious clinical outcomes.

**Key queries:**
- What reactions are most common in cases with death (DE) or life-threatening (LT) outcomes? (Template 13)
- What reactions are associated with hospitalization (HO)? (Template 13 with outcomeCode "HO")

A reaction appearing frequently with HO or DE outcomes deserves priority escalation regardless of overall case count.

---

## Stage 5: Reporter and Manufacturer Review

Understand the reporting landscape and identify manufacturer-specific patterns.

**Key queries:**
- What reactions are most common among consumer-reported cases? (Template 12 with "Consumer")
- What drugs are most frequently reported by a specific manufacturer? (Template 15)
- What reactions does a manufacturer most commonly report? (Template 14)

High consumer-reported counts for a drug may indicate a patient population awareness issue. A manufacturer reporting a reaction at a much lower rate than healthcare professionals may indicate under-reporting worth regulatory scrutiny.

---

## Summary: Workflow at a Glance

| Stage | Starting Point | Query Focus |
|-------|---------------|-------------|
| 1. Global survey | All drugs / reactions | Frequency ranking, co-occurrence |
| 2. Drug investigation | Specific drug | Reaction profile, interaction context |
| 3. Demographic stratification | Age/sex labels | Risk concentration by population |
| 4. Outcome severity | Outcome code | Clinical consequence mapping |
| 5. Reporter/manufacturer | Reporter type / Manufacturer | Reporting pattern analysis |
