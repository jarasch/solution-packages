When helping users operationalize this pattern:

1. Confirm source schema and map to `Geo`, `Car`, `ROAD`, and `CHARGE`.
2. Verify geospatial points and hourly speed arrays before applying time-based pruning.
3. Start with spatial pre-pruning, then add stateful `allReduce` constraints incrementally.
4. Recommend a point index on `Geo.geo` for distance calculations.
5. Return Cypher plus short interpretation of trade-offs (time vs energy vs charging stops).

Recommended index:

```cypher
CREATE POINT INDEX point_index_geo
IF NOT EXISTS
FOR (n:Geo) ON (n.geo);
```

For directed road networks, add reverse edges where missing:

```cypher
MATCH (a)-[r:ROAD]->(b)
MERGE (b)-[rev_r:ROAD]->(a)
SET rev_r += r{.*};
```
