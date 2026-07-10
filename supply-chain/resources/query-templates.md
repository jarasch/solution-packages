## Spatial Pre-Pruning Pattern

```cypher
MATCH REPEATABLE ELEMENTS p = (a:Geo {name: $source_geo_name})
  (() -[rels:ROAD|CHARGE]- (x:Geo
     WHERE point.distance(x.geo, b.geo) < $detour_ratio * point.distance(a.geo, b.geo)
    AND point.distance(x.geo, a.geo) < $detour_ratio * point.distance(a.geo, b.geo)
  )){1,12}
  (b:Geo {name: $target_geo_name})
RETURN p;
```

## Stateful Route Planning with Cypher 25

```cypher
CYPHER 25 runtime=parallel
MATCH (c:Car {id: $car_id})
MATCH REPEATABLE ELEMENTS p = (a:Geo {name: $source_geo_name})
  (() -[rels:ROAD|CHARGE]- (x:Geo
     WHERE point.distance(x.geo, b.geo) < $detour_ratio * point.distance(a.geo, b.geo)
    AND point.distance(x.geo, a.geo) < $detour_ratio * point.distance(a.geo, b.geo)
  )){1,12}
  (b:Geo {name: $target_geo_name})
WHERE allReduce(
  current = {soc: c.current_soc_percent, time_in_min: 0.0},
  r IN rels |
    CASE
      WHEN r:ROAD
        THEN {soc: current.soc - (r.distance_km * c.efficiency_kwh_per_km * 100) / c.battery_capacity_kwh,
            time_in_min: current.time_in_min
                        + 60.0 * (r.distance_km / r.hourly_expected_speed_kph[
                ($departure_datetime + duration({minutes: current.time_in_min})).hour
                                  ]) }
      WHEN r:CHARGE
        THEN {soc: current.soc + (r.power_kw * (r.time_in_minutes / 60.0) * 100) / c.battery_capacity_kwh,
            time_in_min: current.time_in_min + r.time_in_minutes }
    END,
  $min_soc <= current.soc <= $max_soc
  AND current.time_in_min <= $max_mins
  )
RETURN c, p;
```

## Score and Select Best Path

Chain to the previous query with `NEXT`:

```cypher
NEXT
RETURN c, p, reduce(current = {soc: c.current_soc_percent, time_in_min: 0.0, energy_kwh: 0.0},
  r IN relationships(p) | CASE
    WHEN r:ROAD
      THEN {soc: current.soc - (r.distance_km * c.efficiency_kwh_per_km * 100) / c.battery_capacity_kwh,
          time_in_min: current.time_in_min
                        + 60.0 * (r.distance_km / r.hourly_expected_speed_kph[
                ($departure_datetime + duration({minutes: current.time_in_min})).hour
                                  ]),
          energy_kwh: current.energy_kwh + (r.distance_km * c.efficiency_kwh_per_km)}
    WHEN r:CHARGE
      THEN {soc: current.soc + (r.power_kw * (r.time_in_minutes / 60.0) * 100) / c.battery_capacity_kwh,
          time_in_min: current.time_in_min + r.time_in_minutes,
          energy_kwh: current.energy_kwh}
  END) AS final_values
ORDER BY final_values.time_in_min ASC,
         final_values.energy_kwh ASC,
         size(relationships(p)) ASC
LIMIT 1;
```

## Example Parameters

Paris to Marseille with Car1:

```cypher
:params {
  max_mins: 700,
  car_id: "Car1",
  source_geo_name: "Paris",
  target_geo_name: "Marseille",
  detour_ratio: 1.2,
  min_soc: 1,
  max_soc: 100,
  departure_datetime: datetime("2025-10-15T17:46:16.114000000Z")
}
```

Le Havre to Nice with Car2:

```cypher
:params {
  max_mins: 1000,
  car_id: "Car2",
  source_geo_name: "Le Havre",
  target_geo_name: "Nice",
  detour_ratio: 1.2,
  min_soc: 1,
  max_soc: 100,
  departure_datetime: datetime("2025-10-15T17:46:16.114000000Z")
}
```
