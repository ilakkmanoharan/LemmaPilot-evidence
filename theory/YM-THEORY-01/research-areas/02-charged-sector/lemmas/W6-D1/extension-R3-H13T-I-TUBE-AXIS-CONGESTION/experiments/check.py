"""Deterministic finite graph and rational checks; no Wilson simulations."""
from itertools import product
from fractions import Fraction as F
import json
def edge(a,b): return tuple(sorted((a,b)))
def check_shape(L):
 X,Y,Z=L; verts=list(product(range(X),range(Y),range(Z)))
 graph={edge(v,tuple((v[i]+(i==d))%L[i] for i in range(3))) for v in verts for d in range(3)}
 par={v:v for v in verts}
 def find(v):
  while par[v]!=v: v=par[v]
  return v
 def union(a,b):
  a,b=find(a),find(b)
  if a==b:return False
  par[a]=b
  return True
 used=set();chords=set();tree=set();k=0
 for i,j,z in product(range(X//3),range(Y//2),range(Z)):
  a,b,c,d,e,f=[(3*i+x,2*j+y,z) for x,y in [(0,0),(1,0),(2,0),(0,1),(1,1),(2,1)]]
  t={edge(a,b),edge(b,c),edge(d,e),edge(e,f),edge(b,e)}
  cs={edge(a,d),edge(c,f)}
  assert len(t)==5 and len(cs)==2 and not (t|cs)&used and (t|cs)<=graph
  assert all(union(*q) for q in t)
  tree|=t;chords|=cs;used|=t|cs;k+=1
 for q in sorted(graph-tree):
  if union(*q):tree.add(q)
 assert k==(X//3)*(Y//2)*Z and len(chords)==2*k
 assert len(tree)==len(verts)-1 and not tree&chords
 return k
shapes=list(product(range(3,9),repeat=3))
boxes=sum(check_shape(d) for d in shapes)
weights=0
for w in product((F(1,3),F(1),F(2)),repeat=7):
 # four horizontal sides, shared vertical, two outer vertical chords
 m1=(0,2,4,5);m2=(1,3,4,6)
 R1=sum(1/w[i] for i in m1);R2=sum(1/w[i] for i in m2)
 C=max((R1 if i in m1 else 0)+(R2 if i in m2 else 0) for i in range(7))
 assert C<=8/min(w)
 weights+=1
# Exact finite dependent-pair toy tower checks (not Wilson): for positive 4x4
# rational joint weights and test functions in [0,1], conditional expectations
# bounded by respective maxima imply product expectation bounded by product.
tower=0
for a,b,c in product(range(1,6),repeat=3):
 w=[[F(1+(a*i+b*j+c*i*j)%11) for j in range(4)] for i in range(4)]
 f=[F(i,4) for i in range(4)];g=[F(4-j,4) for j in range(4)]
 B=max(sum(w[i][j]*f[i] for i in range(4))/sum(w[i][j] for i in range(4)) for j in range(4))
 G=max(sum(w[i][j]*g[j] for j in range(4))/sum(w[i]) for i in range(4))
 E=sum(w[i][j]*f[i]*g[j] for i,j in product(range(4),repeat=2))/sum(map(sum,w))
 assert E<=B*G
 tower+=1
print(json.dumps(dict(shapes=len(shapes),boxes=boxes,weighted_congestion_cases=weights,dependent_pair_tower_cases=tower,scope="exact finite graph and rational regressions only; no Wilson samples; no kernel"),indent=2))
