"""Exact finite regressions and non-empirical continuum benchmarks."""
from itertools import product
from fractions import Fraction as F
from collections import deque
import math, json
from pathlib import Path

n=6
P=list(product(range(n),repeat=2))
def reachable(p):
    seen={p}; queue=deque([p])
    while queue:
        u,v=queue.popleft()
        for q in ((u+1,v),(u,v+1)):
            if q in points and q not in seen:
                seen.add(q); queue.append(q)
    return seen
points=set(P)
R={p:reachable(p) for p in P}
checks={}
c=0
for p,q in product(P,repeat=2):
    du=q[0]-p[0]; dv=q[1]-p[1]
    assert (q in R[p]) == (du>=0 and dv>=0) == (-du-dv<=dv-du<=du+dv)
    c+=1
checks["03B_reachability_and_cone"]=c
c=0
for a,b in product(product(range(-1,2),repeat=3),repeat=2):
    e=[abs(x-y) for x,y in zip(a,b)]
    for j in range(4):
        assert abs(sum(a[:j])-sum(b[:j]))<=sum(e[:j]); c+=1
checks["03B_tick_error_prefixes"]=c
clock=[]
for N in (8,16,32,64,128):
    h=F(1,N); estimate=h*sum(1+F(i,2*N) for i in range(N))
    err=F(5,4)-estimate
    assert err==F(1,4*N)
    clock.append(dict(N=N, estimate=str(estimate), abs_error=str(err)))
checks["03B_clock_quadrature"]=len(clock)
c=0
for k in range(n):
    for p,q in product(P,repeat=2):
        if p[0]>=k and q in R[p]:
            assert q[0]>=k
        if p[0]<=k:
            assert (k,p[1]) in R[p]
        c+=1
checks["04B_cut_cases"]=c
c=0
for d,a in product(range(1,21),range(-30,31)):
    h=F(1,d); theta=F(a,7); k=theta//h
    assert 0<=theta-k*h<h; c+=1
checks["04B_cut_quantization"]=c
c=0
for enc in product(range(2),repeat=3):
    for post in product(range(2),repeat=2):
        for x,y in product(range(3),repeat=2):
            if enc[x]==enc[y]: assert post[enc[x]]==post[enc[y]]
            c+=1
checks["04B_coarse_collision"]=c
V=range(3); E=list(product(V,V,range(-2,3)))
def ledger_pair(q,phi): return sum(m*phi[v] for v,m in q)
def work(es,phi): return sum(f*(phi[t]-phi[s]) for s,t,f in es)
q=[(0,1),(1,-3),(1,2),(2,5)]
c=0
for es in product(E,repeat=2):
    updated=q+[(v,m) for s,t,f in es for v,m in ((s,-f),(t,f))]
    assert ledger_pair(updated,[1]*3)==ledger_pair(q,[1]*3)
    for phi in product(range(-1,2),repeat=3):
        assert ledger_pair(updated,phi)-ledger_pair(q,phi)==work(es,phi); c+=1
checks["07B_ledger_weighted_cases"]=c
c=0
for es in product(E,repeat=2):
    for s in product((0,1),repeat=3):
        bf=sum(f if s[t] and not s[u] else -f if s[u] and not s[t] else 0 for u,t,f in es)
        assert work(es,s)==bf; c+=1
checks["07B_regional_flux_cases"]=c

# periodic linear advection, c=1, Courant lambda=1/2, T=1/2.
advection=[]
for N in (20,40,80,160,320):
    h=1/N; lam=.5; dt=lam*h; steps=N
    u=[1+math.sin(2*math.pi*j*h) for j in range(N)]
    mass0=sum(u)*h
    for _ in range(steps):
        u=[(1-lam)*u[j]+lam*u[(j-1)%N] for j in range(N)]
    exact=[1+math.sin(2*math.pi*(j*h-steps*dt)) for j in range(N)]
    err=max(abs(a-b) for a,b in zip(u,exact))
    bound=.5*(2*math.pi)**2*steps*lam*(1-lam)*h*h
    masserr=abs(sum(u)*h-mass0)
    assert err<=bound+1e-12 and masserr<1e-12 and min(u)>=-1e-12
    advection.append(dict(N=N, max_error=err, Taylor_bound=bound, mass_error=masserr))
checks["07B_advection_grid_runs"]=len(advection)
print(json.dumps(dict(checks=checks,total=sum(checks.values()),clock=clock,advection=advection),indent=2))
