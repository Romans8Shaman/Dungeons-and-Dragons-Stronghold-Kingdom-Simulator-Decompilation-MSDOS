#!/bin/bash
# key.sh <display> <key...>  send keys to the DOSBox window
D=$1; shift
W=$(DISPLAY=:$D xdotool search --class dosbox | head -1)
for k in "$@"; do DISPLAY=:$D xdotool key --window $W --delay 120 "$k"; sleep 0.3; done
