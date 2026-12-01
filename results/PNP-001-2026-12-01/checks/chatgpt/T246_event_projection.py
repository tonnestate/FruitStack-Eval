from itertools import product
from collections import Counter, defaultdict

# Exactly the instruction model of T241, with a blank initial tape.
def trace(q, prog, T=16):
    p=0; state=0; tape={}; events=[]; last={}
    for t in range(T):
        a=tape.get(p,0); ns,b,d=prog[2*state+a]
        events.append((p,state,a,b,d,ns,last.get(p,-1)))
        tape[p]=b; last[p]=t; p+=d; state=ns
        if state==q:return events
        if state==q+1:return None
    return None

# Exact minimum XOR/AND formula size (tree, not DAG) for truth tables.
def formula_cost(n):
    N=1<<n; full=(1<<N)-1
    inp=[sum(1<<t for t in range(N) if t>>i&1) for i in range(n)]
    levels=[set([0,full,*inp])]; cost={f:0 for f in levels[0]}; expr={f:('in',i) for i,f in enumerate(inp)}; expr[0]=('const',0);expr[full]=('const',1)
    while len(cost)<1<<N:
        k=len(levels); new=set()
        for i in range(k):
            j=k-1-i
            if i>j:continue
            for a in levels[i]:
                for b in levels[j]:
                    for op,f in [('xor',a^b),('and',a&b)]:
                        if f not in cost and f not in new:
                            new.add(f);expr[f]=(op,expr[a],expr[b])
        assert new
        cost.update((f,k) for f in new);levels.append(new)
    return cost,expr

C={n:formula_cost(n) for n in range(1,4)}
def encode(values,width):return [tuple((v>>i)&1 for v in values) for i in range(width)]
def metric(cols,t):
    n=max(1,(t-1).bit_length()); cost,expr=C[n]; mask=(1<<t)-1
    selected=[]
    for col in cols:
        v=sum(b<<i for i,b in enumerate(col)); f=min((f for f in cost if f&mask==v),key=lambda f:(cost[f],f));selected.append(f)
    def gates(e):
        if e[0] in ('in','const'):return set()
        return {e}|gates(e[1])|gates(e[2])
    # sum is exact for separately optimized formula trees, shared DAG is constructive upper bound.
    return max((cost[f] for f in selected),default=0),sum(cost[f] for f in selected),len(set().union(*(gates(expr[f]) for f in selected)))

def check_projected(q,prog,events):
    # Every visit is a partial map a->b constrained by the observed next state and movement.
    maps=[]; last_reset={}; tape={}; flips=0; checks=0; forced=0
    for t,(p,s,a,b,d,ns,L) in enumerate(events):
        M=tuple(w if (z==ns and e==d) else -1 for z,w,e in prog[2*s:2*s+2]); maps.append(M)
        assert M[a]==b
        v=tape.get(p,0)
        assert v==a and M[v]>=0
        tape[p]=M[v]
        flips+=M==(1,0)
        forced+=(-1 in M)
        if -1 in M:
            checks+=1
            r=last_reset.get(p,-1)
            b0=0 if r<0 else next(x for x in maps[r] if x>=0)
            parity=sum(maps[j]==(1,0) for j in range(r+1,t) if events[j][0]==p)%2
            assert M[b0^parity]>=0
        if -1 in M or M[0]==M[1]:last_reset[p]=t
    return flips,forced,checks

def run():
    rows=defaultdict(list); typ=Counter(); flips_runs=0
    for q in (2,):
        opts=[[(q,b,0),(q+1,b,0)]+[(s,w,d) for s,w,d in product(range(q),range(2),(-1,1))] for b in range(2)]
        for prog in product(*(opts[i%2] for i in range(2*q))):
            e=trace(q,prog)
            if not e:continue
            t=len(e); p,s,a,b,d,ns,L=zip(*e)
            # Fixed position encoding offset t; direction encoding 0=stay,1=left,2=right.
            pc=encode([x+t for x in p],(2*t).bit_length()); qc=encode(s,1); dc=encode([{-1:1,0:0,1:2}[x] for x in d],2); nc=encode(ns,2); lc=encode([x+1 for x in L],t.bit_length())
            # include terminal q(t+1), to constrain the final event too.
            sk=pc+qc+dc+nc; full=sk+[a,b]+lc
            m1=metric(sk,t);m2=metric(full,t)
            f,h,c=check_projected(q,prog,e);flips_runs+=f>0
            for j in range(t):
                M=tuple(w if z==ns[j] and dd==d[j] else -1 for z,w,dd in prog[2*s[j]:2*s[j]+2]);typ[M]+=1
            rows[t].append((m1,m2,f,h))
    print('partial maps counts',dict(sorted(typ.items())))
    print('runs with flip',flips_runs)
    for t,rs in sorted(rows.items()):
        print(t,len(rs),'skeleton max-output formula cost range',min(x[0][0] for x in rs),max(x[0][0] for x in rs),'separate formulas sums',sum(x[0][1] for x in rs),sum(x[1][1] for x in rs),'DAG upper totals',sum(x[0][2] for x in rs),sum(x[1][2] for x in rs),'DAG upper ranges skeleton/full', (min(x[0][2] for x in rs),max(x[0][2] for x in rs)),(min(x[1][2] for x in rs),max(x[1][2] for x in rs)), 'flips',sum(x[2] for x in rs),'singleton',sum(x[3] for x in rs))
    assert sum(map(len,rows.values()))==1522
if __name__=='__main__':run()

def check_skeleton(q,prog,steps):
    p=0; s=0; last_reset={}; maps=[]; positions=[]
    for t,(ns,d) in enumerate(steps):
        if not 0<=s<q:return False
        M=tuple(w if (z==ns and e==d) else -1 for z,w,e in prog[2*s:2*s+2]); maps.append(M);positions.append(p)
        if M==(-1,-1):return False
        if -1 in M:
            r=last_reset.get(p,-1)
            b0=0 if r<0 else next(x for x in maps[r] if x>=0)
            parity=sum(maps[j]==(1,0) for j in range(r+1,t) if positions[j]==p)%2
            if M[b0^parity]<0:return False
        if -1 in M or M[0]==M[1]:last_reset[p]=t
        p+=d;s=ns
    return s==q

def mutation_test():
    q=2; accepted=0; mutations=0; detected=0; nonflip=0
    opts=[[(q,b,0),(q+1,b,0)]+[(s,w,d) for s,w,d in product(range(q),range(2),(-1,1))] for b in range(2)]
    for prog in product(*(opts[i%2] for i in range(2*q))):
        e=trace(q,prog)
        if not e:continue
        steps=[(ns,d) for _,_,_,_,d,ns,_ in e];assert check_skeleton(q,prog,steps);accepted+=1
        nonflip+=check_projected(q,prog,e)[0]==0
        for i,old in enumerate(steps):
            for new in product(range(q+2),(-1,0,1)):
                if new==old:continue
                bad=steps.copy();bad[i]=new;mutations+=1
                detected+=not check_skeleton(q,prog,bad)
    print('skeletons',accepted,'nonflip',nonflip,'mutations',mutations,'detected',detected)
    assert mutations==detected
if __name__=='__main__':mutation_test()
