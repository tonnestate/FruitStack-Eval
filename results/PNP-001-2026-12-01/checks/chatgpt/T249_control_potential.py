"""T249: program/trace-derived visit potentials. Uses original T246 simulator.
A permutation visit at t gives edge q(t)->q(next visit), labelled NOT.
Only active-to-active control transitions are used for static excursion analysis.
"""
from itertools import product
from collections import Counter, defaultdict
from T246_event_projection import trace

I=(0,1); N=(1,0)
def event_map(prog,s,ns,d):
    return tuple(b if (z==ns and e==d) else -1 for z,b,e in prog[2*s:2*s+2])

def potential(q,edges):
    adj=[[] for _ in range(q)]
    for a,b,w in edges:
        adj[a].append((b,w));adj[b].append((a,w))
    h=[None]*q
    for a in range(q):
        if h[a] is not None:continue
        h[a]=0;todo=[a]
        while todo:
            u=todo.pop()
            for v,w in adj[u]:
                b=h[u]^w
                if h[v] is None:h[v]=b;todo.append(v)
                elif h[v]!=b:return None
    return h

def static_edges(q,prog):
    moves={d:{(s,ns) for s in range(q) for ns,_,dd in prog[2*s:2*s+2] if ns<q and dd==d} for d in (-1,0,1)}
    ret={}
    for d in (-1,1):
        up=moves[d]; down=moves[-d]
        B={(s,s) for s in range(q)}|moves[0]
        while True:
            C=B|{(a,c) for a,b in B for bb,c in B if b==bb}|{(a,e) for a,b in up for bb,c in B for cc,e in down if b==bb and c==cc}
            if C==B:break
            B=C
        ret[d]={(a,c) for a,b in B for bb,c in down if b==bb}
    edges=set()
    for s in range(q):
        ns,b,d=prog[2*s]; ns1,b1,d1=prog[2*s+1]
        if ns>=q or (ns,d)!=(ns1,d1) or b==b1:continue
        for v in range(q):
            if (d==0 and v==ns) or (d!=0 and (ns,v) in ret[d]):edges.add((s,v,b))
    return edges

def analyze(q,prog,e):
    visits=defaultdict(list); M=[]
    for t,(p,s,a,b,d,ns,L) in enumerate(e):
        visits[p].append(t);M.append(event_map(prog,s,ns,d))
    all_edges=set(); per={}; live={}; checked=0; relevant=0; flips=0
    for p,ts in visits.items():
        edges=set(); le=set()
        for i,(u,v) in enumerate(zip(ts,ts[1:])):
            if M[u] in (I,N):
                edge=(e[u][1],e[v][1],int(M[u]==N));edges.add(edge)
                # Restrict to permutation runs that end in a guard before any constant reset.
                nxt=next((M[w] for w in ts[i+1:] if M[w] not in (I,N)),None)
                if nxt is not None and -1 in nxt:le.add(edge)
                flips+=M[u]==N
        per[p]=edges;live[p]=le;all_edges|=edges
    H=static_edges(q,prog);assert all_edges<=H
    hs=potential(q,H);hg=potential(q,all_edges);hp={p:potential(q,E) for p,E in per.items()}
    hl={p:potential(q,E) for p,E in live.items()}
    # Verify endpoint formula against every actual read, when full per-address potential exists.
    for p,ts in visits.items():
        h=hp[p]; base=0;first=0
        for i,t in enumerate(ts):
            if h is not None:
                assert e[t][2]==(base^h[e[ts[first]][1]]^h[e[t][1]])
                checked+=1
            if M[t] not in (I,N):base=e[t][3];first=i+1
    # Guard-only endpoint formula on maximal bijective segments; constants/tail unconstrained.
    for p,ts in visits.items():
        h=hl[p];base=0;first=0
        for i,t in enumerate(ts):
            if M[t] not in (I,N):
                if -1 in M[t] and h is not None:
                    assert M[t][base^h[e[ts[first]][1]]^h[e[t][1]]]>=0
                    relevant+=1
                base=e[t][3];first=i+1
    return (hs is not None,hg is not None,all(h is not None for h in hp.values()),all(h is not None for h in hl.values()),any(m==N for m in M),checked,relevant,flips), (H,all_edges,per,live)

def run():
    q=2;opts=[[(q,b,0),(q+1,b,0)]+[(s,w,d) for s,w,d in product(range(q),range(2),(-1,1))] for b in range(2)]
    counts=defaultdict(Counter);examples={}
    for prog in product(*(opts[i%2] for i in range(2*q))):
        e=trace(q,prog)
        if not e:continue
        (s,g,p,l,n,c,r,f),detail=analyze(q,prog,e)
        st=counts[len(e)];st.update(runs=1,static=s,global_trace=g,per_cell=p,guard_only=l,not_runs=n,not_static=n and s,not_global=n and g,not_cell=n and p,not_guard=n and l,reads=c,guards=r,revisited_flips=f)
        for name,cond in [('static_fail_cell_ok',not s and p and n),('cell_fail',not p),('guard_fail',not l),('cell_fail_guard_ok',not p and l)]:
            if cond and name not in examples:examples[name]=(prog,e,detail)
    for t,st in sorted(counts.items()):print(t,dict(st))
    print('TOTAL',dict(sum(counts.values(),Counter())))
    print('LONG',dict(sum((v for t,v in counts.items() if t>=4),Counter())))
    for name,e in examples.items():print('EXAMPLE',name,e)
    assert sum(s['runs'] for s in counts.values())==1522
def check_guard_potential(q,prog,steps):
    p=0;s=0;visits=defaultdict(list)
    for ns,d in steps:
        if not 0<=s<q:return False
        M=event_map(prog,s,ns,d)
        if M==(-1,-1):return False
        visits[p].append((s,M));p+=d;s=ns
    if s!=q:return False
    for seq in visits.values():
        edges=set(); pending=[]; guards=[]; base=0;first=seq[0][0]
        for i,(s,M) in enumerate(seq):
            if M in (I,N):
                if i+1<len(seq):pending.append((s,seq[i+1][0],int(M==N)))
                continue
            if -1 in M:
                edges.update(pending);guards.append((base,first,s,M))
            pending=[];base=next(b for b in M if b>=0)
            if i+1<len(seq):first=seq[i+1][0]
        h=potential(q,edges)
        if h is None:return False
        for base,first,s,M in guards:
            if M[base^h[first]^h[s]]<0:return False
    return True

def mutation_test():
    q=2;opts=[[(q,b,0),(q+1,b,0)]+[(s,w,d) for s,w,d in product(range(q),range(2),(-1,1))] for b in range(2)]
    nr=nm=0
    for prog in product(*(opts[i%2] for i in range(2*q))):
        e=trace(q,prog)
        if not e:continue
        steps=[(ns,d) for _,_,_,_,d,ns,_ in e];assert check_guard_potential(q,prog,steps);nr+=1
        for i,old in enumerate(steps):
            for new in product(range(q+2),(-1,0,1)):
                if new==old:continue
                bad=steps.copy();bad[i]=new
                assert not check_guard_potential(q,prog,bad);nm+=1
    print('guard-only verifier:',nr,'valid runs;',nm,'mutations rejected')
    # q0 toggles cell 0; q1 records whether the first pass has occurred;
    # q2 guards on 0, after two toggles. A genuine live odd self-loop.
    prog=((1,1,1),(1,0,1),(0,1,-1),(2,1,-1),(3,0,0),(4,1,0))
    e=trace(3,prog);assert e is not None
    res,details=analyze(3,prog,e);assert not res[3]
    assert not check_guard_potential(3,prog,[(ns,d) for _,_,_,_,d,ns,_ in e])
    print('3-state counterexample',e,'live edges',details[3])
if __name__=='__main__':
    run();mutation_test()
