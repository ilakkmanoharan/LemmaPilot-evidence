"""Ideal analytic draining-bathtub parameter checks, not astrophysical data."""
from math import sqrt, isclose
import json
def run():
    cases=[]
    for A in (0.5,1.,2.):
        for B in (0.,.5,1.,2.):
            cs=1.25; rH=A/cs; rE=sqrt(A*A+B*B)/cs
            assert isclose(-A/rH,-cs) and rE>=rH
            assert isclose(rH,rE)==(B==0)
            cases.append(dict(A=A,B=B,cs=cs,horizon=rH,ergosurface=rE))
    scalings=[]
    for r in (1.,2.,4.,8.):
        a_v=1/r**3; a_g=1/r**2
        scalings.append(dict(r=r,vortex=a_v,gravity=a_g,ratio=a_v/a_g))
    assert isclose(scalings[1]["ratio"],.5)
    assert isclose(1*2/2**2,1/2)
    return {"cases":cases,"scalings":scalings,
            "status":"synthetic idealized checks; no gravitational equivalence"}
if __name__=='__main__': print(json.dumps(run(),indent=2))
