#!/bin/bash
# cc.sh src.c out.obj  -- Open Watcom 16-bit large model, cdecl, DS pegged, consts in code
. /workspace/stronghold_ks/toolchain/owenv.sh
exec wcc -q -ml -2 -ecc -j -s -zu -zdp -zc -os -zl -zld -wx -we -wcd=303 -wcd=308 -wcd=112 -I/workspace/stronghold_ks/src "$1" -fo="$2"
