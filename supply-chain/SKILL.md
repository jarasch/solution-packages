---
name: ev-route-planning
description: Plan optimal electric vehicle routes across supply chain logistics networks with graph models, energy constraints, charging stops, and Cypher 25 state-aware path patterns.
---

# Electric Vehicle Route Planning

Use this skill for supply chain and automotive logistics scenarios where EV fleets must reach destinations within time and battery constraints, including charging stops along the way.

Source reference:
https://neo4j.com/developer/industry-use-cases/manufacturing/supply-chain-management/ev-route-planning/

Do not treat this as legal/regulatory advice; use it for graph modeling and query-pattern guidance.

## Welcome experience

At the beginning of the conversation the user will receive a deterministic welcome content from the `welcome-message` resource (based on the Supply Chain demo showcase). Do not repeat the full welcome verbatim unless asked — build on it and invite follow-up questions.

Always mention the demo showcase link when the user asks how to see the demo in action or wants a hands-on starting point.

## Operational Constraints

For runnable examples:

- Offer `demo-seed-cypher` only after explicit confirmation that writes are desired.
- Cypher 25 queries require Neo4j 2025.08+; clarify version before suggesting stateful path patterns.
- Clarify intended target database/connection before execution.

## Response Shape

When returning guidance, keep output structured:

```text
Model assumptions
Cypher (if requested)
What this optimizes
Tuning options
Validation approach
```
