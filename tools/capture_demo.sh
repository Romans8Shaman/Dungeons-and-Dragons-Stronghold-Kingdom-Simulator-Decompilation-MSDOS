#!/bin/bash
# capture_demo.sh <gamedir> <outdir> <display> <seconds>
# Boots, accepts saved config (Enter), records DOSBox ZMBV video of the attract demo.
set -e
cd /workspace/stronghold_ks
tools/run_dosbox.sh "$1" "$2" "$3"
sleep 5
W=$(DISPLAY=:$3 xdotool search --class dosbox | head -1)
DISPLAY=:$3 xdotool key --window $W ctrl+alt+F5
sleep 1
DISPLAY=:$3 xdotool key --window $W Return
sleep "$4"
DISPLAY=:$3 xdotool key --window $W ctrl+alt+F5
sleep 2
kill $(cat "$2/dosbox.pid") 2>/dev/null || true
sleep 1
kill $(cat "$2/xvfb.pid") 2>/dev/null || true
ls -la "$2/cap"
