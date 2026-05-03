#!/usr/bin/env bash
# Random wallpaper from ~/Pictures/Wallpapers with smooth swww transition
DIR="$HOME/Pictures/Wallpapers"
PIC=$(find "$DIR" -type f \( -iname '*.jpg' -o -iname '*.png' -o -iname '*.jpeg' \) | shuf -n1)
[ -z "$PIC" ] && exit 0
swww img "$PIC" --transition-type grow --transition-pos center --transition-duration 1.2
