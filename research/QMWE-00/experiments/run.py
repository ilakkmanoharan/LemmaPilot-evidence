"""Deterministic numerical/analytic regression, not physical data."""
from math import pi, sin, cos, sqrt, isclose
import json
def run():
    out=[]
    for n in (8,16,32,64,128,256):
        a=2*pi/n; k=1; K=1/a**2
        w2=4*K*sin(k*a/2)**2
        q=[cos(j*a) for j in range(n)]
        residual=max(abs(K*(q[(j+1)%n]-2*q[j]+q[(j-1)%n])+w2*q[j]) for j in range(n))
        assert residual<1e-9
        out.append(dict(N=n,omega=sqrt(w2),continuum_error=abs(1-sqrt(w2)),eigen_residual=residual))
    assert all(a["continuum_error"]>b["continuum_error"] for a,b in zip(out,out[1:]))
    assert isclose(abs(1+1j)**2+abs(1-1j)**2,4)
    return {"model":"periodic linear oscillator, c=k=m=1","cases":out,"status":"synthetic regression only"}
if __name__=='__main__': print(json.dumps(run(),indent=2))
