#!/bin/bash
# Records the id of the currently focused window, unless it belongs to an app
# we want to "skip over" (Chrome, used only for agent testing).
#
# Invoked from `on-focus-changed`. The recorded id is what
# aerospace-refocus-prev.sh restores when a Chrome window steals focus.
#
# Because we never record Chrome, the state file always holds the last window
# the *user* was actually working in.

STATE="/tmp/aerospace-last-focus"
SKIP_BUNDLE="com.google.Chrome"

# AeroSpace 0.20.3-Beta has no `list-windows --window-id`, so ask for the
# focused window directly.
read -r wid bundle <<<"$(aerospace list-windows --focused \
  --format '%{window-id} %{app-bundle-id}' 2>/dev/null)"

[ -z "$wid" ] && exit 0
[ "$bundle" = "$SKIP_BUNDLE" ] && exit 0

printf '%s\n' "$wid" >"$STATE"
