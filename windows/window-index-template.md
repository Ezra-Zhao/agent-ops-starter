# Window Index (Template) — the master map of topic windows

Work is split into **topic windows**: one durable workspace per line of work, each with its own INDEX, its own jobs, and its own open items. The main window routes and decides; it does not hoard detail.

## Clusters & windows

### <Cluster A — e.g. Content>

- **<Window name>** — `<window id or path>` — owns: <the line of work>. Jobs: <job names>. Open items live in its INDEX.
- **<Window name>** — `<window id or path>` — owns: <...>. Jobs: <...>.

### <Cluster B — e.g. Business>

- **<Window name>** — `<window id or path>` — owns: <...>. Jobs: <...>.

## Rules

1. Every window has an INDEX file (see [`window-INDEX-template.md`](window-INDEX-template.md)); a window without an INDEX doesn't exist yet.
2. New work lands in the window that owns its topic. If no window owns it, ask the owner before creating one — don't silently accumulate orphan work in the main window.
3. This map is the single source for "which window owns what". When ownership changes, change it here the same day.
4. Jobs are listed under their owner window; a job with no owner window is a job that will silently die.
