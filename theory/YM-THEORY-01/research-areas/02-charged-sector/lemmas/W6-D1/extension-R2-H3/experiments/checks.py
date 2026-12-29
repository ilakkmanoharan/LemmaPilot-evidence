"""Exact synthetic rational finite partition checks, not Wilson simulation."""
from fractions import Fraction as F
import json
def simplex(n):
    for a in range(n+1):
        for b in range(n-a+1):
            yield (F(a,n),F(b,n),F(n-a-b,n))
pairs=events=sharp=0
for n in range(1,19):
    laws=list(simplex(n))
    for p in laws:
        for q in laws:
            alpha=sum(min(x,y) for x,y in zip(p,q))
            for x,y in zip(p,q):
                if x+y:
                    l,r=2*x/(x+y),2*y/(x+y)
                    t=min(l,r)
                    assert l*r==t*(2-t)
            pairs+=1
            for mask in range(8):
                pe=sum(p[i] for i in range(3) if not(mask>>i&1))
                qe=sum(q[i] for i in range(3) if mask>>i&1)
                e=max(pe,qe)
                assert alpha<=pe+qe
                if e<=F(1,2):
                    assert alpha*(2-alpha)<=4*e*(1-e)
                events+=1
for n in range(1,101):
    for j in range(n//2+1):
        u=F(j,n)
        assert (2*u)*(2*(1-u))==(2*u)*(2-2*u)
        sharp+=1
print(json.dumps({"law_pairs":pairs,"event_cases":events,"binary_cases":sharp,"scope":"exact rational algebra only"}))
