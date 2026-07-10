Use the `query-templates` resource for runnable Cypher.

Template usage:

- `Repeat Claimants`: first pass — claim frequency and totals per claimant.
- `High-Volume Medical Professionals`: provider-centric view; flags exaggerated-injury and complicit-provider patterns.
- `Vehicles in Multiple Claims`: the core crash-for-cash signal.
- `Claims on Vehicles the Claimant Does Not Own`: links claims across claimants; strong ring indicator.
- `Shared Doctor + Shared Vehicle Ring`: most constrained; pairs of claimants sharing both a professional and a vehicle.
- `Ring Subgraph View`: path-returning query for visual investigation of one flagged vehicle (takes a `$vin` parameter).

Guidance:

- Thresholds in the templates (`numClaims > 1`, `claimCount > 2 OR totalAmount > 15000`) are tuned to the small sample data. The source page uses `claimCount > 1 OR totalAmount > 5000`. Calibrate against your portfolio's baseline claim frequency before trusting the output.
- None of the templates require APOC.
- The pair query (`Shared Doctor + Shared Vehicle Ring`) is quadratic in claims per professional; on dense provider networks constrain by date window or run per flagged professional.
- For network-level detection beyond fixed patterns, the source page demonstrates GDS: Louvain for fraud communities, PageRank/betweenness for key intermediaries, WCC for isolated clusters, and Node2Vec for behavioural similarity. These require the Graph Data Science plugin and an in-memory projection (`gds.graph.project`); offer them only after the Cypher patterns are working.
