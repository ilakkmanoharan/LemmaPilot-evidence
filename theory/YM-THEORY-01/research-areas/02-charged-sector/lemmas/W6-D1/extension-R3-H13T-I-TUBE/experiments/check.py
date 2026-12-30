"""Exact finite rational algebra regressions; no sampled Wilson data."""
from fractions import Fraction as Q
from itertools import product
from math import factorial
import json
nq=0
for x,y,z in product(range(-3,4), repeat=3):
    s=x*x+y*y+z*z
    a,b,c,d=Q(1-s,1+s),Q(2*x,1+s),Q(2*y,1+s),Q(2*z,1+s)
    assert a*a+b*b+c*c+d*d==1
    plus=(0,2*b,2*c,0)
    minus=(2*a,0,0,2*d)
    assert sum(t*t for t in plus)==4*(b*b+c*c)
    assert sum(t*t for t in minus)==4*(a*a+d*d)
    assert sum(t*t for t in plus+minus)==4
    nq+=1
na=0
for x,y in product(range(-6,7),repeat=2):
    s=x*x+y*y
    u,v,w=Q(2*x,1+s),Q(2*y,1+s),Q(1-s,1+s)
    assert u*u+v*v+w*w==1
    assert 4*(1-u*u)+4*(1-v*v)==4*(1+w*w)>=4
    na+=1
nv=0
for r in range(1,21):
    for B in (Q(1,10),Q(1,2),Q(3,4),Q(1)):
        volume=Q(2**r,factorial(2*r))*B**(2*r)
        previous_coefficient=Q(2**(r-1),factorial(2*r-2))
        recurrence=2*previous_coefficient*B**(2*r)/((2*r-1)*(2*r))
        assert recurrence==volume and 0<volume<=1
        nv+=1
print(json.dumps({"quaternion_cases":nq,"axis_cases":na,"simplex_rational_cases":nv,
                  "total":nq+na+nv,"verdict":"pass","scope":"deterministic rational identities only; not Haar or Wilson simulation"},indent=2))
