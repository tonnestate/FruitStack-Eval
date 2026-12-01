import itertools as it, collections as co, time, csv, json, math
from fractions import Fraction

# Fixed deterministic machine: binary increment on little-endian tape, with L/# markers.
# Carry C: 0 -> 1,left,R; 1 -> 0,right,C; # -> ACCEPT.
# Return R: bit -> left,R; L -> right,C. ACCEPT absorbing.
def simulate(bits,T):
    b=list(bits); h=1; q='C'; accept_at=None
    for t in range(1,T+1):
        if q=='A': continue
        if q=='C':
            if h==len(b)+1: q='A'; accept_at=t
            elif b[h-1]: b[h-1]=0; h+=1
            else: b[h-1]=1; h-=1; q='R'
        elif h==0: h=1; q='C'
        else: h-=1
    return int(q=='A'),accept_at

class Builder:
    def __init__(self):
        self.n=0; self.rows=[]; self.gates=0; self.neg={}
        self.F,self.T=self.var(),self.var(); a,b,d=[self.var() for _ in range(3)]
        self.E(a,b,self.F); self.E(a,b,d); self.E(self.F,d,self.T)
    def var(self): self.n+=1; return self.n-1
    def E(self,a,b,c): self.rows.append(tuple(sorted((a,b,c))))
    def eq(self,x,y):
        if x==y:return
        a,b=self.var(),self.var(); self.E(x,a,b); self.E(y,a,b)
    def NOT(self,x):
        if x not in self.neg:
            y=self.var();self.E(x,y,self.F);self.neg[x]=y;self.neg[y]=x;self.gates+=1
        return self.neg[x]
    def AND(self,a,b):
        z,u,v,w=[self.var() for _ in range(4)]; self.E(self.NOT(a),z,u);self.E(self.NOT(b),z,v);self.E(u,v,w);self.gates+=1;return z
    def OR(self,a,b):return self.NOT(self.AND(self.NOT(a),self.NOT(b)))
    def XOR(self,a,b):return self.OR(self.AND(a,self.NOT(b)),self.AND(self.NOT(a),b))
    def pin(self,x,val):self.eq(x,self.T if val else self.F)

def encode(bits,T,want):
    m=len(bits); B=Builder(); x=[None]+[B.var() for _ in bits]+[None]
    for v,val in zip(x[1:-1],bits): B.pin(v,val)
    C=[B.F]+[B.var() for _ in range(m+1)];R=[B.var() for _ in range(m+1)]+[B.F];a=B.var()
    for j in range(1,m+2): B.pin(C[j],int(j==1))
    for j in range(m+1): B.pin(R[j],0)
    B.pin(a,0)
    for t in range(T):
        right=[None]+[B.AND(C[j],x[j]) for j in range(1,m+1)]
        left=[None]+[B.OR(R[j],B.AND(C[j],B.NOT(x[j]))) for j in range(1,m+1)]
        x2=[None]+[B.XOR(x[j],C[j]) for j in range(1,m+1)]+[None]
        C2=[B.F,R[0]]+right[1:];R2=left[1:]+[B.F,B.F]
        a=B.OR(a,C[m+1]); x,C,R=x2,C2,R2
    B.pin(a,want)
    # Bound variable occurrences by copying every occurrence and joining copies in a chain.
    rows=[]; occ=co.defaultdict(list); n=0
    for row in B.rows:
        q=[]
        for v in row: occ[v].append(n);q.append(n);n+=1
        rows.append(tuple(q))
    for vs in occ.values():
        for u,v in zip(vs,vs[1:]):
            rows.extend([tuple(sorted((u,n,n+1))),tuple(sorted((v,n,n+1)))]);n+=2
    return rows,n,B.gates

def ident(rows,n):
    par=list(range(n)); merges=0; rounds=0
    def root(x):
        while par[x]!=x:par[x]=par[par[x]];x=par[x]
        return x
    while True:
        seen={}; old=merges;rounds+=1
        for row in rows:
            row=tuple(sorted(root(x) for x in row))
            for i in range(3):
                key=row[:i]+row[i+1:];v=root(row[i])
                if key in seen:
                    w=root(seen[key]);v=root(v)
                    if w!=v:par[max(w,v)]=min(w,v);merges+=1
                else:seen[key]=v
        rows=sorted(set(tuple(sorted(root(x) for x in r)) for r in rows))
        if old==merges:return rows,merges,rounds

def cols(rows):
    out=co.defaultdict(dict)
    for i,(r,b) in rows.items():
        for v,a in r.items():out[v][i]=a
    return out

def modular(rows):
    return {i:({v:a%3 for v,a in co.Counter(r).items() if a%3},1) for i,r in enumerate(rows)}

def twins(rows):
    eliminated=0; steps=0; zero=0
    while True:
        cc=cols(rows); groups=co.defaultdict(list)
        for v,d in cc.items():
            k=min(d);a=d[k]; groups[tuple(sorted((j,b*a%3) for j,b in d.items()))].append(v)
        # All one-row twin groups can be contracted in one pass, as their free
        # directions are distinct coordinate axes in the row space.
        unitrows={next(iter(cc[g[0]])) for g in groups.values() if len(g)>=2 and len(cc[g[0]])==1}
        if unitrows:
            for i in unitrows: rows.pop(i)
            eliminated+=len(cc)-len(cols(rows));steps+=len(unitrows)
            continue
        group=next((g for g in groups.values() if len(g)>=2),None)
        if group is None:return rows,eliminated,steps
        p=group[0]; d=cc[p]; i=min(d); r,b=rows.pop(i); a=r[p]
        for j,c in d.items():
            if j==i:continue
            s,t=rows[j]; fac=c*a%3
            for v,w in r.items():
                value=(s.get(v,0)-fac*w)%3
                if value:s[v]=value
                else:s.pop(v,None)
            rows[j]=(s,(t-fac*b)%3)
        # all columns in group vanish from remaining rows by the pivot operation.
        eliminated+=len(group); steps+=1

def triple(rows):
    # Search for a weight-3 kernel vector: two columns sharing a row, their sum/difference proportional to a third.
    cc=cols(rows); sig={}
    for v,d in cc.items():
        a=d[min(d)];sig[tuple(sorted((j,b*a%3) for j,b in d.items()))]=(v,a)
    tested=set()
    for r,_ in rows.values():
        for a,b in it.combinations(sorted(r),2):
            if (a,b) in tested:continue
            tested.add((a,b))
            for beta in (1,2):
                d={j:(cc[a].get(j,0)+beta*cc[b].get(j,0))%3 for j in cc[a].keys()|cc[b].keys()};d={j:v for j,v in d.items() if v}
                if not d:continue
                f=d[min(d)]; hit=sig.get(tuple(sorted((j,v*f%3) for j,v in d.items())))
                if hit:
                    c,g=hit
                    if c not in (a,b):return (a,b,c),(1,beta,(-f*g)%3),len(tested)
    # Fallback: Gaussian elimination on columns with sparse provenance.
    # First bounded-support dependent column gives an exact kernel direction.
    piv={}
    for v,d in sorted(cc.items(),key=lambda x:(len(x[1]),x[0])):
        d=dict(d); p={v:1}
        while d:
            j=min(d);a=d[j]
            if j not in piv:
                if a==2:d={k:b*2%3 for k,b in d.items()};p={k:b*2%3 for k,b in p.items()}
                piv[j]=(d,p);break
            e,q=piv[j]
            for dst,src in ((d,e),(p,q)):
                for k,b in src.items():
                    c=(dst.get(k,0)-a*b)%3
                    if c:dst[k]=c
                    else:dst.pop(k,None)
            if len(p)>8:break
        if not d and 3<=len(p)<=8:return tuple(p),tuple(p.values()),len(tested)
    return None,None,len(tested)

def local_transfers(rows):
    # Exact Boolean consequences of the original integer rows: F2/F3 modular checks,
    # rational/integer range checks. Fixed-point, without unrestricted Gauss closure.
    incident=co.defaultdict(list)
    for i,r in enumerate(rows):
        for v in set(r):incident[v].append(i)
    q=co.deque(range(len(rows))); queued=set(q); known={}; counts=co.Counter(); conflict=False
    while q:
        i=q.popleft();queued.discard(i); r=co.Counter(rows[i]); unknown=[v for v in r if v not in known]; rhs=1-sum(a*known[v] for v,a in r.items() if v in known)
        if not unknown:
            if rhs: conflict=True;break
            continue
        # All rows are original Exact-One equations, at most three distinct variables.
        tuples=list(it.product((0,1),repeat=len(unknown)))
        for label,p in [('F2',2),('F3',3),('QZ',None)]:
            valid=[t for t in tuples if ((sum(r[v]*x for v,x in zip(unknown,t))-rhs)%p==0 if p else sum(r[v]*x for v,x in zip(unknown,t))==rhs)]
            if not valid:counts[label+'_conflict']+=1;conflict=True;break
            for j,v in enumerate(unknown):
                vals={t[j] for t in valid}
                if len(vals)==1:
                    val=next(iter(vals))
                    if v in known and known[v]!=val:conflict=True;break
                    if v not in known:
                        known[v]=val;counts[label]+=1
                        for k in incident[v]:
                            if k not in queued:q.append(k);queued.add(k)
            if conflict:break
        if conflict:break
    return known,counts,conflict

def csp_solve(rows,known,kern):
    stats={"buckets":0,"bucket_max_arity":0,"bucket_max_tuples":0,"branches":0}
    cc=cols(rows); dom={v:{1,2} for v in cc}; table=[]; triple_vars=set(); removed=None
    if kern[0]:
        vs,coefs,_=kern;removed=vs[0];triple_vars=set(vs)
        # Gauge z'_a=0; all other support coordinates now range over F3.
        dom.pop(removed)
        for v in vs[1:]:dom[v]=set(range(3))
        table.append((vs[1:],[u for u in it.product(range(3),repeat=len(vs)-1) if len({0}|{x*b%3 for x,b in zip(u,coefs[1:])})<3]))
    for v,val in known.items():
        if v in dom and v not in triple_vars:dom[v]={val+1}
    maxarity=0
    for r,rhs in rows.values():
        vs=tuple(v for v in r if v!=removed);maxarity=max(maxarity,len(vs))
        # Substitute singleton coordinates before table creation.
        fixed=[v for v in vs if len(dom[v])==1];rhs=(rhs-sum(r[v]*next(iter(dom[v])) for v in fixed))%3;vs=tuple(v for v in vs if v not in fixed)
        if len(vs)>12:return None,len(dom),maxarity,None,None,stats
        ts=[t for t in it.product(*(sorted(dom[v]) for v in vs)) if sum(r[v]*z for v,z in zip(vs,t))%3==rhs]
        if not ts:return False,len(dom),maxarity,0,0,stats
        if vs:table.append((vs,ts))
    # Exhaust all buckets with <= 3 distinct remaining neighbors. This is
    # exact existential projection, not a complete polynomial-calculus hull.
    tab=dict(enumerate((vs,set(ts)) for vs,ts in table));nextid=len(tab)
    incidence=co.defaultdict(set)
    for i,(vs,ts) in tab.items():
        for v in vs:incidence[v].add(i)
    queue=co.deque(sorted(dom));inq=set(queue)
    while queue:
        v=queue.popleft();inq.discard(v)
        if v not in dom:continue
        ids=incidence[v];neighbors=sorted(set().union(*(set(tab[i][0]) for i in ids))-{v}) if ids else []
        if len(neighbors)>3:continue
        idx={w:j for j,w in enumerate(neighbors)};out=set()
        for tup in it.product(*(sorted(dom[w]) for w in neighbors)):
            if any(all(tuple(x if w==v else tup[idx[w]] for w in tab[i][0]) in tab[i][1] for i in ids) for x in dom[v]):out.add(tup)
        if not out:return False,len(dom),maxarity,0,0,stats
        for i in list(ids):
            vs,_=tab.pop(i)
            for w in vs:incidence[w].discard(i)
        incidence.pop(v,None);del dom[v];stats['buckets']+=1
        stats['bucket_max_arity']=max(stats['bucket_max_arity'],len(neighbors));stats['bucket_max_tuples']=max(stats['bucket_max_tuples'],len(out))
        if len(out)<math.prod(len(dom[w]) for w in neighbors):
            tab[nextid]=(tuple(neighbors),out)
            for w in neighbors:incidence[w].add(nextid)
            nextid+=1
        for w in neighbors:
            if w not in inq:queue.append(w);inq.add(w)
    table=list(tab.values());inc=co.defaultdict(list)
    for i,(vs,ts) in enumerate(table):
        for v in vs:inc[v].append(i)
    def propagate(d,initial,trail):
        q=co.deque(initial);queued=set(initial)
        while q:
            i=q.popleft();queued.discard(i);vs,ts=table[i];valid=[t for t in ts if all(x in d[v] for v,x in zip(vs,t))]
            if not valid:return False
            for j,v in enumerate(vs):
                new={t[j] for t in valid}
                if new!=d[v]:
                    trail.append((v,d[v]));d[v]=new
                    for k in inc[v]:
                        if k not in queued:q.append(k);queued.add(k)
        return True
    trail=[]
    if not propagate(dom,range(len(table)),trail):return False,len(dom),maxarity,0,0,stats
    free=sum(len(d)>1 for d in dom.values()); active=sum(any(len(dom[v])>1 for v in vs) for vs,ts in table)
    order=sorted(v for v in dom if v in inc)
    # Iterative complete DFS with a rollback trail, not copying the complete CSP.
    stack=[];pos=0
    def rollback(i):
        while len(trail)>i:
            v,d=trail.pop();dom[v]=d
    while True:
        while pos<len(order) and len(dom[order[pos]])==1:pos+=1
        if pos==len(order):return True,len(dom),maxarity,free,active,stats
        v=order[pos];stack.append((pos,v,iter(sorted(dom[v])),len(trail)))
        while stack:
            pos,v,choices,mark=stack[-1];rollback(mark)
            x=next(choices,None)
            if x is not None:stats["branches"]+=1
            if x is None:stack.pop();continue
            trail.append((v,dom[v]));dom[v]={x}
            if propagate(dom,inc[v],trail):pos+=1;break
        else:return False,len(dom),maxarity,free,active,stats

def run(k,bits,want):
    T=2**k; start=time.perf_counter();r,n,g=encode(bits,T,want);prep=time.perf_counter();maxdeg=max(co.Counter(v for row in r for v in row).values());m=len(r)
    rr,merges,rounds=ident(r,n);t1=time.perf_counter();known,cnt,conflict=local_transfers(rr);t2=time.perf_counter();mm,ne,steps=twins(modular(rr));t3=time.perf_counter();kern=triple(mm)
    if kern[0]:
        d=dict(zip(kern[0],kern[1]));assert all(sum(a*d.get(v,0) for v,a in r.items())%3==0 for r,b in mm.values())
    t4=time.perf_counter();sat,s,arity,free,active,stats=csp_solve(mm,known,kern);t5=time.perf_counter()
    # The transfer conflict itself is a valid independent refutation. Check the combined residual separately when possible.
    combined=False if conflict else sat
    expected=simulate(bits,T)[0]==want
    if combined!=expected:raise AssertionError((k,bits,want,combined,expected,sat,conflict))
    return dict(k=k,T=T,bits=''.join(map(str,bits)),want=want,accept_at=simulate(bits,T)[1],expected_sat=expected,variables=n,clauses=m,max_occ=maxdeg,gates=g,identifications=merges,ident_rounds=rounds,after_ident_clauses=len(rr),after_ident_variables=len({v for row in rr for v in row}),twin_eliminated=ne,twin_steps=steps,after_twins_rows=len(mm),after_twins_vars=len(cols(mm)),F2_units=cnt['F2'],F3_units=cnt['F3'],QZ_units=cnt['QZ'],transfer_conflict=conflict,kernel_weight=len(kern[0]) if kern[0] else 0,kernel_pair_tests=kern[2],residual_vars=s,max_row_arity=arity,unfixed_after_propagation=free,active_constraints=active,projected_sat=sat,combined_sat=combined,**stats,construct_sec=round(prep-start,6),identify_sec=round(t1-prep,6),transfer_sec=round(t2-t1,6),twins_sec=round(t3-t2,6),kernel_sec=round(t4-t3,6),csp_sec=round(t5-t4,6),total_sec=round(t5-start,6))

if __name__=='__main__':
    import pathlib,sys
    # Verify both the fixed-value gadget and the AND gadget by exhaustive enumeration.
    assert {(f,t) for a,b,f,d,t in it.product((0,1),repeat=5) if a+b+f==a+b+d==f+d+t==1}=={(0,1)}
    assert {(a,b,z) for a,b,z,u,v,w in it.product((0,1),repeat=6) if 1-a+z+u==1-b+z+v==u+v+w==1}=={(a,b,a*b) for a,b in it.product((0,1),repeat=2)}
    # Full run is checkpointed after each instance; range arguments allow separate runs.
    out=[]
    for k in range(int(sys.argv[1]) if len(sys.argv)>1 else 2, int(sys.argv[2])+1 if len(sys.argv)>2 else 7):
        for bits in [(1,)*k,(0,)*k]:
            for want in (0,1):
                a=run(k,bits,want);out.append(a);print(json.dumps(a),flush=True)
    path=pathlib.Path(__file__).with_name(f'scaled_du_results_{out[0]["k"]}_{out[-1]["k"]}.csv')
    with path.open('w',newline='') as f:w=csv.DictWriter(f,fieldnames=out[0]);w.writeheader();w.writerows(out)
