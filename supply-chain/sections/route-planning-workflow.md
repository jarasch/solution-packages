Start broad, then progressively constrain:

1. Model locations (`Geo`), roads, charging stations, and fleet vehicles.
2. Apply spatial pre-pruning to limit detours from the direct source–target line.
3. Traverse with `REPEATABLE ELEMENTS` over `ROAD|CHARGE` hops.
4. Use `allReduce` to accumulate `{soc, time_in_min}` and prune invalid paths inline.
5. Score surviving paths by total time, then energy use, then hop count.

This progression improves explainability and helps isolate which constraint eliminates feasible routes when network data is incomplete.
