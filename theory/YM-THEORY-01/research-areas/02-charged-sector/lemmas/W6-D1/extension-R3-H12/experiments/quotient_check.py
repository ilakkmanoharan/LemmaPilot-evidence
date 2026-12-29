"""Exact integer synthetic sign-fiber tests; not SU(2) sampling."""
from itertools import product
import json
from pathlib import Path

V=[(x,y) for y in range(3) for x in range(3)]
E=[(v,(v[0]+dx,v[1]+dy)) for v in V for dx,dy in [(1,0),(0,1)] if (v[0]+dx,v[1]+dy) in V]
def mask(edges):
    return sum(1<<E.index(e) for e in edges)
P=[mask([((x,y),(x+1,y)),((x+1,y),(x+1,y+1)),((x,y+1),(x+1,y+1)),((x,y),(x,y+1))]) for x in range(2) for y in range(2)]
F=mask([e for e in E if e[0][1]==e[1][1] or (e[0][0]==0 and e[1][0]==0)])
assert F.bit_count()==8
def delta(t): return sum(((t & p).bit_count()%2)<<i for i,p in enumerate(P))
def w(z,s,weights):
    b=delta(z)^s
    a=1
    for i,(a0,a1) in enumerate(weights): a*=a1 if b>>i&1 else a0
    return a
def hist(z):return z&F
def cut(g):
    return sum((((g>>V.index(a))^(g>>V.index(b)))&1)<<i for i,(a,b) in enumerate(E))
def run():
    n=1<<len(E); weights=[[(2+i+j,1+((i*j+2)%5)) for i in range(4)] for j in range(1,5)]
    compare=forest=gauge=part=0
    # Four synthetic quotient strata and distinct signs. Arbitrary positive integer
    # plaquette factors satisfy the same algebraic symmetry as Wilson factors.
    for weights_i in weights:
        for s in [0,3,6,15]:
            ws=[w(z,s,weights_i) for z in range(n)]; total=sum(ws)
            histmass={}
            for z,v in enumerate(ws): histmass[hist(z)]=histmass.get(hist(z),0)+v
            assert len(histmass)==2**8
            for v in histmass.values(): assert v*2**8==total;forest+=1
            for g in [1,7,17,91]:
                t=cut(g); assert delta(t)==0
                for z in range(n): assert ws[z]==ws[z^t];gauge+=1
            for t in [1,9,37,122,255]:
                other=[w(z,s^delta(t),weights_i) for z in range(n)]
                assert sum(other)==total;part+=1
                for z in range(n): assert ws[z]==other[z^t];compare+=1
    # Full revelation of a face sign is not invariant under a flip of one boundary edge.
    p=P[0];t=p&-p;assert (t&p).bit_count()%2==1
    return dict(quotient_strata=len(weights),signs_per_stratum=4,sign_states=n,
                forest_marginal_equalities=forest,gauge_equalities=gauge,
                transport_pointwise_equalities=compare,partition_equalities=part,
                charged_cycle_flip_counterexample=True,
                scope="Exact finite integer factor model on 2x2 planar squares; no physical Wilson samples or Lean verdict.")
if __name__=="__main__":
    print(json.dumps(run(),indent=2))
