#!/usr/bin/env bash
# Usage: run.sh <built waylandpopup>
# Runs the program in a private, invisible KWin and checks the Wayland protocol:
# each window shown at the caret must be an xdg_popup anchored where asked.
# Needs kwin_wayland and dbus-run-session. Exit status 0 means pass.
set -u
PROG="$(readlink -f "$1")"
HERE="$(cd "$(dirname "$0")" && pwd)"
OUT="$(mktemp -d)"
# a Wayland socket path has to be short
export XDG_RUNTIME_DIR="$(mktemp -d "/run/user/$(id -u)/wlt.XXXXXX")"
trap 'rm -rf "$OUT" "$XDG_RUNTIME_DIR"' EXIT
unset WAYLAND_DISPLAY DISPLAY
export QT_NO_XDG_DESKTOP_PORTAL=1 PROG OUT

timeout -k 5 60 dbus-run-session --config-file="$HERE/bus.conf" -- bash -c '
  kwin_wayland --virtual --socket wl-test --no-lockscreen --no-global-shortcuts >/dev/null 2>&1 &
  K=$!
  for i in $(seq 100); do [ -S "$XDG_RUNTIME_DIR/wl-test" ] && break; sleep 0.1; done
  WAYLAND_DISPLAY=wl-test QT_QPA_PLATFORM=wayland WAYLAND_DEBUG=1 timeout -s KILL 20 "$PROG" 2>"$OUT/proto.log"
  echo $? > "$OUT/status"
  kill $K; wait $K 2>/dev/null
'

STATUS="$(cat "$OUT/status" 2>/dev/null)"
# 1 means one of the program's own checks failed, reported above
case "$STATUS" in 0|1) ;; *) echo "FAIL: program did not finish (status $STATUS)"; exit 1;; esac

# the protocol lines between one marker and the next
section() { awk -v m="PROBE $1" '$0==m{on=1;next} /^PROBE /{on=0} on' "$OUT/proto.log"; }

FAILED=$STATUS
for s in completion hint completion-again hint-over-completion; do
  lines="$(section $s)"
  if ! grep -q 'get_popup(' <<<"$lines"; then
    echo "FAIL: $s is not a popup"; FAILED=1
  elif ! grep -qE 'set_anchor_rect\(100, 150,' <<<"$lines"; then
    echo "FAIL: $s is not anchored at 100,150: $(grep -oE 'set_anchor_rect\([^)]*\)' <<<"$lines" | head -1)"; FAILED=1
  elif grep -q 'get_toplevel(' <<<"$lines"; then
    echo "FAIL: $s also created a top-level window"; FAILED=1
  else
    echo "pass: $s"
  fi
done
exit $FAILED
