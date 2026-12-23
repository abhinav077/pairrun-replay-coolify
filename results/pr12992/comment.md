<!-- pairrun -->
## pairrun · ✅ 25 passed

ℹ️ LCP in "application" fell with run order on base only (τ −0.62), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ FCP in "application" fell with run order on base only (τ −0.62), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ The database's log wasn't read: app.database.queries is false in pairrun.yml. Its queries were counted from OpenTelemetry spans.

<details><summary>25 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | dashboard | LCP | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | dashboard | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | dashboard | FCP | ±0% (±0 ms) (−1% … +1%) | 10.0% |
| ✅ | dashboard | TTFB | ±0% (±0 ms) (−2% … +2%) | 10.0% |
| ✅ | dashboard | Main-thread CPU | ±0% (+1 ms) (−1% … +3%) | 5.0% |
| ✅ | dashboard | Server CPU | +1% (+4 ms) (−1% … +3%) | 10.0% |
| ✅ | dashboard | Requests in all | 15, unchanged (every run) | any change in every run |
| ✅ | dashboard | Queries in all | 44–45 → 44, varies between runs | +5 queries or +20% in a step, in every run |
| ✅ | resources | LCP | −1% (−4 ms) (−2% … ±0%) | 5.0% |
| ✅ | resources | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | resources | FCP | −1% (−4 ms) (−2% … ±0%) | 10.0% |
| ✅ | resources | TTFB | ±0% (−1 ms) (−1% … ±0%) | 10.0% |
| ✅ | resources | Main-thread CPU | −1% (−2 ms) (−3% … +1%) | 5.0% |
| ✅ | resources | Server CPU | ±0% (−1 ms) (−2% … +1%) | 10.0% |
| ✅ | resources | Requests in all | 20, unchanged (every run) | any change in every run |
| ✅ | resources | Queries in all | 122 → 122–123, varies between runs | +5 queries or +20% in a step, in every run |
| ✅ | application | LCP | −1% (−3 ms) (−2% … +1%) | 5.0% |
| ✅ | application | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | application | FCP | −1% (−3 ms) (−2% … +1%) | 10.0% |
| ✅ | application | TTFB | ±0% (+1 ms) (−1% … +2%) | 10.0% |
| ✅ | application | Main-thread CPU | ±0% (−2 ms) (−2% … +1%) | 5.0% |
| ✅ | application | Server CPU | ±0% (+1 ms) (−2% … +2%) | 10.0% |
| ✅ | application | Requests in all | 20, unchanged (every run) | any change in every run |
| ✅ | application | Queries in all | 100 → 100–101, varies between runs | +5 queries or +20% in a step, in every run |
| ✅ | dashboard | Memory growth | ±0.0 MB/loop (±0.0 … ±0.0); base ±0.0 MB/loop, PR ±0.0 MB/loop | 0.5 MB/loop |
</details>

<details><summary>How this was measured</summary>

20 pairs (checked at 20: every blocking metric decided), alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V74 80-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
All flows ran: there's no flow coverage for this merge base yet (the warm workflow on the default branch records it).
Base: `e1e647e90ab1f680c854e51c9e28a7c433b2e453` at merge base `e1e647e`; PR: `ea746809822b4b3f578cc12d44b6e591cabe6bc5` at `ea74680`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 186 ms).
Server spans: Postgres queries from OpenTelemetry (the app's own OpenTelemetry).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Memory: "dashboard" looped 6 times in one page (back to its start page through the app's own links), 5 runs per side; after each loop, garbage collection, then the JS heap. Growth per loop is the slope over loops 2–6; it warns when the PR grows more than base, significantly and by at least 0.5 MB per loop, and never blocks.
The diagnostic runs also recorded CPU profiles (a sample every 250 µs, browser and Node server). A function counts as slower when both PR runs spent more time in it than both base runs, by at least 5 ms and 20%; it explains a CPU result but never decides one. Those runs record coverage too, which keeps V8 from optimizing, so a function's times there are larger than in the timed runs: compare base's with the PR's.
Database queries are counted per flow step from the server spans above; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
A query is slower when its time per execution is at least 50% longer over the pairs (the interval's lower end) and costs at least 2 ms more per run; that warns, and blocks when Postgres's plan for it has a new full scan.
Took 7 min 45 s · raw samples: `result.json in the pairrun-results artifact`
</details>
