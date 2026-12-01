#!/usr/bin/env python3
# uniqframes.py dir -> list of (first_index, md5) for consecutive-distinct frames
import sys,glob,hashlib
from PIL import Image
prev=None; out=[]
for f in sorted(glob.glob(sys.argv[1]+'/fr/*.png')):
    h=hashlib.md5(Image.open(f).convert('RGB').tobytes()).hexdigest()
    if h!=prev: out.append((f.split('/')[-1],h)); prev=h
for x in out: print(*x)
