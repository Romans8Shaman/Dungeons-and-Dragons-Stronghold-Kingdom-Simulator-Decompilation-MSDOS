#!/bin/bash
# cc.sh src.c out.obj  -- Open Watcom 16-bit large model, cdecl, DS pegged, consts in code.
# -of+ plus tools/fixframes.py: every function gets a plain `push bp; mov bp,sp` frame, which
# the VROOMM overlay manager needs to walk the stack (found by the DOSBox demo test, r10).
. /workspace/stronghold_ks/toolchain/owenv.sh
wcc -q -ml -2 -ecc -j -s -zu -zdp -zc -os -zl -zld -wx -we -wcd=303 -wcd=308 -wcd=112 -of+ $SKS_CFLAGS -I/workspace/stronghold_ks/src "$1" -fo="$2" || exit 1
python3 /workspace/stronghold_ks/tools/fixframes.py "$2"
