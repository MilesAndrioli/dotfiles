#!/bin/sh
# Caps + M: switches the wheel modifier between trackpad ("none") and mouse ("cmd").
f="$HOME/.config/defi/config.toml"
if grep -q '^scroll_gesture_modifier = "none"' "$f"; then
  mod=cmd msg="Mouse mode"
else
  mod=none msg="Trackpad mode"
fi
sed -i '' "s/^scroll_gesture_modifier = .*/scroll_gesture_modifier = \"$mod\"/" "$f"
osascript -e "display notification \"$msg\" with title \"Defi\""
