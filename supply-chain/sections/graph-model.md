Use three core node labels:

- `Geo` (shared label for locations; commonly `City` and `ChargingStation`)
- `Car`

Use two core relationship types:

- `(:Geo)-[:ROAD]->(:Geo)` — road segments between locations
- `(:ChargingStation)-[:CHARGE]->(:ChargingStation)` — charging self-loops at a station

Minimum useful properties:

```text
Geo.name
Geo.geo (point for spatial pruning)
City.lat, City.lon
ChargingStation.power_kw
Car.id
Car.battery_capacity_kwh
Car.efficiency_kwh_per_km
Car.current_soc_percent
ROAD.distance_km
ROAD.speed_limit_kph
ROAD.hourly_expected_speed_kph
CHARGE.time_in_minutes
CHARGE.power_kw
CHARGE.station_id
```

Use these source-page meanings for required fields:

- `Geo.name`: readable location name (city or charging station).
- `Geo.geo`: geospatial point for distance calculations and detour pruning.
- `Car.current_soc_percent`: starting state of charge percentage.
- `ROAD.hourly_expected_speed_kph`: list of 24 hourly expected speeds for time accumulation.

After loading tabular sample data, apply `:Geo` labels and `geo` points with post-import Cypher (see `demo-seed-cypher`).
