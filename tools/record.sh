#!/bin/bash
# record.sh <gamedir> <outdir> <display> <seconds> : boot, Enter, grab client area ~4 fps
cd /workspace/stronghold_ks
tools/run_dosbox.sh "$1" "$2" "$3"
sleep 5
tools/key.sh "$3" Return
mkdir -p "$2/fr"
W=$(DISPLAY=:$3 xdotool search --class dosbox | head -1)
end=$((SECONDS+$4)); i=0
while [ $SECONDS -lt $end ]; do
  DISPLAY=:$3 import -window $W "$2/fr/$(printf %05d $i).png" 2>/dev/null; i=$((i+1)); sleep 0.2
done
kill $(cat "$2/dosbox.pid") 2>/dev/null; sleep 1; kill $(cat "$2/xvfb.pid") 2>/dev/null
echo frames $i
