<!-- pairrun -->
## pairrun · ✅ 25 passed

ℹ️ CLS in "dashboard" fell with run order on base only (τ −0.61), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ The database's log wasn't read: app.database.queries is false in pairrun.yml. Its queries were counted from OpenTelemetry spans.

<details><summary>25 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | dashboard | LCP | −1% (−4 ms) (−3% … +2%) | 5.0% |
| ✅ | dashboard | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | dashboard | FCP | −1% (−4 ms) (−3% … +2%) | 10.0% |
| ✅ | dashboard | TTFB | −2% (−2 ms) (−5% … +1%) | 10.0% |
| ✅ | dashboard | Main-thread CPU | +2% (+3 ms) (±0% … +3%) | 5.0% |
| ✅ | dashboard | Server CPU | −1% (−3 ms) (−3% … +4%) | 10.0% |
| ✅ | dashboard | Requests in all | 15, unchanged (every run) | any change in every run |
| ✅ | dashboard | Queries in all | 44–45 → 44–45, varies between runs | +5 queries or +20% in a step, in every run |
| ✅ | resources | LCP | −1% (−6 ms) (−4% … +1%) | 5.0% |
| ✅ | resources | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | resources | FCP | −1% (−6 ms) (−4% … +1%) | 10.0% |
| ✅ | resources | TTFB | −1% (−3 ms) (−5% … +2%) | 10.0% |
| ✅ | resources | Main-thread CPU | ±0% (+1 ms) (−3% … +3%) | 5.0% |
| ✅ | resources | Server CPU | ±0% (±0 ms) (−2% … +3%) | 10.0% |
| ✅ | resources | Requests in all | 20, unchanged (every run) | any change in every run |
| ✅ | resources | Queries in all | 122, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | application | LCP | +1% (+4 ms) (−3% … +4%) | 5.0% |
| ✅ | application | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | application | FCP | +1% (+4 ms) (−3% … +4%) | 10.0% |
| ✅ | application | TTFB | +2% (+3 ms) (−2% … +6%) | 10.0% |
| ✅ | application | Main-thread CPU | +1% (+7 ms) (−1% … +3%) | 5.0% |
| ✅ | application | Server CPU | +1% (+5 ms) (−3% … +5%) | 10.0% |
| ✅ | application | Requests in all | 20, unchanged (every run) | any change in every run |
| ✅ | application | Queries in all | 100 → 100–101, varies between runs | +5 queries or +20% in a step, in every run |
| ✅ | dashboard | Memory growth | ±0.0 MB/loop (±0.0 … ±0.0); base ±0.0 MB/loop, PR ±0.0 MB/loop | 0.5 MB/loop |
</details>

<details><summary>How this was measured</summary>

20 pairs (checked at 20: every blocking metric decided), alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) 6973P-C), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
All flows ran: there's no flow coverage for this merge base yet (the warm workflow on the default branch records it).
Base: `9dfb9798ec79e8ab91a5d98cc61738d5e8ace641` at merge base `9dfb979`; PR: `6b40b6e1466e54847533ba3542ddd67cfda53658` at `6b40b6e`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 249 ms).
Server spans: Postgres queries from OpenTelemetry (the app's own OpenTelemetry).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Memory: "dashboard" looped 6 times in one page (back to its start page through the app's own links), 5 runs per side; after each loop, garbage collection, then the JS heap. Growth per loop is the slope over loops 2–6; it warns when the PR grows more than base, significantly and by at least 0.5 MB per loop, and never blocks.
The diagnostic runs also recorded CPU profiles (a sample every 250 µs, browser and Node server). A function counts as slower when both PR runs spent more time in it than both base runs, by at least 5 ms and 20%; it explains a CPU result but never decides one. Those runs record coverage too, which keeps V8 from optimizing, so a function's times there are larger than in the timed runs: compare base's with the PR's.
Database queries are counted per flow step from the server spans above; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
A query is slower when its time per execution is at least 50% longer over the pairs (the interval's lower end) and costs at least 2 ms more per run; that warns, and blocks when Postgres's plan for it has a new full scan.
Took 7 min 42 s · raw samples: `result.json in the pairrun-results artifact`
</details>
