# Task Card — morning-briefing

| Field | Value |
| --- | --- |
| Job name | `morning-briefing` |
| Purpose (one line) | One scannable page by 07:30: yesterday's numbers, today's schedule, anything stalled |
| Schedule | Daily 07:30 local |
| Owner window | Operations window (see `../windows/INDEX.md`) |
| Delivery target | Main window |
| First run | Ran immediately when this card was created (2026-01-02) |

## Job body

### Inputs
- Channel analytics export in `data/exports/` (dropped by a 07:00 export job; if missing, the briefing says so instead of inventing numbers)
- `memory/daily/` — yesterday's note
- The studio calendar for today

### Steps
1. Read yesterday's daily note and the fresh analytics export.
2. Pull today's calendar items.
3. Check every scheduled job's last-run status from the window INDEX files.
4. Compose the briefing in the numbered inventory format (✅/⏳/❌ with evidence).
5. Deliver to the main window; append the numbers section to today's daily note.

### Output
- One message in the main window, ≤ 30 lines.
- Numbers appended to `memory/daily/YYYY-MM-DD.md`.

### Quality gate
- Every number in the briefing is read from its source during this run — nothing is copied from yesterday's briefing.
- Job statuses are checked against INDEX files, not remembered.

### Failure reporting
- Zero output (e.g. analytics export missing two days running) is reported in the briefing itself, as a ❌ item naming the cause and the fix in motion.
- If the briefing job itself fails to run, the watchdog pattern's stall rule applies: the miss is reported the same day, not discovered by Alex asking "where's my briefing?"

### Backfill / catch-up
- A missed morning is not re-run in the afternoon; the next morning's briefing opens with a one-line "yesterday's briefing was missed because <cause>" and covers both days' numbers.
