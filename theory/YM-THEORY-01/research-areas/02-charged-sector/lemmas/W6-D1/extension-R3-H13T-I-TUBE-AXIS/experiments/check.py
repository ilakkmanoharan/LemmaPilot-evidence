"""Exact rational regressions, not Gibbs samples or proof of a general theorem."""
from fractions import Fraction as F
from itertools import product
import json
def dot(a,b): return sum(x*y for x,y in zip(a,b))
def mv(A,v): return tuple(dot(row,v) for row in A)
def tr(A): return tuple(zip(*A))
def mm(A,B): return tuple(tuple(dot(row,col) for col in tr(B)) for row in A)
def mul(s,A): return tuple(tuple(s*x for x in row) for row in A)
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def norm(a): return dot(a,a)
def eye(n): return tuple(tuple(F(i==j) for j in range(n)) for i in range(n))
I=eye(3)
def rot(q):
 a,b,c,d=map(F,q); N=a*a+b*b+c*c+d*d
 return tuple(tuple(x/N for x in row) for row in (
 (a*a+b*b-c*c-d*d,2*(b*c-a*d),2*(b*d+a*c)),
 (2*(b*c+a*d),a*a-b*b+c*c-d*d,2*(c*d-a*b)),
 (2*(b*d-a*c),2*(c*d+a*b),a*a-b*b-c*c+d*d)))
rotations=[rot(q) for q in [(1,0,0,0),(0,1,0,0),(0,0,1,0),(1,1,1,0),(2,1,-1,1)]]
axes=[(F(1),F(0),F(0)),(F(0),F(1),F(0)),(F(0),F(0),F(1)),(F(3,5),F(4,5),F(0)),(F(-3,5),F(0),F(4,5))]
# tree gauge, edges 0->1,1->2,2->3, then chords 0->2,1->3; arrow stores transport from endpoint b to a.
edges=[(0,1,F(2)),(1,2,F(3)),(2,3,F(5)),(0,2,F(7)),(1,3,F(11))]
# root walks: 0->1->2->0 and 0->1->2->3->1->0, counting repeated 0->1
walks=[[0,1,3],[0,1,2,4,0]]
def e_def(v,T,e):
 a,b,w=edges[e]; return norm(sub(v[a],mv(T[e],v[b])))
def energy(v,T): return sum(w*e_def(v,T,i) for i,(_,_,w) in enumerate(edges))
def rayleigh(v,T):
 return sum(w*(norm(v[a])+norm(v[b])-2*dot(v[a],mv(T[i],v[b]))) for i,(a,b,w) in enumerate(edges))
R=[sum(1/edges[i][2] for i in walk) for walk in walks]
C=max(sum(r*walk.count(i) for r,walk in zip(R,walks)) for i in range(len(edges)))
checks=dict(orthogonality=0,rayleigh=0,walk=0,tree_upper=0,gauge=0,pair_bound=0,scalar=0)
for A in rotations:
 assert mm(tr(A),A)==I; checks['orthogonality']+=1
for A,B,sa,sb in product(rotations,rotations,(-1,1),(-1,1)):
 T=[I,I,I,mul(sa,A),mul(sb,B)]
 for v in product(axes[:3],repeat=4):
  E=energy(v,T)
  assert E==rayleigh(v,T); checks['rayleigh']+=1
  K=sum(norm(sub(v[0],mv(H,v[0]))) for H in T[3:])
  assert K<=C*E; checks['walk']+=1
  G=[rotations[i] for i in range(4)]
  vt=tuple(mv(g,x) for g,x in zip(G,v))
  Tt=[mm(mm(G[a],T[i]),tr(G[b])) for i,(a,b,w) in enumerate(edges)]
  assert energy(vt,Tt)==E; checks['gauge']+=1
 for u in axes:
  E=energy((u,)*4,T)
  assert E==sum(edges[i][2]*norm(sub(u,mv(T[i],u))) for i in [3,4]); checks['tree_upper']+=1
# exact determinant inequality for two eigenvalues, using rational s,t and orthogonal or collinear axes.
for s,t in product([F(1,10),F(1,2),F(1)],repeat=2):
 for sin2 in [F(0),F(1)]:
  l,m=(min(s,t),max(s,t)) if sin2 else (F(0),s+t)
  assert l*m==s*t*sin2 and s*t*sin2 <= l*(s+t);checks['pair_bound']+=1
for s,t in product(range(-3,4),repeat=2):
 for x,y in product(range(-2,3),repeat=2):
  assert (s*x+t*y)**2 <= (s*s+t*t)*(x*x+y*y);checks['scalar']+=1
# Half-turns about i,j give K=diag(4,4,8).
assert [sum(norm(sub(u,mv(H,u))) for H in rotations[1:3]) for u in axes[:3]]==[4,4,8]
print(json.dumps({'method':'deterministic exact rational (Fraction); no Wilson samples','counts':checks,'total':sum(checks.values()),'root_walk_congestion':str(C),'half_turn_K_diagonal':[4,4,8]},indent=2))
