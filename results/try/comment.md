<!-- pairrun -->
## pairrun (quick) · ✅ 6 passed

**Quick mode: counts only, timing not measured.** Requests, errors and database queries were counted; page speed needs a full run.

ℹ️ The database's log wasn't read: app.database.queries is false in pairrun.yml. Its queries were counted from OpenTelemetry spans.

<details><summary>6 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | dashboard | Requests in all | 15, unchanged (every run) | any change in every run |
| ✅ | dashboard | Queries in all | 45–46 → 45, varies between runs | +5 queries or +20% in a step, in every run |
| ✅ | resources | Requests in all | 20, unchanged (every run) | any change in every run |
| ✅ | resources | Queries in all | 123, unchanged (every run) | +5 queries or +20% in a step, in every run |
| ✅ | application | Requests in all | 20, unchanged (every run) | any change in every run |
| ✅ | application | Queries in all | 101–102 → 101, varies between runs | +5 queries or +20% in a step, in every run |
</details>

<details><summary>How this was measured</summary>

3 runs per side, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, Intel(R) Xeon(R) Platinum 8370C CPU @ 2.80GHz), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
Base: `ecbd68f87dad27c36844ca34b38c3897b9903930` at merge base `ecbd68f`; PR: `ecbd68f87dad27c36844ca34b38c3897b9903930` at `ecbd68f`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 110 ms).
Server spans: Postgres queries from OpenTelemetry (the app's own OpenTelemetry).
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Database queries are counted per flow step from the server spans above; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
Took 2 min 43 s · raw samples: `result.json in the pairrun-results artifact`
</details>
