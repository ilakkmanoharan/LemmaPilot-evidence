from fractions import Fraction as F
from itertools import product
import json
def conv(p,q):
 m=len(p)
 return tuple(sum(p[i]*q[(j-i)%m] for i in range(m)) for j in range(m))
def alpha(p): return len(p)*min(p)
def product_value(xs):
 v=F(1)
 for x in xs:v*=x
 return v
def laws(m,d):
 for a in product(range(d+1),repeat=m):
  if sum(a)==d:yield tuple(F(x,d) for x in a)
counts={"convolution_pairs":0,"convolution_triples":0,"bridge_concavity":0,"conditional_tower":0,"two_state_norm":0}
for m in (2,3,4):
 ps=list(laws(m,4))
 for p,q in product(ps,repeat=2):
  assert alpha(conv(p,q)) >= 1-(1-alpha(p))*(1-alpha(q))
  counts["convolution_pairs"]+=1
  for w in (F(0),F(1,3),F(1,2),F(1)):
   mixed=tuple(w*x+(1-w)*y for x,y in zip(p,q))
   assert alpha(mixed)>=w*alpha(p)+(1-w)*alpha(q)
   counts["bridge_concavity"]+=1
 for p,q,r in product(list(laws(m,2)),repeat=3):
  assert alpha(conv(conv(p,q),r))>=1-(1-alpha(p))*(1-alpha(q))*(1-alpha(r))
  counts["convolution_triples"]+=1
# Correlated binary good steps: each next success parameter depends on prior history.
for eps,q0,q1,q2 in product((F(0),F(1,3),F(2,3),F(1)),repeat=4):
 probs=(q0,q1,q2)
 mass=F(0)
 for x,y,z in product((0,1),repeat=3):
  p=(q0 if x else 1-q0)
  v=q1 if x else q2
  p*=v if y else 1-v
  v=q1 if y else q2
  p*=v if z else 1-v
  mass+=p*product_value([1-eps*x,1-eps*y,1-eps*z])
 assert mass<=(1-eps*q0)*(1-eps*min(q1,q2))**2
 counts["conditional_tower"]+=1
# Exact symmetric two-state centered eigenvalue and pair TV coefficient of powers.
for e in (F(i,20) for i in range(1,11)):
 a=1-e;b=e
 for n in range(1,21):
  assert a+b==1 and abs(a-b)==abs(1-2*e)**n
  assert (a-b)**2==(1-2*e)**(2*n)
  counts["two_state_norm"]+=1
  a,b=a*(1-e)+b*e,a*e+b*(1-e)
print(json.dumps({ **counts,"scope":"Exact finite rational regressions only; no Wilson measures or Lean kernel."},indent=2))
