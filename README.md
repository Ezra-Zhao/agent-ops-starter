# agent-ops-starter

**Your agents, run on a schedule — not on your attention.**
A copy-and-run template for running AI agents like an operation: cron pipelines, memory files, and role-split windows — distilled from a real, months-long, daily operation.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE) · English · [简体中文](README.zh.md)

---

## Why this exists

Most people run agents the same way: open a chat, type a request, watch it happen, repeat tomorrow. That works until you have ten recurring jobs, three projects, and one memory that lives only in your head.

This repo is the **operations layer** that sits underneath always-on agents:

1. **Pipelines, not prompts** — every recurring job is a written task card with a schedule, an owner, inputs, a quality gate, and a failure-reporting rule.
2. **Memory as files** — long-term memory, daily notes, and a people/topic index live as plain Markdown you can read, diff, and back up. No black box.
3. **Windows with roles** — work is split into topic windows, each with its own index; the main window only routes and decides.

It is a **template**, not a framework: no runtime, no SDK, nothing to install. Fork it, rename the examples, and your agents have a shift schedule.

## What's inside

| Layer | Folder | What you get |
| --- | --- | --- |
| Pipelines | [`pipelines/`](pipelines/) | Task-card template, watchdog / liveness-guard pattern, checkpoint-and-resume pattern |
| Memory | [`memory/`](memory/) | Long-term memory file structure, daily-note template, people & topic index template |
| Windows | [`windows/`](windows/) | Window index template, main-window routing rules, per-window INDEX template |
| Rules | [`rules/`](rules/) | An AGENTS.md-style operating manual template: execution code, blocker handling, reporting format |
| Scripts | [`scripts/`](scripts/) | A generic watchdog shell script implementing the liveness-guard pattern |
| Worked example | [`examples/alex-content-studio/`](examples/alex-content-studio/) | A complete, fully fictional filled-in example: "Alex's content studio" |
| Safety | [`docs/sanitization-checklist.md`](docs/sanitization-checklist.md) | The checklist used to turn a *real* operations layer into a shareable template without leaking anything private |

## Quick start (3 steps)

1. **Fork / copy** this repo.
2. **Rename the example**: replace "Alex" and the content-studio scenario in `examples/` with your own — or start blank from the templates in `pipelines/`, `memory/`, `windows/`, `rules/`.
3. **Run your first pipeline**: pick one recurring job, fill in a task card from [`pipelines/task-card-template.md`](pipelines/task-card-template.md), schedule it, and let the watchdog pattern keep it alive.

## Who it's for

- You already let an agent do real recurring work (briefings, content, monitoring, research) and are tired of babysitting it.
- You want stall alerts, resumable long jobs, and reports you can scan in 30 seconds.
- You like plain files over platforms: everything here is Markdown + one shell script.

Not for: one-off chat users, or anyone looking for an agent framework — this is the layer *around* whatever agent you already use.

## The three patterns that do the heavy lifting

- **Checkpoint + auto-restart + external guard.** Long jobs write a state file as they go. If the process dies, the checkpoint means zero lost work; a wrapper restarts it; an external guard checks every few minutes and only bothers you when it *can't* recover.
- **Zero output = stalled.** A pipeline round that produces nothing is never "a quiet day" — it is a stall, and it gets reported the same round with cause, what was tried, and the next step.
- **One index per window.** Every topic window keeps an INDEX of what it owns, its current status, and its open items — so any session (including a fresh agent) can pick up the work cold.

## Sanitization

Every name, number, and scenario in this repo is **fictional**. The structure is real — it was distilled from an operations layer that has run daily for months — but no real person, business, address, or credential appears anywhere. If you adapt your own setup into a template, run [`docs/sanitization-checklist.md`](docs/sanitization-checklist.md) before you publish.

## Author

By the Joyful Engineer · PMP （喜乐的工程师） — an engineer who runs his agents the way he runs a production line: on a schedule, with checklists, and with the numbers reported honestly.

## License

MIT © 2026 Guangyi Zhao — see [LICENSE](LICENSE).
