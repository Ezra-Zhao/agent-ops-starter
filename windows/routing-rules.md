# Main-Window Routing Rules （主窗分发规则）

The main window is for decisions, conclusions, and true urgencies. Everything else lives in its topic window. These rules keep it that way.

## Routing

1. **Anything said in the main window gets routed.** A request, a question, or a passing mention that belongs to a topic window is forwarded to that window to be worked and answered there. The main window keeps a one-line pointer: "moved to <window>".
2. **No matching window → ask first.** If a topic has no window, ask the owner whether to create one. Don't invent a window unilaterally, and don't leave the item rotting in the main window either.
3. **Results flow back as one line.** A window reports its outcome to the main window as a single summary line (plus a link); the detail stays in the window.
4. **Owner-only steps get batched.** Items that truly need the owner personally (payment, signature, real-name verification, a phone-only code) are collected into a single "needs you" list and surfaced in batches — prepared so each item is one tap — instead of dripping one at a time. Time-critical items (expiring codes, hard deadlines) escalate immediately, not in the batch.
5. **Cancelled steps are announced as cancelled.** When new evidence removes a step the owner was asked to take, tell them it's void the moment you know — don't let them act on a stale ask.

## What stays in the main window

- Decisions only the owner can make, presented with real options.
- Cross-window conflicts and priority calls.
- True urgencies: high loss if missed, expiring within hours.
- The daily roll-up: one numbered inventory across windows (see the reporting format in [`rules/AGENTS.template.md`](../rules/AGENTS.template.md)).
