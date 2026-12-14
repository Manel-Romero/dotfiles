#!/bin/sh
if pkill -SIGINT wf-recorder 2>/dev/null; then
    exit 0
fi

g=$(slurp) || exit 0
[ -n "$g" ] || exit 0

mkdir -p "$HOME/Videos"
out="$HOME/Videos/video_$(date +%Y%m%d_%H%M%S).mp4"

wf-recorder -g "$g" -f "$out" && notify-send "Grabación guardada" "${out##*/}"
