#!/usr/bin/env python3
"""Exact rational finite-kernel, covariance and geometry tests. No SU(2) measurements."""
from fractions import Fraction as F
from itertools import product
from collections import defaultdict,deque
import json
N=defaultdict(int)
def mean(w,f):return sum(a*b for a,b in zip(w,f))
def sqnorm(w,f):return mean(w,[x*x for x in f])
# Positive reversible nonuniform kernels constructed from symmetric conductances.
for n in range(2,7):
    for seed in range(1,13):
        raw=[1+((i*i+3*seed*i+seed)%13) for i in range(n)]
        w=[F(x,sum(raw)) for x in raw]
        W=[[F(1+(i+j+seed+i*j)%7,8)*w[i]*w[j] if i!=j else F(0) for j in range(n)] for i in range(n)]
        for i in range(n):W[i][i]=w[i]-sum(W[i])
        K=[[W[i][j]/(w[i]*w[j]) for j in range(n)] for i in range(n)]
        assert all(K[i][j]>0 for i,j in product(range(n),repeat=2))
        assert all(mean(w,K[i])==1 for i in range(n))
        assert all(mean(w,[K[i][j] for i in range(n)])==1 for j in range(n))
        c=min(K[i][j]*K[u][v]/(K[i][v]*K[u][j]) for i,j,u,v in product(range(n),repeat=4))
        for i,j,u,v in product(range(n),repeat=4):
            assert c*K[i][v]*K[u][j]<=K[i][j]*K[u][v]
            N['rectangles']+=1
        assert all(c<=K[i][j] for i,j in product(range(n),repeat=2))
        assert 0<c<1
        R=[[(K[i][j]-c)/(1-c) for j in range(n)] for i in range(n)]
        assert all(R[i][j]>=0 for i,j in product(range(n),repeat=2))
        assert all(mean(w,R[i])==1 for i in range(n))
        assert all(mean(w,[R[i][j] for i in range(n)])==1 for j in range(n))
        N['stationary_kernels']+=1
        for s in range(1,11):
            f=[F((i*i*s+seed*i)%17-8,7) for i in range(n)]
            f=[x-mean(w,f) for x in f]
            Tf=[mean(w,[K[i][j]*f[j] for j in range(n)]) for i in range(n)]
            Rf=[mean(w,[R[i][j]*f[j] for j in range(n)]) for i in range(n)]
            assert Tf==[(1-c)*x for x in Rf]
            assert sqnorm(w,Rf)<=sqnorm(w,f)
            assert sqnorm(w,Tf)<=(1-c)**2*sqnorm(w,f)
            N['centered_contractions']+=1
# Rectangular twist identity exactly at the product (no log approximation).
for a,b in product(range(1,16),repeat=2):
    assert F(a*a,b*b)==F(a,b)**2
    N['twist_rectangles']+=1
# Rare-state counterexample: product formula and centered eigenvalue, not Wilson.
for d in (3,5,10,20,100,1000):
    u=F(1,d);w=[1-u,u]
    K=[[1+u,u],[u,(1-u)/u+u]]
    f=[u,-(1-u)]
    Tf=[mean(w,[K[i][j]*f[j] for j in range(2)]) for i in range(2)]
    assert Tf==[(1-u)*x for x in f]
    assert K[0][0]*K[1][1]/(K[0][1]*K[1][0])<=2/u**3
    N['rare_state_counterexamples']+=1
# Two actual hypercubic geometric incidence graphs, not gauge field samples.
for L in (3,4):
    b=5
    dims=(L,L,L,b+1)
    def step(x,d):
        y=list(x);y[d]+=1
        if d<3:y[d]%=L
        return tuple(y)
    pl=[]
    for x in product(*(range(n) for n in dims)):
        for i in range(4):
            for j in range(i+1,4):
                if j==3 and x[3]==b:continue
                pl.append(((x,i),(step(x,i),j),(step(x,j),i),(x,j)))
    nbr=defaultdict(lambda:defaultdict(int))
    for p in pl:
        assert len(set(p))==4
        for i,j in product(p,p):
            if i!=j:nbr[i][j]+=1
    assert max(sum(z.values()) for z in nbr.values())==18
    upper=lambda i:i[0][3]+(i[1]==3)
    assert all(abs(upper(i)-upper(j))<=1 for i in nbr for j in nbr[i])
    bottom={i for p in pl if any(i[0][3]==0 and i[1]<3 for i in p) and any(i[1]==3 for i in p)
            for i in p if not (i[1]<3 and i[0][3]==0)}
    top={i for i in nbr if i[1]<3 and i[0][3]==b}
    dist={i:0 for i in top};todo=deque(top)
    while todo:
        i=todo.popleft()
        for j in nbr[i]:
            if j not in dist:dist[j]=dist[i]+1;todo.append(j)
    assert min(dist[i] for i in bottom)>=b-1
    N['geometry_cases']+=1;N['plaquettes_checked']+=len(pl)
print(json.dumps({'scope':'exact synthetic rational kernels and combinatorial incidence only; no SU(2) field measurement, weak-coupling or continuum proof','counts':dict(N)},indent=2,sort_keys=True))
