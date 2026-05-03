#!/usr/bin/env bash
# Region screenshot to clipboard + file, with notification preview
DIR="$HOME/Pictures/Screenshots"; mkdir -p "$DIR"
FILE="$DIR/shot-$(date +%Y%m%d-%H%M%S).png"
grim -g "$(slurp)" "$FILE" && wl-copy < "$FILE"
notify-send -i "$FILE" "Screenshot" "Saved to $FILE"
