from itertools import combinations

def mul(f,g):
    out=set()
    for a in f:
        for b in g:
            c=a|b
            if c in out: out.remove(c)
            else: out.add(c)
    return out

def check(n,edges,d):
    X=[({1<<(2*i)},{1<<(2*i+1)},{0,1<<(2*i),1<<(2*i+1)}) for i in range(n)]
    f=[mul(x[0],x[1]) for x in X]+[mul(X[u][c],X[v][c]) for u,v in edges for c in range(3)]
    mon={0:0}; piv={}; rows=0
    for k in range(d+1):
        for inds in combinations(range(2*n),k):
            m=sum(1<<j for j in inds)
            for i,g in enumerate(f):
                row=0
                for term in sorted(mul({m},g)):
                    j=mon.setdefault(term,len(mon)); row^=1<<j
                rows+=1
                witness=1<<(rows-1)
                while row:
                    j=row.bit_length()-1
                    if j not in piv: piv[j]=(row,witness); break
                    r,w=piv[j];row^=r;witness^=w
    target=1; cert=0
    while target:
        j=target.bit_length()-1
        if j not in piv:break
        r,w=piv[j];target^=r;cert^=w
    if target==0:
        # independently expand selected products in the Boolean quotient
        result=set(); idx=0
        for k in range(d+1):
            for inds in combinations(range(2*n),k):
                m=sum(1<<j for j in inds)
                for g in f:
                    if (cert>>idx)&1:result^=mul({m},g)
                    idx+=1
        assert result=={0}
    return target==0,len(piv),len(mon),rows,cert.bit_count() if target==0 else None

def cycle(n):return [(i,(i+1)%n) for i in range(n)]
def wheel(n):return cycle(n)+[(i,n) for i in range(n)]
def myc(n):return cycle(n)+[(i,n+j) for u,v in cycle(n) for i,j in [(u,v),(v,u)]]+[(n+i,2*n) for i in range(n)]
if __name__=='__main__':
    for name,n,e in [('W3',4,wheel(3)),('W4',5,wheel(4)),('W5',6,wheel(5)),('W6',7,wheel(6)),('W7',8,wheel(7)),('W9',10,wheel(9)),('Grotzsch',11,myc(5)),('M(C7)',15,myc(7)),('M(C9)',19,myc(9))]:
        print(name,n,len(e),'d=0',check(n,e,0),'d=1',check(n,e,1),flush=True)
