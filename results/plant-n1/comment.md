<!-- pairrun -->
## pairrun · ⛔ 1 regression · ⚠️ 1 warning · ❔ 1 inconclusive · ✅ 23 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⛔ | resources · open | Database | 0× | 34× · 83 ms | `select "tags".*, "taggables"."taggable_id" as "pivot_taggable_id", "taggables"."tag_id" as "pivot_tag_id", "taggables …  "taggables"."taggable_type" … #e48d99eb` · during `GET /project/{project_uuid}/environment/{environment_uuid}` | N+1 queries (Postgres) |
| ⚠️ | resources | TTFB | 295 ms | 324 ms | +10% (+30 ms) (+8% … +11%) | Slower |
| ❔ | resources | LCP | 612 ms | 644 ms | +5% (+30 ms) (+4% … +6%) | Inconclusive |

📍 **resources · open** · N+1 queries (Postgres) `select "tags".*, "taggables"."taggable_id" as "pivot_taggable_id", "taggables"."tag_id" as "pivot_tag_id", "taggables"."taggable_type" as "pivot_taggable_type"…` → `app/Livewire/Project/Resource/Index.php:113` *(likely)*, seen at line 230

🔗 **resources · open:** TTFB +30 ms; this step's database queries took 31 ms longer (34 more queries).

ℹ️ The database's log wasn't read: app.database.queries is false in pairrun.yml. Its queries were counted from OpenTelemetry spans.

<details><summary>23 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | dashboard | LCP | −3% (−12 ms) (−4% … −1%) | 5.0% |
| ✅ | dashboard | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | dashboard | FCP | −3% (−12 ms) (−4% … −1%) | 10.0% |
| ✅ | dashboard | TTFB | −1% (−2 ms) (−3% … ±0%) | 10.0% |
| ✅ | dashboard | Main-thread CPU | −2% (−4 ms) (−4% … ±0%) | 5.0% |
| ✅ | dashboard | Server CPU | −2% (−8 ms) (−4% … −1%) | 10.0% |
| ✅ | dashboard | Requests in all | 15, unchanged (every run) | any change in every run |
| ✅ | dashboard | Queries in all | 45 → 45–46, varies between runs | +5 queries or +20% in a step, in every run |
| ✅ | resources | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | resources | FCP | +5% (+30 ms) (+4% … +6%) | 10.0% |
| ✅ | resources | Main-thread CPU | ±0% (±0 ms) (−2% … +2%) | 5.0% |
| ✅ | resources | Server CPU | +2% (+9 ms) (+1% … +4%) | 10.0% |
| ✅ | resources | Requests in all | 20, unchanged (every run) | any change in every run |
| ✅ | resources | Queries in all | 123–124 → 156, varies between runs | +5 queries or +20% in a step, in every run |
| ✅ | application | LCP | ±0% (−2 ms) (−2% … +1%) | 5.0% |
| ✅ | application | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | application | FCP | ±0% (−2 ms) (−2% … +1%) | 10.0% |
| ✅ | application | TTFB | −1% (−2 ms) (−2% … +1%) | 10.0% |
| ✅ | application | Main-thread CPU | ±0% (+4 ms) (−1% … +2%) | 5.0% |
| ✅ | application | Server CPU | −1% (−8 ms) (−3% … +1%) | 10.0% |
| ✅ | application | Requests in all | 20, unchanged (every run) | any change in every run |
| ✅ | application | Queries in all | 101–102 → 101–102, varies between runs | +5 queries or +20% in a step, in every run |
| ✅ | dashboard | Memory growth | ±0.0 MB/loop (±0.0 … ±0.0); base ±0.0 MB/loop, PR ±0.0 MB/loop | 0.5 MB/loop |
</details>

<details><summary>Screenshots of the slower flows</summary>

In the results folder, next to result.json:

- resources · open: base `diagnostics/resources-base-130.step-1.png`, PR `diagnostics/resources-pr-131.step-1.png`
</details>

<details><summary>How this was measured</summary>

20 pairs (checked at 20: a blocking regression found, so more pairs could only add detail), alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 7763 64-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
All flows ran: there's no flow coverage for this merge base yet (the warm workflow on the default branch records it).
Base: `ecbd68f87dad27c36844ca34b38c3897b9903930` at merge base `ecbd68f`; PR: `aed00b2fdfdfa09e205f161bd7399ffa74de3a8d` at `aed00b2`. Started with plain commands; the side not being measured was paused. Before each run the database was reset from its seeded copy (median 177 ms).
Server spans: Postgres queries from OpenTelemetry (the app's own OpenTelemetry).
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Memory: "dashboard" looped 6 times in one page (back to its start page through the app's own links), 5 runs per side; after each loop, garbage collection, then the JS heap. Growth per loop is the slope over loops 2–6; it warns when the PR grows more than base, significantly and by at least 0.5 MB per loop, and never blocks.
The diagnostic runs also recorded CPU profiles (a sample every 250 µs, browser and Node server). A function counts as slower when both PR runs spent more time in it than both base runs, by at least 5 ms and 20%; it explains a CPU result but never decides one. Those runs record coverage too, which keeps V8 from optimizing, so a function's times there are larger than in the timed runs: compare base's with the PR's.
Database queries are counted per flow step from the server spans above; a query's shape is its text with the values stripped. The time after a count (`24× · 14 ms`) is how long those queries kept the page waiting: each query's own time plus the wait until the next one, up to 10 ms.
A query is slower when its time per execution is at least 50% longer over the pairs (the interval's lower end) and costs at least 2 ms more per run; that warns, and blocks when Postgres's plan for it has a new full scan.
Took 8 min 29 s · raw samples: `result.json in the pairrun-results artifact`
</details>
