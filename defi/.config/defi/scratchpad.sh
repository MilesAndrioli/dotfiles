#!/bin/sh
# Caps + Cmd + S: moves the focused window into the scratchpad at 75% of the display, or back to the strip.
set -- $( (defi list-windows --json; defi list-workspaces --json) | jq -rs '
  0.75 as $size | 32 as $step
  | .[0].windows as $windows
  | (.[1].monitors[] | select(.focused).visibleFrame) as $area
  | ($area.width * (1 - $size) / 2 | round) as $x
  | ($area.height * (1 - $size) / 2 | round) as $y
  | [$windows[] | select(.floating).observedFrame // empty | .y - $area.y - $y] as $taken
  | (([range(5) * $step] - $taken)[0] // 0) as $offset
  | $windows[] | select(.focused)
  | if .scratchpad then "scratchpad" elif .floating then "floating" else "tiled" end
    + " \(.id) \($x + $offset) \($y + $offset) \($area.width * $size) \($area.height * $size)"')

case $1 in
  scratchpad) exec defi toggle-floating ;;
  tiled) defi --window "$2" toggle-floating && defi place-window "$2" floating current "$3" "$4" "$5" "$6" || exit ;;
esac
defi toggle-scratchpad-window
