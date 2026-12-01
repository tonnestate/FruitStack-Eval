import sys,os,random; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
src=open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'groetzsch.py')).read(); g={'__file__':os.path.abspath('groetzsch.py')}; exec(src[:src.index("print('graph")],g)
random.seed(4); n_col=bad=n_unc=hit=0
for _ in range(120):
    n=random.randint(6,10); m=round(random.uniform(1.5,2.6)*n)
    E=set()
    while len(E)<m:
        u,w=sorted(random.sample(range(n),2)); E.add((u,w))
    E=sorted(E); c=g['colorable'](n,E); r=g['nulla'](n,E)
    if c: n_col+=1; bad+=r
    else: n_unc+=1; hit+=r
print('3-colourable',n_col,'wrongly refuted',bad,'| non-3-colourable',n_unc,'refuted by NulLA d1',hit)
