#!/bin/bash
pkill -x wl-paste || true

cliphist list | tail -n +101 | cliphist delete

wl-paste --type text --watch cliphist store &
wl-paste --type image --watch cliphist store &
