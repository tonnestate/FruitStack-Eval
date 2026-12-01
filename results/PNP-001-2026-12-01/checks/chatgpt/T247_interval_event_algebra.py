"""T246 extension: binary partial-map interval products; original model unchanged."""
from itertools import product
from collections import Counter, defaultdict
from T246_event_projection import trace, check_skeleton

I=(0,1); N=(1,0); Z=(-1,-1)
MAPS=list(product((-1,0,1), repeat=2))
def comp(g,f): return tuple(-1 if a<0 else g[a] for a in f)
def event_map(prog,s,ns,d):
    return tuple(w if z==ns and e==d else -1 for z,w,e in prog[2*s:2*s+2])
def word_product(w):
    g=I
    for f in w:g=comp(f,g)
    return g

def interval_from_actual(w,a,b):
    if not w:return I
    first=next((f for f in w if f not in (I,N)),None)
    if first is None:return (a^b,1^a^b)
    if -1 in first:return (b,-1) if a==0 else (-1,b)
    return (b,b)

def check_words():
    total=0
    for length in range(5):
        for w in product(MAPS,repeat=length):
            g=word_product(w)
            for a in (0,1):
                b=g[a]
                if b>=0:
                    assert interval_from_actual(w,a,b)==g
                    total+=1
    assert all(comp(h,comp(g,f))==comp(comp(h,g),f) for f,g,h in product(MAPS,repeat=3))
    return total

def root_check(q,prog,steps):
    p=0;s=0;words=defaultdict(list)
    for ns,d in steps:
        if not 0<=s<q:return False
        words[p].append(event_map(prog,s,ns,d));p+=d;s=ns
    return s==q and all(word_product(w)[0]>=0 for w in words.values())

def run():
    print('word/input tests',check_words())
    q=2;opts=[[(q,b,0),(q+1,b,0)]+[(s,w,d) for s,w,d in product(range(q),range(2),(-1,1))] for b in range(2)]
    stats=defaultdict(Counter);mut=det=0;types=Counter();count=0
    for prog in product(*(opts[i%2] for i in range(2*q))):
        e=trace(q,prog)
        if not e:continue
        count+=1;t=len(e);st=stats[t];st['runs']+=1
        steps=[(ns,d) for _,_,_,_,d,ns,_ in e];assert root_check(q,prog,steps)
        visits=defaultdict(list)
        for j,(p,s,a,b,d,ns,L) in enumerate(e):visits[p].append((j,event_map(prog,s,ns,d),a,b))
        st['positions']+=len(visits);st['events']+=t
        st['max_visits']=max(st['max_visits'],max(map(len,visits.values())))
        st['max_resets']=max(st['max_resets'],max(sum(m not in (I,N) for _,m,_,_ in w) for w in visits.values()))
        for w in visits.values():
            types[word_product([m for _,m,_,_ in w])]+=1
            for i in range(len(w)):
                for j in range(i+1,len(w)+1):
                    seq=[m for _,m,_,_ in w[i:j]]
                    assert interval_from_actual(seq,w[i][2],w[j-1][3])==word_product(seq)
                    st['intervals']+=1
        for i,old in enumerate(steps):
            for new in product(range(q+2),(-1,0,1)):
                if new==old:continue
                bad=steps.copy();bad[i]=new;mut+=1
                ok=root_check(q,prog,bad);assert ok==check_skeleton(q,prog,bad);det+=not ok
    print('accepted',count,'mutations',mut,'detected',det)
    for t,st in sorted(stats.items()):print(t,dict(st))
    print('root types',dict(sorted(types.items())))
if __name__=='__main__':run()
