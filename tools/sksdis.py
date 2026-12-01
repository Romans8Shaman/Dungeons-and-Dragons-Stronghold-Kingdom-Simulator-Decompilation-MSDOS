#!/usr/bin/env python3
# dis.py SEG:OFF [n]  - disassemble flat analysis image (segment values relative to load base 0)
import sys,struct,capstone
d=open('/workspace/stronghold_ks/analysis/STRONG_FLAT.EXE','rb').read()
hs=struct.unpack_from('<H',d,8)[0]*16; img=d[hs:]
s,o=[int(x,16) for x in sys.argv[1].split(':')]
n=int(sys.argv[2]) if len(sys.argv)>2 else 40
md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_16)
lin=s*16+o
for i,ins in enumerate(md.disasm(img[lin:lin+n*8],o)):
    if i>=n: break
    print('%04x:%04x  %-20s %s %s'%(s,ins.address,ins.bytes.hex(),ins.mnemonic,ins.op_str))
