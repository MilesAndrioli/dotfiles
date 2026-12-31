#!/bin/sh
# Caps + Space: toggles the scratchpad, with focus_follows_mouse off until the focus leaves it.
follow_mouse() { defi config set input.focus_follows_mouse "$1"; }

follow_mouse false
defi --wait --timeout 1 toggle-scratchpad
defi subscribe --event snapshot --event focus-changed |
  jq --unbuffered 'any(.window // .windows[]?; .focused and .scratchpad)' |
  while read -r inside; do
    "$inside" || { follow_mouse true; pkill -P $$; }
  done
