# disrange.py SEG OFF END (r16z): disassemble the flat image in a range (hex).
import sys; sys.path.insert(0,'/workspace/stronghold_ks/tools'); import emu,capstone
seg,off,end=[int(x,16) for x in sys.argv[1:4]]
img=emu.image(); md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_16)
base=(emu.LB+seg)*16
for i in md.disasm(bytes(img[base+off:base+end]),off): print('%04x: %s %s'%(i.address,i.mnemonic,i.op_str))
