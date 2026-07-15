# Overview: Drug Safety & Pharmacovigilance

## What Is FAERS?

The FDA Adverse Event Reporting System (FAERS) is a public database containing millions of adverse event reports submitted to the FDA by healthcare professionals, consumers, and manufacturers. Each report describes a patient encounter involving one or more drugs and one or more adverse reactions, along with demographic information, clinical outcomes, and reporting details.

FAERS is the primary surveillance tool for post-market drug safety monitoring in the United States. Pharmaceutical companies are legally required to submit reports of adverse events they become aware of. Healthcare professionals and consumers can submit voluntarily. The resulting dataset is highly heterogeneous: a single case can involve multiple drugs in different roles (primary suspect, secondary suspect, concomitant), multiple adverse reactions, a clinical outcome, and reporter attribution.

## The European Equivalent: EudraVigilance

In the European Union, the equivalent system is **EudraVigilance**, operated by the European Medicines Agency (EMA). EudraVigilance collects and manages reports of suspected adverse reactions to medicines authorised or being studied in clinical trials in the European Economic Area (EEA). Like FAERS, it receives submissions from marketing authorisation holders (manufacturers), national competent authorities (NCAs) of EU member states, and healthcare professionals.

EudraVigilance uses the **ICH E2B standard** for electronic transmission of Individual Case Safety Reports (ICSRs), the same international standard that underpins FAERS electronic submissions. Adverse reactions are coded using MedDRA, making cross-system comparisons structurally feasible. The publicly accessible portion is the [European database of suspected adverse drug reaction reports](https://www.adrreports.eu), which provides aggregated line listings by drug and reaction.

Key structural differences from FAERS relevant to graph modeling:
- EudraVigilance distinguishes between **spontaneous reports** (post-market) and **clinical trial ICSRs** as separate report types
- Reports include a mandatory **seriousness assessment** at submission time (serious / non-serious), providing an additional signal-prioritisation dimension
- The **EVDAS** (EudraVigilance Data Analysis System) provides statistical disproportionality measures (IC, EBGM) natively, whereas FAERS analysis typically requires external computation of ROR/PRR

The graph model in this package is based on the FAERS data structure and uses FDA-sourced demo data. The same Neo4j model can be adapted to EudraVigilance data with minor field mapping changes — the node types, relationship types, and query patterns are directly transferable.

## Why Graphs Beat Relational Systems for Adverse Event Data

A relational approach to FAERS requires multiple tables — cases, drugs, reactions, outcomes, manufacturers — and complex joins to answer even simple questions like "what are the most common adverse events for Ibuprofen?" As analysis becomes more sophisticated (drug combination analysis, reporter-stratified signal detection, demographic risk profiling), the joins multiply and query performance degrades.

Graph databases eliminate this by representing each entity as a node and each clinical relationship as a typed, traversable edge:

- **Instant traversal**: Drug → DrugCase → Case → MedDraTerm in a single path, no joins
- **Multi-hop pattern matching**: Find all cases where two drugs were co-administered and both appeared as suspects
- **Heterogeneous relationships**: The same `Case` node connects to its outcome, its manufacturer, its reactions, and its drugs — each through a semantically distinct relationship type
- **Secondary label queries**: Age group and sex encoded as `Case` node labels enable demographic filtering in O(1) without a WHERE clause

## The Demo Scenario

The demo dataset models 30 simulated FAERS reports covering 15 common drugs (Ibuprofen, Aspirin, Coumadin, Humira, Glucophage, and others), 20 MedDRA adverse event terms, 6 clinical outcome categories, and 10 manufacturers. Each case includes demographic information, role-annotated drug exposures, reaction terms, and a reporting manufacturer.

Key patterns in the demo:
- Anticoagulant interactions: Coumadin appears with Aspirin, Ibuprofen, and Plavix as co-suspects, linked to thrombocytopenia and drug interaction reactions
- Immunosuppressant safety: Humira with Prednisone in cases involving Stevens-Johnson syndrome and serious skin reactions
- Pediatric and elderly cases with age-appropriate dosing and distinct reaction profiles
- Consumer vs. healthcare professional reporter patterns across the 30 cases

All data is simulated. Do not use it for clinical or regulatory conclusions.
