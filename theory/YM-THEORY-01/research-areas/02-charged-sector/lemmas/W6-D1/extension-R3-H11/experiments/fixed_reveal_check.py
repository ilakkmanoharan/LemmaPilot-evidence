"""Synthetic finite F2 checks only. No Wilson samples or Lean checks."""
import itertools
import json
import random
from pathlib import Path

def complex4(L):
    vertices = list(itertools.product(*(range(l) for l in L)))
    idx = {v:i for i,v in enumerate(vertices)}
    def step(v, i):
        w = list(v); w[i] = (w[i]+1) % L[i]
        return tuple(w)
    edges = [(idx[v],idx[step(v,i)], (1<<i) if v[i]==L[i]-1 else 0)
             for v in vertices for i in range(4)]
    rows = []
    for v in vertices:
        x = idx[v]
        for i,j in itertools.combinations(range(4),2):
            rows.append((1<<(4*x+i)) ^ (1<<(4*idx[step(v,i)]+j))
                        ^ (1<<(4*idx[step(v,j)]+i)) ^ (1<<(4*x+j)))
    return vertices,edges,rows

def parity(x): return x.bit_count() & 1

def d1(rows, x):
    return sum(parity(r & x)<<i for i,r in enumerate(rows))

def forest_correction(n, edges, fixed, lam):
    """Optimize over 16 seam characters, satisfying every forest edge."""
    adj = [[] for _ in range(n)]
    for k in fixed:
        u,v,_ = edges[k]; adj[u].append((v,k)); adj[v].append((u,k))
    best = None
    for alpha in range(16):
        phi = [None]*n
        for v in range(n):
            if phi[v] is not None: continue
            phi[v]=0; queue=[v]
            for u in queue:
                for w,k in adj[u]:
                    if phi[w] is None:
                        phi[w]=phi[u]^((lam>>k)&1)^parity(alpha&edges[k][2])
                        queue.append(w)
        z=0
        for k,(u,v,w) in enumerate(edges):
            z |= (phi[u]^phi[v]^parity(alpha&w))<<k
        q=sum(((lam^z)>>k)&1 for k in fixed)
        if best is None or q<best[0]:
            best=(q,z)
    return best

def consistent(rows, fullmask, fixedmask, rhs):
    """Independent Gaussian elimination for d1(hidden lambda)=rhs."""
    hidden=fullmask^fixedmask
    piv={}
    for i,r in enumerate(rows):
        a=r&hidden; b=(rhs>>i)&1
        while a:
            p=a.bit_length()-1
            if p not in piv:
                piv[p]=(a,b); break
            aa,bb=piv[p]; a^=aa; b^=bb
        if not a and b: return False
    return True

def forest_subset(n,edges,rng):
    e=list(range(len(edges)));rng.shuffle(e);p=list(range(n))
    def root(x):
        while p[x]!=x:
            x=p[x]
        return x
    out=[]
    for k in e:
        u,v,_=edges[k];u=root(u);v=root(v)
        if u!=v:
            p[u]=v;out.append(k)
    return out

def check():
    rng=random.Random(20261229)
    counters={"graph_vs_linear_consistency":0,"restoration_bound":0,"forest_exact":0,
              "sharp_all_fixed":0,"incompatible_cycles":0,"compatible_cases":0}
    for L in [(3,3,3,3),(3,3,3,4),(3,3,4,4)]:
        vertices,edges,rows=complex4(L)
        n=len(vertices); E=len(edges);full=(1<<E)-1
        sizes=[0, 10, E//8, E//4, E//2, E]
        for j in range(80):
            lam=rng.getrandbits(E)
            fixed=forest_subset(n,edges,rng) if j<20 else rng.sample(range(E),sizes[j%len(sizes)])
            fixedmask=sum(1<<k for k in fixed)
            q,z=forest_correction(n,edges,fixed,lam)
            assert d1(rows,z)==0
            rhs=d1(rows,lam)
            feasible=consistent(rows,full,fixedmask,rhs)
            assert (q==0)==feasible
            counters["graph_vs_linear_consistency"]+=1
            counters["compatible_cases" if feasible else "incompatible_cycles"]+=1
            if j<20:
                assert q==0
                counters["forest_exact"]+=1
            restored=(lam^z)&(full^fixedmask)
            # Arbitrary residual representative, not necessarily minimizing.
            t=rng.getrandbits(len(rows)); f=t^rhs
            residual=f^d1(rows,restored)
            assert residual.bit_count()<=t.bit_count()+6*q
            counters["restoration_bound"]+=1
        for k in [0, E//2, E-1]:
            lam=1<<k; fixed=list(range(E))
            q,z=forest_correction(n,edges,fixed,lam)
            assert q>=1 and d1(rows,lam).bit_count()==6
            # z=0 witnesses q_* <= 1; incompatibility witnesses q_* >= 1.
            assert lam.bit_count()==1
            assert not consistent(rows,full,full,d1(rows,lam))
            counters["sharp_all_fixed"]+=1
    return {"seed":20261229,"tori":[[3,3,3,3],[3,3,3,4],[3,3,4,4]],"counts":counters,
            "scope":"Exact bitset arithmetic on finite synthetic F2 cell complexes; independent linear feasibility comparison, not Gibbs, topology theorem, or Lean verification."}

if __name__=="__main__":
    print(json.dumps(check(),indent=2,sort_keys=True))
