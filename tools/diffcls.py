#!/usr/bin/env python3
"""diffcls.py RUN.jsonl : classify DIFF results by first differing key; list names per class"""
import json,sys,re,collections
c=collections.defaultdict(list)
for l in open(sys.argv[1]):
    try: j=json.loads(l)
    except: continue
    if j.get('stage')!='test': continue
    try: r=json.loads(j['r'])
    except: c['crash'].append(j['name']); continue
    if r['res']['DIFF']==0 and r['res']['ok']>0: continue
    f=r.get('first') or ''
    ks=re.findall(r"\('(\w+)'",f.split('], [',1)[1] if '], [' in f else f)
    k='+'.join(sorted(set(ks))) or ('noOK' if r['res']['ok']==0 else '?')
    c[k].append('%s(%d/%d)'%(j['name'],r['res']['DIFF'],r['res']['DIFF']+r['res']['ok']))
for k,v in sorted(c.items(),key=lambda x:-len(x[1])): print(len(v),k,' '.join(v[:8]))
