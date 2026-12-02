#!/usr/bin/env python3
"""demo_cmp.py RUNDIR... (r16z): timing-tolerant game-test check. For each reference screen in
runs/ctl.seq (screens held >= 3 grabs in the original-EXE run), look for the identical frame in the
run's raw grabs, in order, held for ANY number of grabs (>= 1). A screen that is present but held for
only 1-2 grabs is a grab-phase/timing shift, not a content change; a screen that never appears is a
real difference. Prints, per run: found/total, the screens never seen, and those seen only briefly."""
import sys,glob,hashlib
from PIL import Image
ref=open('/workspace/stronghold_ks/runs/ctl.seq').read().split()
for d in sys.argv[1:]:
    hs=[hashlib.md5(Image.open(f).convert('RGB').tobytes()).hexdigest()[:10] for f in sorted(glob.glob(d+'/fr/*.png'))]
    runs=[];i=0
    while i<len(hs):
        j=i
        while j<len(hs) and hs[j]==hs[i]: j+=1
        runs.append((hs[i],i,j-i)); i=j
    k=0; found=0; missing=[]; brief=[]
    for h in ref:
        m=k
        while m<len(runs) and runs[m][0]!=h: m+=1
        if m<len(runs):
            found+=1
            if runs[m][2]<3: brief.append('%s@%d x%d'%(h,runs[m][1],runs[m][2]))
            k=m+1
        else: missing.append(h)
    print('%s: %d/%d reference screens in order; never seen: %s; held <3 grabs: %s'%(d,found,len(ref),missing or '-',brief or '-'))
