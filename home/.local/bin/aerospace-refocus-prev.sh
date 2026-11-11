#!/bin/bash
# Restores focus to the window the user was in before a Chrome window appeared.
#
# Invoked from Chrome's `[[on-window-detected]]`. Reads the window id recorded
# by aerospace-remember-focus.sh (via `on-focus-changed`).
#
# The retry loop matters: macOS activates Chrome asynchronously, *after*
# AeroSpace fires on-window-detected, so a single immediate `focus` call gets
# overridden. We re-assert focus a few times over ~1s and stop as soon as it
# sticks.
#
# Logs to /tmp/aerospace-refocus-prev.log — tail it to debug.

LOG="/tmp/aerospace-refocus-prev.log"
log() { printf '%s %s\n' "$(date '+%H:%M:%S')" "$*" >>"$LOG"; }

STATE="/tmp/aerospace-last-focus"
AS="/opt/homebrew/bin/aerospace"

if [ ! -f "$STATE" ]; then
  log "skip: no $STATE yet"
  exit 0
fi

prev="$(cat "$STATE")"
if [ -z "$prev" ]; then
  log "skip: $STATE empty"
  exit 0
fi

for delay in 0 0.15 0.3 0.3 0.3; do
  [ "$delay" != "0" ] && sleep "$delay"

  "$AS" focus --window-id "$prev" 2>>"$LOG" || {
    log "give up: window $prev no longer focusable"
    exit 0
  }

  # Confirm it stuck before exiting, otherwise let the loop re-assert.
  sleep 0.1
  now="$("$AS" list-windows --focused --format '%{window-id}' 2>/dev/null)"
  if [ "$now" = "$prev" ]; then
    log "restored focus to $prev"
    exit 0
  fi
done

log "warn: focus kept bouncing back from $prev"
