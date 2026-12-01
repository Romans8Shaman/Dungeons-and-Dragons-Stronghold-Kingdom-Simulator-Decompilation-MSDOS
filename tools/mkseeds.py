#!/usr/bin/env python3
# Seed list: every overlay entry point + Borland prologues after a ret/pad.
import json,struct
o=json.load(open('analysis/overlays.json'))
d=open('analysis/STRONG_FLAT.EXE','rb').read()
hs=struct.unpack_from('<H',d,8)[0]*16; img=d[hs:]
seeds=set()
for ov in o['overlays']:
    for e in ov['entries']: seeds.add((0x1000+ov['flatseg'],e))
code=[(s,mx) for (s,mx,fl,mn) in o['segs'] if fl==1]
code+=[(ov['flatseg'],ov['codesize']) for ov in o['overlays']]
for s,sz in code:
    b=img[s*16:s*16+sz]
    for k in range(len(b)-3):
        if b[k:k+3]==b'\x55\x8b\xec' or (b[k]==0xc8 and b[k+3]==0):
            if k==0 or b[k-1] in (0xc3,0xcb,0xca,0xc2,0x90,0xe9,0xeb,0x00,0xcf):
                seeds.add((0x1000+s,k))
open('analysis/seeds.txt','w').write('\n'.join('%04x:%04x'%x for x in sorted(seeds)))
print(len(seeds),'seeds')
