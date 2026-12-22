# Checkpoint / Resume Pattern （断点续跑模式）

Rule: **a long job must be restartable at any moment with zero lost work.** If killing the process loses progress, the job is not ready to run unattended.

## The state file

One JSON file per job, written atomically (write to temp file, then rename), updated after every completed unit of work:

```json
{
  "job": "example-scan",
  "started_at": "2026-01-05T07:30:00",
  "updated_at": "2026-01-05T09:12:44",
  "progress": 1842,
  "total": 5000,
  "done_ids": ["item-0001", "item-0002"],
  "last_error": null
}
```

Fields that matter:

- `progress` / `total` — the counter the watchdog watches (see [`watchdog-pattern.md`](watchdog-pattern.md)).
- `updated_at` — refreshed on every unit, not on a timer; a stale timestamp *is* the stall signal.
- `done_ids` (or a done-set file for large jobs) — what must never be done twice. Resume means: skip everything in the done set, continue with the rest.
- `last_error` — the most recent failure, kept until a later unit succeeds; post-mortems start here.

## Resume contract

1. On start, the job reads its state file first. Missing file = fresh start; present file = resume.
2. Units of work are idempotent or done-set-guarded, so a unit interrupted mid-flight can be safely redone.
3. Results are written to disk per unit (or in small batches), never held only in memory until the end.
4. One writer per state file. Two processes writing the same checkpoint corrupts both; use a lock.

## Reporting counters

- Any status report cites `progress`, `total`, and remaining (`total − progress`) read **fresh from the state file at report time**.
- Countdown discipline: for countable work, report remaining as a number that must shrink; for deadline work, report days left. "In progress" is not a status.

## Anti-patterns

- Holding results in memory and writing one big file at the end (a crash loses everything).
- A state file that records "running" but no progress counter (the watchdog can't tell alive from stuck).
- Restarting from scratch "because it's easier" — that's how a 4-hour job becomes a 4-day job.
