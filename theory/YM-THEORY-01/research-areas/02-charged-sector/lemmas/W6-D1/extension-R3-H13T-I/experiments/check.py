"""Exact scalar regressions only; not measurements or physical Wilson integration."""
from fractions import Fraction as F
from itertools import product
import json
g=[F(j,10) for j in range(11)]
a=b=c=0
for r,x,y in product(g,repeat=3):
    if x<=r and y<=r:
        assert x*y<=r*r
        a+=1
for p,q,u in product(g,repeat=3):
    if p<=q:
        assert q*u+(1-q)<=1-p*(1-u)
        b+=1
for p,r,n in product(g,g,range(8)):
    weights=sum((p**k*(1-p)**(n-k)*r**(2*k))*__import__('math').comb(n,k) for k in range(n+1))
    assert weights==(1-p*(1-r*r))**n
    c+=1
print(json.dumps({"scope":"exact rational scalar regression, not physical or Lean proof","two_edge":a,"conditional_mixture":b,"independent_bernoulli_product":c,"total":a+b+c},indent=2))
