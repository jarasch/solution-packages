---
name: create-solution-package
description: Scaffold a new Neo4j solution package (industry quick start) from a user's inputs — web links describing an industry and its use cases, a graph model (ideally graph-spec JSON), and sample Cypher queries. Use whenever a field engineer wants to create, draft, scaffold, or bootstrap a solution package, industry quick start, vertical demo package, or asks to "make a package like fraud-detection" for another domain. The output is a starting point for human curation, not a finished product.
---

# Create a Solution Package

A solution package is an agent skill that guides a user through getting started with Neo4j in a specific industry. It bundles a graph model, sample data that perfectly matches that model, proven Cypher queries, and section files that steer the agent. The same model doubles as a template for the user to map and import their own data via Neo4j's import/model tool.

Your job: take the field engineer's raw inputs and produce a complete, consistent draft package. The engineer will edit and curate it — flag anything you're unsure about with `TODO(review):` rather than silently guessing.

## Target structure

```
<package-name>/                  # kebab-case, e.g. patient-journey
├── SKILL.md                     # agent guidance for using the package
├── sections/                    # focused guidance files (see below)
│   ├── overview.md
│   ├── graph-model.md
│   ├── query-patterns.md
│   ├── implementation-guidance.md
│   ├── <use-case>-workflow.md   # e.g. detection-workflow.md
│   └── caveats.md
└── resources/
    ├── welcome-message.md
    ├── query-templates.md       # proven Cypher matching the model + CSVs
    ├── demo-seed.cypher         # CREATE statements mirroring the CSVs
    └── data-import/
        ├── graph-spec.json      # model for Neo4j import/model tool
        └── *.csv                # sample tables matching the mappings
```

Use `fraud-detection/` in this repo as the canonical reference for tone, depth, and format of every file. Read its counterpart before writing each file.

## Inputs to gather

Ask for whatever is missing, but don't block on it — draft and flag instead:

1. **Industry links** — pages explaining the industry, use cases, or an existing Neo4j industry guide (neo4j.com/developer/industry-use-cases/ pages are ideal). Fetch and read them; they drive the use cases, terminology, and caveats.
2. **Graph model** — ideally graph-spec JSON. If given only a description or diagram, build the graph-spec yourself and mark it `TODO(review)`.
3. **Sample Cypher** — proven queries. If none provided, draft 2–4 from the use cases and clearly mark them unproven.

Also confirm: package name (kebab-case), 1-line industry qualifier, and the primary use cases (3–5).

## Build order

Build in this order because each artifact constrains the next:

### 1. graph-spec.json

Follow the fraud-detection example exactly: `version: "4.0.0"`, node ids `n:0…`, relationship ids `r:0…`, `mappings` binding every node and relationship to a CSV table, `tables` listing each CSV with all fields typed `"string"`, and a `display` block with rough x/y layout coordinates. Every property a query will touch must exist here with the correct type (`INTEGER`, `FLOAT`, `STRING`, `ZONED DATETIME`). Add `KEY` constraints on each node's identifier.

### 2. CSV files

One CSV per table in the spec. Headers must match the mapping `field` names exactly — the import tool depends on it. Keep them small (10–40 rows) but **deliberately seed the patterns the queries detect**: fraud CSVs contain an actual ring; routing CSVs contain a reachable route. A query template that returns zero rows against the sample data is a broken package.

### 3. query-templates.md

One `##` heading per query with a fenced ` ```cypher ` block. Only reference labels, relationship types, and properties that exist in graph-spec.json. Order from simplest to most constrained (the fraud package goes basic ring → distinct accounts → chronology + amount decay). Note any APOC or Cypher-25 dependencies. These are high-value: the agent runs them as-is and dynamically rewrites them if it finds a different schema, so correctness matters more than cleverness.

### 4. demo-seed.cypher

`CREATE` statements that reproduce the CSV data so users without import access can still demo. Keep it in lockstep with the CSVs.

### 5. welcome-message.md

Keep it short. The reader works in this industry — do **not** explain the domain. Structure:

```markdown
# <Package Title>

<1–2 sentences qualifying the industry context — lets the user
confirm they're in the right place.>

## Use cases

- <use case 1>
- <use case 2>
- ...

<p align="center">
    <img src="<model screenshot URL>" alt="<model description>" width="400" />
</p>

## What I can do

1. Explain any of the use cases above
2. Walk through the graph model and query patterns
3. Help you import the sample data
4. Help you map and import your own data using the model as a template
5. Run Cypher against a connected database

Reply with a number, or ask anything.
```

If no model screenshot exists yet, leave the `<img>` with a `TODO(review): add model screenshot` placeholder.

### 6. sections/

Short, dense, imperative files — each is loaded on demand to improve answer quality, so no filler. Mirror fraud-detection's set:

- `overview.md` — what the core pattern is, the objective, and how to treat outputs (e.g. "leads, not proof").
- `graph-model.md` — labels, relationship types, minimum useful properties, and what each field means.
- `query-patterns.md` — when to use each query-template and gotchas (cost bounds, APOC availability).
- `implementation-guidance.md` — steps for adapting to the user's own data; recommended constraints/indexes as Cypher.
- `<use-case>-workflow.md` — the progressive workflow for the flagship use case (start broad, constrain incrementally, and why).
- `caveats.md` — bulleted honest limitations: performance traps, data-quality assumptions, false-positive sources.

### 7. SKILL.md (the package's own)

Frontmatter `name` + `description` (description states the industry, use cases, and when to trigger). Body covers: scope + source links, welcome-experience behavior (welcome is delivered deterministically; build on it, don't repeat it), operational constraints (offer demo-seed only after explicit confirmation of writes; confirm target database first), and a response-shape block. Copy fraud-detection's SKILL.md as the skeleton.

## Consistency checks before handing off

Run these — inconsistency between model, data, and queries is the most common failure:

1. Every label/relationship/property in query-templates.md and sections/ exists in graph-spec.json.
2. Every CSV header appears in the spec's `tables` and `mappings`; every mapping field exists in its CSV.
3. Mentally (or actually, if a database is available) execute each query template against the sample data — each must return rows.
4. demo-seed.cypher produces the same graph as importing the CSVs.
5. Grep the package for `TODO(review)` and list them all in your handoff summary so the engineer knows exactly what needs human judgment.
