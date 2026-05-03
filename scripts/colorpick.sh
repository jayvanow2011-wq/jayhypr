#!/usr/bin/env bash
# Pick a color from screen, copy hex
COLOR=$(hyprpicker -a -f hex)
[ -n "$COLOR" ] && notify-send "Color picked" "$COLOR copied to clipboard"
