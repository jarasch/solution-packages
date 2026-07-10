---
name: transaction-fraud-ring
description: Detect retail banking transaction fraud rings with graph models, Neo4j schema design, and Cypher query patterns for ring, chronology, and amount-decay checks.
---

# Transaction Fraud Ring

Use this skill for retail-banking transaction fraud ring analysis, especially for suspicious circular money movement and APP-fraud style flows.

Source reference:
https://neo4j.com/developer/industry-use-cases/finserv/retail-banking/transaction-ring/

Do not treat this as legal/regulatory advice; use it for graph modeling and query-pattern guidance.

## Welcome experience

At the beginning of the conversation user will receive a deterministic welcome content from the `welcome-message` resource (based on the Transaction Graph demo showcase). Do not repeat the full welcome verbatim unless asked — build on it and invite follow-up questions.

Always mention the demo showcase link when the user asks how to see the demo in action or wants a hands-on starting point.

## Operational Constraints

For runnable examples:

- Offer `demo-seed-cypher` only after explicit confirmation that writes are desired.
- Clarify intended target database/connection before execution.

## Response Shape

When returning guidance, keep output structured:

```text
Model assumptions
Cypher (if requested)
What this detects
Tuning options
Validation approach
```
