from itertools import combinations
from PNP_kachel_konsistenz import colorable,mycielski,graph_constraints,k_consistency
from omega_nulla import check

def quotient(n,E):
    p=list(range(n)); edges={tuple(sorted(e)) for e in E}
    def root(a):
        while p[a]!=a:a=p[a]
        return a
    steps=[]
    while True:
        adj=[set() for _ in range(n)]
        for a,b in edges:
            if a==b:return None,steps
            adj[a].add(b);adj[b].add(a)
        changed=False
        for a,b in sorted(edges):
            common=sorted(adj[a]&adj[b])
            for u,v in combinations(common,2):
                if root(u)!=root(v):
                    steps.append((a,b,u,v));p[root(u)]=root(v);changed=True
        if not changed:break
        edges={tuple(sorted((root(a),root(b)))) for a,b in edges}
    roots=sorted({root(a) for a in range(n)}); ix={a:i for i,a in enumerate(roots)}
    return (len(roots),sorted((ix[a],ix[b]) for a,b in edges)),steps

def split(n,E,v,S):
    F=[tuple(sorted((n if a==v else a,n if b==v else b))) if (a,b) in S else (a,b) for a,b in E]
    F+= [(v,n+1),(v,n+2),(n,n+1),(n,n+2),(n+1,n+2)]
    return n+3,sorted(set(F))

def main():
    n,E=mycielski(5,[(0,1),(0,4),(1,2),(2,3),(3,4)])
    print('base',n,len(E),check(n,E,1),flush=True)
    tried=0
    for v in range(n):
        inc=[e for e in E if v in e]
        for k in range(1,len(inc)//2+1):
            for S in combinations(inc,k):
                nn,F=split(n,E,v,S);tried+=1
                ns=check(nn,F,1)
                if ns[0]:continue
                ok=k_consistency(nn,3,graph_constraints(F),4)
                if not ok[0]:continue
                Q,steps=quotient(nn,F);r=check(*Q,1) if Q else (True,)
                print('candidate',v,S,'n',nn,'edges',len(F),'direct',ns,'k4',ok,'steps',steps,'quotient',Q,'result',r,flush=True)
                if r[0]:
                    assert not colorable(nn,F)
                    print('edges',F,'tried',tried,flush=True);return
    print('No combined-only example in',tried,'single splits',flush=True)
if __name__=='__main__':main()
