"""Exact synthetic arithmetic for UPSAM-C4; no physical counts."""
from itertools import product
from fractions import Fraction as Q
from math import ceil, log, sqrt
import json

def run():
    checks={}
    c=0
    for a,b,x,y in product(range(-5,6),repeat=4):
        dot=a*x+b*y
        wedge=a*y-b*x
        assert dot*dot+wedge*wedge==(a*a+b*b)*(x*x+y*y)
        c+=1
    checks['gram_identity_grid']=c
    c=0
    for m in range(1,51):
        for x in range(-m,m+1):
            q0=Q(m+x,2*m); qpi=Q(m-x,2*m)
            assert 0<=q0<=1 and 0<=qpi<=1 and q0+qpi==1
            assert q0-qpi==Q(x,m)
            c+=1
    checks['quadrature_grid']=c
    c=0
    for d,v,q in [(0,1,1),(3,4,5),(5,12,13),(7,24,25),(1,0,1)]:
        D=Q(d,q);V=Q(v,q)
        assert D*D+V*V==1
        for phasecos in (-1,0,1):
            p=Q(1,2)*(1+V*phasecos)
            q_=Q(1,2)*(1-V*phasecos)
            assert Q(0)<=p<=1 and p+q_==1
            c+=1
    checks['rational_duality_and_eraser']=c
    c=0
    for p,m,z,b in product(range(9),repeat=4):
        n=p+m+z+b
        assert p+m<=n and -n<=p-m<=n
        c+=1
    checks['all_herald_count_grid']=c
    c=0
    for truth,stat,cal in product(range(-4,5),range(5),range(5)):
        for e in range(-stat,stat+1):
            for k in range(-cal,cal+1):
                obs=truth+e; center=truth+k
                assert -(stat+cal)<=obs-center<=stat+cal
                c+=1
    checks['calibration_error_grid']=c
    alpha_measure=0.025; t=0.01
    n=ceil(log(4/alpha_measure)/(t*t))
    assert 4*__import__('math').exp(-n*t*t)<=alpha_measure
    return {'scope':'exact synthetic arithmetic; no experimental photon data',
            'status':'PASS','checks':checks,'total_cases':sum(checks.values()),
            'design':{'alpha_measure':alpha_measure,'component_radius':t,'heralds_per_phase':n,
                      'four_phases_total_heralds':4*n,'vector_radius':sqrt(2)*t}}

if __name__=='__main__':
    print(json.dumps(run(),indent=2))
