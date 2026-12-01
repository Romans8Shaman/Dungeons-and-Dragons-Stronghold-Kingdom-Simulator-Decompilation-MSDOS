#!/usr/bin/env python3
# stableseq.py dir [minrun] -> ordered list of frame hashes held for >= minrun consecutive grabs
import sys,glob,hashlib
from PIL import Image
mr=int(sys.argv[2]) if len(sys.argv)>2 else 3
hs=[hashlib.md5(Image.open(f).convert('RGB').tobytes()).hexdigest()[:10] for f in sorted(glob.glob(sys.argv[1]+'/fr/*.png'))]
out=[]; i=0
while i<len(hs):
    j=i
    while j<len(hs) and hs[j]==hs[i]: j+=1
    if j-i>=mr and (not out or out[-1]!=hs[i]): out.append(hs[i])
    i=j
print(' '.join(out))
