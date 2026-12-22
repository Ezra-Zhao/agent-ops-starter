#!/usr/bin/env bash
# watchdog.sh — generic liveness guard skeleton (see pipelines/watchdog-pattern.md)
#
# Watches a job's JSON state file. If the progress counter stops advancing,
# relaunches the job via its start command. Silent when healthy; escalates
# (via ALERT_CMD) only when restarts are exhausted.
#
# Usage:
#   STATE_FILE=/path/to/state.json \
#   START_CMD="/path/to/start-job.sh" \
#   ./watchdog.sh
#
# Optional env:
#   STALE_SECONDS   heartbeat older than this = stalled        (default 900)
#   MAX_RESTARTS    restarts allowed per rolling hour          (default 3)
#   GUARD_STATE     guard's own bookkeeping file               (default /tmp/watchdog-guard.json)
#   ALERT_CMD       command run with one arg (the alert text)  (default: echo to stderr)
#
# Schedule this every ~5 minutes from cron or a systemd timer — a scheduler
# that does NOT share fate with the job it guards.

set -u

STATE_FILE="${STATE_FILE:?set STATE_FILE to the job state file}"
START_CMD="${START_CMD:?set START_CMD to the job (re)start command}"
STALE_SECONDS="${STALE_SECONDS:-900}"
MAX_RESTARTS="${MAX_RESTARTS:-3}"
GUARD_STATE="${GUARD_STATE:-/tmp/watchdog-guard.json}"
ALERT_CMD="${ALERT_CMD:-}"

now=$(date +%s)

alert() {
  local msg="$1"
  if [ -n "$ALERT_CMD" ]; then
    $ALERT_CMD "$msg" || true
  else
    echo "WATCHDOG ALERT: $msg" >&2
  fi
}

log() { echo "$(date -Iseconds) watchdog: $1"; }

# --- read job state -------------------------------------------------------
if [ ! -f "$STATE_FILE" ]; then
  alert "state file missing: $STATE_FILE (job never started?)"
  exit 1
fi

# Parse with python3 (present on most systems); fall back to treating the
# file mtime as the heartbeat if parsing fails.
read -r progress updated_epoch <<EOF
$(python3 - "$STATE_FILE" <<'PY' 2>/dev/null || echo "-1 0"
import json, sys, os, datetime
try:
    with open(sys.argv[1]) as f:
        s = json.load(f)
    ts = s.get("updated_at", "")
    try:
        epoch = int(datetime.datetime.fromisoformat(ts).timestamp())
    except Exception:
        epoch = int(os.path.getmtime(sys.argv[1]))
    print(s.get("progress", -1), epoch)
except Exception:
    print(-1, int(os.path.getmtime(sys.argv[1])))
PY
)
EOF

age=$(( now - updated_epoch ))

# --- guard bookkeeping ----------------------------------------------------
last_progress=-1
restarts_window=0
window_start=0
if [ -f "$GUARD_STATE" ]; then
  read -r last_progress restarts_window window_start <<EOF
$(python3 - "$GUARD_STATE" <<'PY' 2>/dev/null || echo "-1 0 0"
import json, sys
try:
    with open(sys.argv[1]) as f:
        g = json.load(f)
    print(g.get("last_progress", -1), g.get("restarts_window", 0), g.get("window_start", 0))
except Exception:
    print(-1, 0, 0)
PY
)
EOF
fi

# rolling one-hour restart window
if [ $(( now - window_start )) -ge 3600 ]; then
  restarts_window=0
  window_start=$now
fi

save_guard() {
  python3 - "$GUARD_STATE" "$progress" "$restarts_window" "$window_start" <<'PY'
import json, sys
with open(sys.argv[1], "w") as f:
    json.dump({"last_progress": int(sys.argv[2]),
               "restarts_window": int(sys.argv[3]),
               "window_start": int(sys.argv[4])}, f)
PY
}

# --- decide ---------------------------------------------------------------
if [ "$progress" != "$last_progress" ] && [ "$age" -lt "$STALE_SECONDS" ]; then
  # healthy: progress advancing and heartbeat fresh — stay silent
  save_guard
  exit 0
fi

if [ "$age" -lt "$STALE_SECONDS" ] && [ "$progress" = "$last_progress" ]; then
  # heartbeat fresh but counter flat: could be a legitimately slow unit.
  # Give it one stale window before acting.
  save_guard
  exit 0
fi

# stalled: heartbeat stale
if [ "$restarts_window" -ge "$MAX_RESTARTS" ]; then
  alert "job stalled (progress=$progress, heartbeat ${age}s old) and restart budget exhausted ($MAX_RESTARTS/h). Human needed."
  save_guard
  exit 1
fi

log "stalled (progress=$progress, heartbeat ${age}s old) — relaunching: $START_CMD"
restarts_window=$(( restarts_window + 1 ))
# shellcheck disable=SC2086
nohup bash -c "$START_CMD" >/dev/null 2>&1 &
save_guard
exit 0
