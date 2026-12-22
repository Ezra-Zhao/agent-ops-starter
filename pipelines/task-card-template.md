# Task Card Template （任务卡模板）

Every recurring job is a written card. If it isn't on a card, it isn't scheduled — it's a hope.

Copy this file, rename it after the job, and fill in every field. Delete nothing; write "none" where a field truly doesn't apply.

---

## Card header

| Field | Value |
| --- | --- |
| Job name | `<e.g. morning-briefing>` |
| Purpose (one line) | `<what outcome this job exists to produce>` |
| Schedule | `<e.g. daily 07:30 local>` |
| Owner window | `<which topic window owns this job — see windows/>` |
| Delivery target | `<where the report goes: main window / owner window / file only>` |
| First run | `<rule: run the first round immediately when the card is created — never leave round one to the next cycle>` |

## Job body

### Inputs
- `<where the raw material comes from — files, feeds, inboxes, APIs>`
- `<what "ready to run" looks like; if an input is missing, the job reports that instead of producing filler>`

### Steps
1. `<step, with the concrete tool/command class it uses>`
2. `<step>`
3. `<step — the last step is always verification, see Quality gate>`

### Output
- `<the artifact: file path pattern, message, or post>`
- `<naming convention, e.g. output/YYYY-MM-DD-briefing.md>`

### Quality gate
- `<how the output is checked before it counts as done — e.g. read back from the destination, counts reconciled against the source, one independent re-check>`
- A job is **done** only when the delivered artifact is verified at its destination — "the command ran" is not done.

### Failure reporting
- If a round produces **zero output**, report it **the same round**: which job, why, what was tried, what the next step is. Zero output is a stall, not a quiet day.
- If the job is blocked on the owner personally (payment, signature, real-name verification, a code only they can receive), say exactly which step, and what has been prepared so the owner only has to tap once.
- Never retry a blocked external action in a loop. Change route, or report.

### Backfill / catch-up
- `<what happens after downtime: which missed rounds are re-run, which are skipped and marked skipped, and where that is recorded>`

---

## Filled example

See [`examples/alex-content-studio/pipelines/morning-briefing.md`](../examples/alex-content-studio/pipelines/morning-briefing.md) for this card filled in for a fictional content studio.
