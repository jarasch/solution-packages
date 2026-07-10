# Supply Chain EV Route Planning

Optimize electric vehicle routes across manufacturing logistics networks by modeling roads, charging infrastructure, and fleet constraints as a connected graph.

In automotive supply chains, EV fleets transporting components must account for battery capacity, charging dwell time, and route detours — constraints that are difficult to express in traditional routing systems. Graph databases naturally model locations, roads, and charging loops as interconnected data, making it possible to find valid routes declaratively.

With Neo4j and Cypher 25, you can traverse `ROAD` and `CHARGE` relationships while tracking battery state-of-charge and elapsed time at every hop. Stateful pruning eliminates infeasible paths early, helping logistics teams reduce downtime, improve energy efficiency, and meet sustainability reporting requirements.

<p align="center">
    <img src="https://dist.neo4j.com/wp-content/uploads/20251027064028/1bJ0okc4RW_U3c3u_IKl2GA-e1761573512258.png" alt="EV route planning graph model showing cities, charging stations, roads, and cars" width="400" />
</p>

The EV Route Planning demo models French cities, charging stations, and fleet vehicles as a connected graph — so you can plan optimal paths from Le Havre to Nice or Paris to Marseille with energy and time constraints that flat tables cannot express.

## Try the live demo

**[Browse the Demo showcase](/projects/{{project_id}}/guides/demo-showcase)** — guided walkthroughs for Supply Chain, and other Aura demos.

## What I can help with

- Explain the Geo / Car graph model and schema design for EV routing
- Walk through Cypher 25 stateful path patterns with `allReduce` and `REPEATABLE ELEMENTS`
- Help you adapt this demo to your own logistics or fleet data
- Run Cypher against a connected database when you're ready
- Ask for more about the demo showcase

Ask a question below, or tell me what you'd like to explore first.
