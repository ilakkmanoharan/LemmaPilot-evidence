from fractions import Fraction as F
from math import comb
import json
def step(n):return n//2 if n%2==0 else (3*n+1)//2
def first(n):
    x=n
    for j in range(1,1025):
        x=step(x)
        if x<n:return j
    return None
N=2**18
d=[None,None]+[first(n) for n in range(2,N)]
assert all(t is not None for t in d[2:])
rows=[]
rho=F(823543,884736)
for L in (7,10,14,17,18):
    cutoff=2**L
    K=max(d[2:cutoff])
    record=d.index(K,2,cutoff)
    upper=F(2,cutoff)*rho**(min(K,L)//7)
    rows.append(dict(L=L,cutoff=cutoff,certified_prefix_horizon=K,record_seed=record,tail_bound=float(upper),exact_tail_bound=str(upper)))
# count bound for fully aligned shells and finite depths
checks=0
for j in range(7,18):
    for m in range(1,j//7+1):
        k=7*m
        count=sum(d[n]>k for n in range(2**j,2**(j+1)))
        cap=sum(comb(k,i) for i in range(4*m+1,k+1))*2**(j-k)
        assert count<=cap
        checks+=1
print(json.dumps(dict(seeds=N-2,cap=1024,shell_checks=checks,rows=rows),indent=2))
