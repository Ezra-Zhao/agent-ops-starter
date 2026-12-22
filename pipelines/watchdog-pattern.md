# Watchdog / Liveness-Guard Pattern （存活守护模式）

Long jobs die quietly: the machine reboots, the process is killed, the session ends. The failure mode to design against is not the crash — it's the crash **nobody notices for four days**.

Any job expected to run for hours (or forever) ships with three pieces. All three, or it doesn't ship.

## The three pieces

### 1. Checkpoint / resume
The job writes a state file as it works (see [`checkpoint-resume-pattern.md`](checkpoint-resume-pattern.md)). Restarting the job resumes from the checkpoint with zero lost work.

### 2. Crash auto-restart wrapper
A thin wrapper script runs the job; if the job exits non-zero or is killed, the wrapper relaunches it from the checkpoint. The wrapper itself must be restart-safe: a lock file (or `flock`) so two copies never run at once.

### 3. External liveness guard
A separate, tiny, dumb checker — on a short timer (e.g. every 5 minutes) — that does exactly one thing:

1. Read the job's state file: is the progress counter / heartbeat timestamp advancing?
2. If yes: exit silently. **A healthy check produces no message.**
3. If no: try to relaunch the job via its wrapper. Log one line.
4. Only if the relaunch fails does the guard escalate to a human, with: which job, when it was last seen alive, what the guard already tried.

The guard must not share fate with the job: different process, ideally a different scheduler (system timer vs. the job's own cron), and its own state kept in a different file.

## Stall detection (the other half)

A job can be *alive* and still be *stuck*: process running, counter frozen. The guard therefore watches the **progress counter**, not just process existence. Rules:

- Counter unchanged across two consecutive guard checks → treat as stalled.
- A stalled job is restarted from its checkpoint once; if the counter still doesn't move, escalate the same day — do not keep reporting the same frozen number in daily reports as if it were progress.
- Every daily report that cites a counter must cite a *freshly read* counter. A number copied from yesterday's report is a false report.

## Reference implementation

[`scripts/watchdog.sh`](../scripts/watchdog.sh) is a generic skeleton implementing this pattern against a JSON state file with a `progress` counter and an `updated_at` timestamp.

## Tuning notes

- Guard interval: short enough that a dead job is back within minutes; the guard itself should cost almost nothing (one file read).
- Cooldown: after a relaunch, don't relaunch again for at least one full job cycle — crash-looping jobs get escalated, not restarted forever. Cap restarts (e.g. 3 per hour), then escalate.
- Silence is the feature: if the guard messages you when everything is fine, you'll start ignoring it, and then it protects nothing.
