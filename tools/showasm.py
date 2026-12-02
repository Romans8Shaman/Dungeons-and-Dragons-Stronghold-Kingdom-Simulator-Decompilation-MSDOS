#!/usr/bin/env python3
"""showasm.py NAME... : disassemble a function from the flat image (r16z). Linear listing
from the entry to the last instruction reached by recursive descent (tools/fnextent.py); it used to
stop at the first ret within 0x200 bytes, which cut off later code (x_4f37_0813)."""
import sys; sys.path.insert(0,'/workspace/stronghold_ks/tools')
from retuse import MD, IMG
import fnextent
for n in sys.argv[1:]:
    sg,of=int(n[2:6],16),int(n[7:11],16); a=sg*16+of
    r=fnextent.reach(n); end=r[-1] if r else of+0x200
    print('=====',n)
    for i in MD.disasm(bytes(IMG[a:a+end-of+16]),of):
        if i.address>end: break
        print('%04x: %s %s'%(i.address,i.mnemonic,i.op_str))
