Start broad, then progressively constrain:

1. Count claims per vehicle; flag vehicles in more than one claim.
2. For flagged vehicles, check who filed each claim — different claimants on the same vehicle is a stronger signal than one owner reclaiming.
3. Check vehicle ownership: claims involving vehicles the claimant does not own link ring participants.
4. Overlay the medical dimension: do the flagged claims share a treating professional? Shared doctor + shared vehicle across claimants is the tightest ring pattern.
5. Add chronology: cluster flagged claims by `Claim.date` — staged accidents are often filed in short bursts or at suspiciously regular intervals.
6. Rank surviving clusters by total `amountClaimed` and hand the subgraph (Ring Subgraph View template) to an investigator.

This progression improves explainability: each added constraint names the specific behaviour it targets, so when a legitimate case is caught (e.g. a family sharing one car and one GP) you know which step to relax.
