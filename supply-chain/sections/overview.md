Electric Vehicle Route Planning helps automotive and logistics teams find optimal paths that respect battery state-of-charge, charging availability, travel time, and detour limits across interconnected road networks.

Use this skill for graph-based EV fleet routing and operational query design in manufacturing supply chain contexts.

Core objective:

```text
Geo (source) -> ROAD/CHARGE hops -> Geo (target)
with state: { soc, time_in_min } pruned at each hop
```

Treat all outputs as planning recommendations that should be validated against live traffic, charger availability, and fleet telemetry.
