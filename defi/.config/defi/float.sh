#!/bin/sh
# Floats the focused window at 75% of the display, or tiles it again; "scratchpad" also moves it there.
set -- "$1" $( (defi list-windows --json; defi list-workspaces --json) | jq -rs '
  0.75 as $size | 32 as $step
  | .[0].windows as $windows
  | ($windows[] | select(.focused)) as $w
  | (.[1] | .. | objects | select(.focused == true and .visibleFrame) | .visibleFrame) as $a
  | ($a.width * (1 - $size) / 2 | round) as $x
  | ($a.height * (1 - $size) / 2 | round) as $y
  | [$windows[] | select(.floating) | .observedFrame // empty | .y - $a.y - $y] as $taken
  | (([range(5) * $step] - $taken)[0] // 0) as $offset
  | if $w.scratchpad then "scratchpad" elif $w.floating then "floating" else "tiled" end
  | "\(.) \($w.id) \($x + $offset) \($y + $offset) \($a.width * $size) \($a.height * $size)"')
mode=$1 kind=$2 id=$3

if [ "$kind" = tiled ]; then
  defi --window "$id" toggle-floating && defi place-window "$id" floating current "$4" "$5" "$6" "$7" || exit
elif [ "$mode $kind" != "scratchpad floating" ]; then
  exec defi toggle-floating
fi
[ "$mode" != scratchpad ] || defi toggle-scratchpad-window
