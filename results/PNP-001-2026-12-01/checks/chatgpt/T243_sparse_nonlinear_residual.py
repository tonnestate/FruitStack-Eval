from collections import Counter
from itertools import product
import random

def coeff(mask,t,k):
    if k<0 or k>2*t:return 0
    d={0:1}
    for i in range(max(t.bit_length(),k.bit_length())+2):
        ds=[j for j in range(3) if mask>>j&1] if t>>i&1 else [0]
        b=k>>i&1
        nd={}
        for c,v in d.items():
            for j in ds:
                z=c+j-b
                if z>=0 and z%2==0:nd[z//2]=nd.get(z//2,0)^v
        d={c:v for c,v in nd.items() if v}
    return d.get(0,0)

def step_lin(row,mask):
    out=set()
    for p in row:
        for j in range(3):
            if mask>>j&1:out.symmetric_difference_update({p+j-1})
    return out

def step_rule(row,rule):
    if not row:return set()
    return {p for p in range(min(row)-1,max(row)+2) if rule>>((int(p-1 in row)<<2)|(int(p in row)<<1)|int(p+1 in row))&1}

checks=0
for mask in range(8):
    row={0}
    for t in range(65):
        for p in range(-t-1,t+2):
            assert coeff(mask,t,p+t)==(p in row),(mask,t,p)
            checks+=1
        row=step_lin(row,mask)
print('kernel checks',checks)
results=[]
for rule in range(0,256,2):
    row={0};counts=[0]*8;occupied=1
    for t in range(64):
        nxt=step_rule(row,rule)
        for mask in range(8):counts[mask]+=len(nxt^step_lin(row,mask))
        row=nxt;occupied+=len(row)
    results.append((rule,occupied,min(counts),counts.index(min(counts)),counts))
print('all rules',len(results),'hist',sorted(Counter(x[2] for x in results).items()))
for r in [18,30,60,90,110,126,150,184,204,254]:
    print('rule',next(x for x in results if x[0]==r))
print('small nonzero', [x[:4] for x in results if 0<x[2]<=16])
# independent reconstruction from true residual list, random addresses
random.seed(1234);checks=0
for rule,_,_,mask,_ in results:
    rows=[{0}]; E=[]
    for t in range(16):
        nxt=step_rule(rows[-1],rule)
        E.extend((t,p) for p in nxt^step_lin(rows[-1],mask)); rows.append(nxt)
    for _ in range(20):
        t=random.randrange(17); p=random.randrange(-t-1,t+2)
        v=coeff(mask,t,p+t)
        for u,q in E:
            if u<t:v^=coeff(mask,t-u-1,p-q+t-u-1)
        assert v==(p in rows[t]),(rule,t,p)
        checks+=1
print('reconstruction checks',checks)
# huge times: rule90, at t=2^m only two occupied cells
for m in [10,100,1000]:
    t=1<<m
    assert [coeff(5,t,p+t) for p in [-t,-t+1,0,t-1,t]]==[1,0,0,0,1]
print('huge t checks passed')
# Rule 126: exact residual positions, then addressed cell queries at large times.
row={0}; E=[]
for t in range(1024):
    nxt=step_rule(row,126); e=nxt^step_lin(row,5)
    expected={0} if ((t+2)&(t+1))==0 else set()
    assert e==expected,(t,e,expected)
    E.extend((t,p) for p in e); row=nxt
print('rule126 exact event list:',E)
def rule126_cell(t,p):
    v=coeff(5,t,p+t)
    for j in range(1,(t+1).bit_length()):
        u=(1<<j)-2
        if u<t:
            h=t-u-1
            v^=coeff(5,h,p+h)
    return v
row={0}; checks=0
for t in range(65):
    for p in range(-t-1,t+2):
        assert rule126_cell(t,p)==(p in row)
        checks+=1
    row=step_rule(row,126)
print('rule126 closed form checks:',checks)
for m in [10,100]:
    t=(1<<m)-1
    assert all(rule126_cell(t,p)==1 for p in [-t,-t+1,0,t-1,t])
    assert all(rule126_cell(t,p)==0 for p in [-t-1,t+1])
print('rule126 huge time checks passed')
