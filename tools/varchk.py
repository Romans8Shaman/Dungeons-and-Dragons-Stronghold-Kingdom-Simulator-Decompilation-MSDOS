import sys,glob,hashlib
from PIL import Image
for d in sys.argv[1:]:
    hs=[hashlib.md5(Image.open(f).convert('RGB').tobytes()).hexdigest()[:10] for f in sorted(glob.glob(d+'/fr/*.png'))]
    out={}
    for i,h in enumerate(hs):
        if h in ('f2f583afd3','f03194d6dd','020ebdadb6'): out.setdefault(h,[]).append(i)
    print(d,{k:(v[0],len(v)) for k,v in out.items()})
