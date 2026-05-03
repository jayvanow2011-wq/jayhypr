#!/usr/bin/env bash
# Simple JSON output for waybar custom/media (alternative to playerctl format)
status=$(playerctl status 2>/dev/null)
[ -z "$status" ] && { echo '{"text":"","class":"none"}'; exit; }
art=$(playerctl metadata artist 2>/dev/null)
title=$(playerctl metadata title 2>/dev/null)
icon=""; [ "$status" = "Paused" ] && icon=""
printf '{"text":"%s %s — %s","class":"%s","tooltip":"%s"}\n' "$icon" "${art:-?}" "${title:-?}" "$status" "$status"
