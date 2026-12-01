#!/bin/bash
# shot.sh <display> <out.png> : capture the 320x200 DOSBox client area
W=$(DISPLAY=:$1 xdotool search --class dosbox | head -1)
DISPLAY=:$1 import -window $W "$2" 2>/dev/null || DISPLAY=:$1 import -window root -crop 320x200+80+100 "$2"
