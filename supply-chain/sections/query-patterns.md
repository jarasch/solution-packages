Use `query-templates` resource for runnable Cypher.

Template usage:

- `Spatial Pre-Pruning Pattern`: limit paths to reasonable detours before stateful traversal.
- `Stateful Route Planning`: find all valid paths with battery and time constraints via `allReduce`.
- `Score and Select Best Path`: chain with `NEXT` to rank by time, energy, and hop count.

Guidance:

- Require Neo4j 2025.08+ / Cypher 25 for quantified path patterns and `allReduce`.
- Set explicit `$max_mins`, `$min_soc`, `$max_soc`, and `$detour_ratio` parameters per scenario.
- Add bidirectional `ROAD` edges when undirected travel is required (see implementation guidance).
