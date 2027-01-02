"""Exact rational and Q8 surrogate regression for GAR-01; not Wilson samples."""
from fractions import Fraction as F
from random import Random
from itertools import product
import json
rng=Random(20270101)
def prob(n):
    w=[rng.randint(1,30) for _ in range(n)]
    return [F(x,sum(w)) for x in w]
def l2(f,g):
    return sum(x*x/y for x,y in zip(f,g) if x)
def pair(f,g,rho):
    c=[rho*min(x,y) for x,y in zip(f,g)]
    a=1-sum(c)
    r=[x-y for x,y in zip(f,c)]
    s=[x-y for x,y in zip(g,c)]
    return c,[x*y/a for x in r for y in s],a
counts=dict(marginals=0,thinned_pair_likelihood=0,residual_conditional_likelihood=0,maximal_support=0,marked_survival_recursion=0,tree_gauge_coverage=0)
for _ in range(6000):
    n=rng.randint(2,6)
    f,g,F1,G1=[prob(n) for _ in range(4)]
    rho=F(rng.randint(1,9),10); d=1-rho
    c,o,a=pair(f,g,rho); C,O,A=pair(F1,G1,rho)
    assert sum(c)+sum(o)==1
    assert all(c[i]+sum(o[i*n:(i+1)*n])==f[i] for i in range(n))
    assert all(c[j]+sum(o[i*n+j] for i in range(n))==g[j] for j in range(n))
    counts['marginals']+=1
    M,N=l2(f,F1),l2(g,G1)
    assert l2(c+o,C+O)<=rho*(M+N)+M*N/d**4
    counts['thinned_pair_likelihood']+=1
    assert l2([x/a for x in o],[x/A for x in O])<=M*N/d**6
    counts['residual_conditional_likelihood']+=1
for _ in range(2000):
    f,g=prob(5),prob(5)
    if f==g: continue
    _,o,a=pair(f,g,F(1)); _,O,A=pair(g,f,F(1))
    assert a>0 and A>0
    assert all(not(x and y) for x,y in zip(o,O))
    counts['maximal_support']+=1
# Marked sub-Markov recursion, finite full-support path.
# L_j(y|prefix)=f_j(y|prefix)*mark probability; reference g_j.
for _ in range(3000):
    n=3
    fs=[prob(n) for i in range(n+1)]
    gs=[prob(n) for i in range(n+1)]
    ms=[[F(rng.randint(0,5),5) for _ in range(n)] for i in range(n+1)]
    h=[sum(f*m for f,m in zip(fs[i+1],ms[i+1])) for i in range(n)]
    L=[f*m for f,m in zip(fs[0],ms[0])]
    p=sum(x*y for x,y in zip(L,h))
    T=[sum((f*m)**2/g for f,m,g in zip(fs[i+1],ms[i+1],gs[i+1])) for i in range(n)]
    assert all(v==0 for u,v in zip(h,T) if u==0)
    if p==0: continue
    C=max((t/u**2 for t,u in zip(T,h) if u),default=F(0))
    W=sum(l*l*u*u/g for l,u,g in zip(L,h,gs[0]))/p**2
    actual=sum(l*l*t/g for l,t,g in zip(L,T,gs[0]))/p**2
    assert actual<=C*W
    # projected terminal law; compare to non-selected reference terminal law.
    P=[sum(L[i]*fs[i+1][j]*ms[i+1][j] for i in range(n))/p for j in range(n)]
    Q=[sum(gs[0][i]*gs[i+1][j] for i in range(n)) for j in range(n)]
    assert l2(P,Q)<=actual
    counts['marked_survival_recursion']+=1
# Q8 unit quaternions, exact signed multiplication.
I=(1,0,0,0)
units=[tuple(s if j==i else 0 for j in range(4)) for i in range(4) for s in (-1,1)]
def mul(a,b):
    w,x,y,z=a; W,X,Y,Z=b
    return (w*W-x*X-y*Y-z*Z,w*X+x*W+y*Z-z*Y,w*Y-x*Z+y*W+z*X,w*Z+x*Y-y*X+z*W)
def inv(a): return (a[0],-a[1],-a[2],-a[3])
for d in (2,3,4):
  L=4; origin=(0,)*d
  def nxt(x,j,s): return tuple((v+s)%L if i==j else v for i,v in enumerate(x))
  def steps(start,ss):
    edges=[]; x=start
    for j,s in ss:
      y=nxt(x,j,s); edges.append(((x,j),1) if s==1 else ((y,j),-1)); x=y
    return edges
  P=steps(origin,[(1,1),(1,1),(0,1),(1,-1),(1,-1)])
  staples=[steps(origin,[(j,s),(0,1),(j,-s)]) for j in range(1,d) for s in (-1,1)]
  E={e for path in [P]+staples for e,_ in path}
  verts=list(product(range(L),repeat=d)); edges=[(x,j) for x in verts for j in range(d)]
  # Extend simple path to a tree, using union/find.
  root={x:x for x in verts}
  def find(x):
    while root[x]!=x: x=root[x]
    return x
  tree=set()
  for e in [e for e,_ in P]+edges:
    x,j=e;y=nxt(x,j,1);a,b=find(x),find(y)
    if a!=b: root[a]=b;tree.add(e)
  assert len(tree)==len(verts)-1 and all(e in tree for e,_ in P) and (origin,0) not in tree
  adj={x:[] for x in verts}
  for x,j in tree:
    y=nxt(x,j,1);adj[x].append((y,(x,j),1));adj[y].append((x,(x,j),-1))
  def hol(U,path):
    v=I
    for e,s in path:v=mul(v,U[e] if s==1 else inv(U[e]))
    return v
  def defect(U):
    p=hol(U,P)
    return sum(2-2*mul(hol(U,st),inv(p))[0] for st in staples)
  for _ in range(32):
    U={e:rng.choice(units) for e in edges}
    A={origin:I};q=[origin]
    for x in q:
      for y,e,s in adj[x]:
        if y not in A:
          A[y]=mul(A[x],U[e] if s==1 else inv(U[e]));q.append(y)
    V={(x,j):mul(mul(A[x],U[x,j]),inv(A[nxt(x,j,1)])) for x,j in edges}
    assert all(V[e]==I for e in tree)
    assert defect(U)==defect(V)
    W={e:I if e in tree else rng.choice(units) for e in edges}
    out={e:rng.choice(units) for e in E-tree}
    V.update(out);W.update(out)
    assert defect(V)==defect(W)
    counts['tree_gauge_coverage']+=1
print(json.dumps(dict(seed=20270101,counts=counts,total=sum(counts.values()),status='PASS',scope='exact rational finite marked distributions and Q8 subgroup lattice geometry; no Wilson sampling'),indent=2))
