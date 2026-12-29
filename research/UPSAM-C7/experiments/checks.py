"""Exact rational complex synthetic certificates. No apparatus data."""
from fractions import Fraction as F
import json
from pathlib import Path
def add(a,b): return (a[0]+b[0],a[1]+b[1])
def mul(a,b): return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def conj(a): return (a[0],-a[1])
def scale(s,a): return (s*a[0],s*a[1])
ZERO=(F(0),F(0)); ONE=(F(1),F(0))
def outer(v): return tuple(tuple(mul(a,conj(b)) for b in v) for a in v)
def dephase(r,t):
    n=len(r); h=n//2
    return tuple(tuple(scale(t if i//h!=j//h else F(1),r[i][j]) for j in range(n)) for i in range(n))
def marginal(r):
    h=len(r)//2
    return tuple(tuple(add(r[i][j],r[i+h][j+h]) for j in range(h)) for i in range(h))
def trace(r):
    acc=ZERO
    for i in range(len(r)): acc=add(acc,r[i][i])
    return acc
def check():
    counts={k:0 for k in ("trace","no_signalling","composition","hermiticity","kraus_equivalence","port_probability")}
    grid=[F(i,10) for i in range(11)]
    phases=[ONE,(F(0),F(1)),(-F(1),F(0)),(F(0),-F(1))]
    for i in range(4):
      for j in range(i+1,4):
       for a,b in [(F(3,5),F(4,5)),(F(5,13),F(12,13)),(F(0),F(1)),(F(1),F(0))]:
        for phase in phases:
         v=[ZERO]*4;v[i]=(a,F(0));v[j]=scale(b,phase);r=outer(v)
         for t in grid:
          dr=dephase(r,t)
          assert trace(dr)==trace(r)==ONE; counts["trace"]+=1
          assert marginal(dr)==marginal(r); counts["no_signalling"]+=1
          assert all(dr[x][y]==conj(dr[y][x]) for x in range(4) for y in range(4)); counts["hermiticity"]+=1
          k=tuple(tuple(add(scale((1+t)/2,r[x][y]),scale((1-t)/2*(1 if x//2==y//2 else -1),r[x][y])) for y in range(4)) for x in range(4))
          assert dr==k;counts["kraus_equivalence"]+=1
          for s in grid:
           assert dephase(dr,s)==dephase(r,s*t);counts["composition"]+=1
    for t in grid:
      for cos in (F(-1),F(0),F(1)):
       plus,minus=(1+t*cos)/2,(1-t*cos)/2
       assert plus+minus==1 and 0<=plus<=1 and 0<=minus<=1
       counts["port_probability"]+=1
    return {"kind":"exact synthetic rational complex checks; not empirical data","counts":counts,"total":sum(counts.values()),"result":"pass"}
if __name__=="__main__":
    results=check()
    print(json.dumps(results,indent=2))
