#!/usr/bin/env python3
import json,collections,sys
c=collections.Counter(); comp=collections.Counter(); diffs=[]
for l in open(sys.argv[1]):
    try: j=json.loads(l)
    except: c['bad-line']+=1; continue
    if 'skip' in j: c['skip:'+j['skip'].split(':')[0]]+=1
    elif j['stage']=='test':
        try: r=json.loads(j['r'])
        except: c['test-crash']+=1; diffs.append((j['name'],j['r'][:200])); continue
        ok=r['res']['DIFF']==0 and r['res']['ok']>0
        c['PASS' if ok else ('DIFF' if r['res']['DIFF'] else 'noOK')]+=1
        if not ok: diffs.append((j['name'],str(r)[:200]))
    elif j['stage']=='compile':
        c['compile']+=1; comp[j['err'].split('\n')[0].split(': ',1)[-1][:60]]+=1
    else: c[j['stage']]+=1
print(c, sum(c.values()))
if '-v' in sys.argv:
    print(comp.most_common(15))
    for d in diffs[:30]: print(d)
