#!/bin/bash
# Usage: run_dosbox.sh <gamedir(containing STRONG/)> <outdir> <display> [exe]
# Starts DOSBox on a private Xvfb display. Original folder is never used directly.
set -e
mkdir -p "$2"; GD=$(readlink -f "$1"); OUT=$(readlink -f "$2"); DISP=$3; EXE=${4:-STRONG.EXE}
mkdir -p "$OUT"
cat > "$OUT/dosbox.conf" <<C
[sdl]
fullscreen=false
output=surface
usescancodes=false
autolock=false
[dosbox]
machine=svga_s3
memsize=16
captures=$OUT/cap
[render]
frameskip=0
aspect=false
scaler=none
[cpu]
core=normal
cputype=auto
cycles=fixed 10000
[mixer]
nosound=false
rate=22050
[midi]
mpu401=intelligent
mididevice=none
[sblaster]
sbtype=sb16
sbbase=220
irq=7
dma=1
hdma=5
oplmode=auto
[speaker]
pcspeaker=false
[dos]
xms=true
ems=true
umb=true
[autoexec]
mount c "$GD"
c:
cd STRONG
$EXE
C
mkdir -p "$OUT/cap"
Xvfb :$DISP -screen 0 800x600x24 >/dev/null 2>&1 &
echo $! > "$OUT/xvfb.pid"
sleep 1
DISPLAY=:$DISP SDL_AUDIODRIVER=dummy dosbox -conf "$OUT/dosbox.conf" -noconsole > "$OUT/dosbox.log" 2>&1 &
echo $! > "$OUT/dosbox.pid"
