from fractions import Fraction as F
import json

def step(n): return n//2 if n%2==0 else (3*n+1)//2
def first(n,k):
    v=n
    for j in range(1,k+1):
        v=step(v)
        if v<n:return j
    return k+1
rows=[]
for N in (16,64,256,1024):
    K=80
    ds={n:first(n,K) for n in range(2,N+1)}
    ws={n:F(1,n*(n-1)) for n in ds}
    assert sum(ws.values())==1-F(1,N)
    moment=sum(ws[n]*min(ds[n],K) for n in ds)
    stage=sum(sum(ws[n] for n in ds if ds[n]>k) for k in range(K))
    assert moment==stage
    rows.append(dict(N=N,K=K,survivor_mass=float(sum(ws[n] for n in ds if ds[n]>K)),moment=float(moment),exact_moment=str(moment),tail_mass=str(F(1,N)),moment_tail=str(F(K,N))))
print(json.dumps(dict(method="exact Fraction arithmetic",rows=rows),indent=2))
