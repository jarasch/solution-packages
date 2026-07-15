Start with a specific business question, build the relevant intelligence layer, then expand to cross-domain queries:

1. **Pipeline landscape** — establish the competitive map for a disease or target. Identify all companies in the space, their pipeline assets, clinical phases, and trial statuses. Run the "competitive landscape for a target" and "disease pipeline intensity" templates first.

2. **Competitive differentiation** — identify where companies diverge: different targets for the same disease, different mechanisms for the same target, different disease indications for the same target. Look for discontinued programs to understand what approaches have already failed and why.

3. **Patent layer** — overlay patent data onto the pipeline map. Identify which companies are claiming the same biological targets in patents. Companies with pipeline assets targeting BACE1 and patents claiming BACE1 have reinforced strategic commitment; companies with patents but no active trials may be blocking or delaying.

4. **Publication layer** — overlay research publications. Identify which institutions and authors are publishing on the same targets. Heavy academic publication on a target with no pharma patent coverage is a white-space signal. Industry authors publishing on a target indicate internal research investment not yet visible in clinical trials.

5. **Unified intelligence queries** — traverse all three layers in a single query: "which proteins have active Phase 2+ clinical programs, concurrent patent filings, and high-citation publications in the last 2 years?" This surfaces the most competitively validated targets.

6. **Graph Data Science (GDS)** — apply community detection to cluster companies by shared targets and diseases; use similarity algorithms to find companies with comparable portfolio profiles (acquisition target screening); apply PageRank to identify the most strategically important proteins in the competitive graph.

Progress incrementally: validate each layer independently before running cross-domain queries. The most common failure mode is running a unified query before confirming that `Gene.CODES_FOR.Protein` links are correctly loaded, which silently returns zero rows for the publication-to-pipeline bridge.
