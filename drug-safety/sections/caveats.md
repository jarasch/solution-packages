# Caveats

## Simulated Data Disclaimer

All case data in `demo-seed.cypher` and the 6 CSV files is synthetic. Drug names, MedDRA terms, and outcome codes are drawn from real public sources (FDA FAERS, MedDRA terminology), but the patient demographics, case identifiers, dose values, reactions, and manufacturer assignments have been constructed for demonstration purposes. The data is internally consistent — all query templates return results — but it does not represent real adverse event reports or real patient outcomes.

Do not use the demo data as a basis for drug safety conclusions, regulatory assessments, or clinical decisions.

---

## Association Is Not Causality

FAERS reports an association between a drug and an adverse event, not causality. A drug appearing frequently with a reaction in FAERS may reflect:
- High prescription volume (the drug is simply used often)
- Publication bias (well-known drugs attract more reports)
- Reporter bias (a media-covered safety concern drives voluntary submissions)
- Confounding (the underlying disease, not the drug, causes the reaction)

The disproportionality analysis methods used in formal pharmacovigilance (Reporting Odds Ratio, Proportional Reporting Ratio, Bayesian methods) are not implemented in these query templates. The templates count frequencies, not adjusted signal scores.

---

## `DRUG_NOT_ADMINISTERED` Significance

The `DRUG_NOT_ADMINISTERED` relationship type flags drugs that were documented in the case report but were never actually given to the patient. This can occur when a prescriber included a drug in the report as a comparison or when the reporter indicated the drug was withheld.

Queries that traverse `Case → DrugCase → Drug` without excluding `DRUG_NOT_ADMINISTERED` will over-count drug exposures. Template 1 explicitly uses `[:!DRUG_NOT_ADMINISTERED]` to avoid this. Always apply the same exclusion when analyzing drug exposure for any query that aims to measure the adverse event burden attributable to a drug.

---

## MedDRA Licensing

MedDRA (Medical Dictionary for Regulatory Activities) is a licensed terminology maintained by the International Council for Harmonisation (ICH). Use of MedDRA terms in production applications requires an active MedDRA subscription. The demo uses a small subset of real MedDRA Preferred Terms that appear in publicly described FAERS examples.

For production use, obtain an MSSO license at [https://www.meddra.org](https://www.meddra.org). The full MedDRA hierarchy (System Organ Classes → High-Level Group Terms → High-Level Terms → Preferred Terms → Lowest-Level Terms) is available as a structured download and can be modeled as a node hierarchy in Neo4j for richer ontology-based queries.

---

## Drug Name Normalization

FAERS drug names are notoriously inconsistent. The same drug may appear as a generic name, trade name, abbreviation, or misspelling across different reports. The demo uses clean, normalized names. In production, invest in a drug name normalization step before loading — without it, the same drug will appear as multiple disconnected `Drug` nodes, fragmenting its adverse event signal.

---

## Regulatory Disclaimer

This solution package is an educational and technical demonstration of applying Neo4j graph technology to FAERS-style pharmacovigilance data. It is not a validated pharmacovigilance system. It should not be used as a substitute for validated signal detection tools, regulatory submission processes, or pharmacovigilance expert review.
