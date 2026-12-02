#!/usr/bin/env python3
"""showasm.py NAME... : disassemble a function from the flat image up to its first ret (r16z)."""
import sys; sys.path.insert(0,'/workspace/stronghold_ks/tools')
from retuse import MD, IMG
for n in sys.argv[1:]:
    sg,of=int(n[2:6],16),int(n[7:11],16); a=sg*16+of
    print('=====',n)
    for i in MD.disasm(bytes(IMG[a:a+0x200]),of):
        print('%04x: %s %s'%(i.address,i.mnemonic,i.op_str))
        if i.mnemonic in('retf','ret'): break
