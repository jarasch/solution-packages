---
name: competitive-intelligence
description: Life sciences competitive intelligence across three interconnected domains — drug pipeline analysis (ClinicalTrials.gov), patent landscape (USPTO/EPO), and publication research trends (PubMed). Use for pharma/biotech business development, competitive landscape mapping, acquisition target screening, white-space opportunity identification, key opinion leader discovery, patent overlap analysis, and failed-program learning. Triggers on questions about competitor pipelines, clinical trial phases, drug targets, patent filings, publication hotspots, and strategic R&D decisions.
---

# Competitive Intelligence

Use this skill for life sciences competitive intelligence analysis: mapping competitor drug pipelines, identifying patent overlaps, discovering publication research trends, and connecting all three intelligence streams into a unified knowledge graph.

Source references:
- Pipeline Intelligence: https://github.com/jarasch/field-industry-use-cases/blob/main/modules/ROOT/pages/life-sciences/competitive-intelligence/pipeline-intelligence.adoc
- Patent Intelligence: https://github.com/jarasch/field-industry-use-cases/blob/main/modules/ROOT/pages/life-sciences/competitive-intelligence/patent-intelligence.adoc
- Publication Intelligence: https://github.com/jarasch/field-industry-use-cases/blob/main/modules/ROOT/pages/life-sciences/competitive-intelligence/publication-intelligence.adoc

Do not treat outputs as investment, legal, or clinical advice; use them for graph modelling and competitive-analysis guidance only. Demo data is mock/simulated and does not reflect real-world pipeline status.

## Welcome experience

At the beginning of the conversation the user will receive a deterministic welcome from the `welcome-message` resource. Do not repeat the full welcome verbatim — build on it and invite follow-up questions.

Always mention the source reference links when the user asks for the full documentation or wants to extend the model.

## Operational Constraints

For runnable examples:

- Offer `demo-seed-cypher` only after explicit confirmation that writes are desired.
- Clarify intended target database/connection before execution.
- Remind users that demo pipeline data is mock/simulated and inspired by — but does not reflect — real-world information.

## Response Shape

When returning guidance, keep output structured:

```text
Model assumptions
Cypher (if requested)
What this surfaces
Tuning options
Validation approach
```
