"""Synthetic deterministic checks, not an actual Wilson ensemble simulation."""
from math import log, sqrt
from scipy.integrate import quad
from scipy.special import ive
from fractions import Fraction as F
from itertools import product
import json, platform, scipy

def psi(r):
    return 0.0 if r == 0 else log(2*ive(1,r)/r)+r

def A(r):
    return 0.0 if r == 0 else ive(2,r)/ive(1,r)

def quadrature(r):
    def f(t): return (max(0,1-t*t)**0.5)*__import__("math").exp(r*(t-1))
    z=quad(f,-1,1,epsabs=1e-12,epsrel=1e-11)[0]
    m=quad(lambda t:t*f(t),-1,1,epsabs=1e-12,epsrel=1e-11)[0]
    from math import pi
    return log(2*z/pi)+r,m/z

def divergence(r,s,c):
    return psi(s)-psi(r)-A(r)*(s*c-r)

def bound(r,s,c):
    return (s-r)**2/2+s*(1-c)

def affinity_log(r,s,c):
    return psi(sqrt(max(0,r*r+s*s+2*r*s*c))/2)-(psi(r)+psi(s))/2

def run():
    vals=[0,0.01,0.1,0.5,1,2,4,8,16,32,64,100]
    cs=[-1,-0.9,-0.5,0,0.5,0.9,0.99,1]
    qerr=[0.0,0.0]
    for r in vals:
        p,m=quadrature(r)
        qerr[0]=max(qerr[0],abs(p-psi(r)))
        qerr[1]=max(qerr[1],abs(m-A(r)))
    assert max(qerr)<2e-9
    min_kl=float('inf'); worst_bound=0; max_decomp=0; max_aff=0
    for r,s,c in product(vals,vals,cs):
        d=divergence(r,s,c)
        radial=psi(s)-psi(r)-A(r)*(s-r)
        angular=A(r)*s*(1-c)
        min_kl=min(min_kl,d)
        worst_bound=max(worst_bound,d-bound(r,s,c))
        max_decomp=max(max_decomp,abs(d-radial-angular))
        max_aff=max(max_aff,affinity_log(r,s,c))
        assert radial>=-1e-9 and d>=-1e-9 and d<=bound(r,s,c)+1e-9
        assert affinity_log(r,s,c)<=1e-9
        assert abs(d-radial-angular)<1e-9
        if r==s: assert abs(d-r*A(r)*(1-c))<1e-9
    # Exact rational checks of the scalar algebra only.
    n=0
    for a,s,c in product([F(i,10) for i in range(11)],[F(i,3) for i in range(31)],[F(i,10) for i in range(-10,11)]):
        assert 0<=a*s*(1-c)<=s*(1-c)
        n+=1
    examples=[{'r':r,'A':float(A(r)),'antipodal_KL':float(divergence(r,r,-1)),
               'angular_KL_cos_0_99':float(divergence(r,r,0.99))} for r in [1,8,32,100]]
    return dict(scope="synthetic deterministic floating quadrature and exact rational scalar algebra; no lattice ensemble or Lean kernel",
        python=platform.python_version(),scipy=scipy.__version__,quadrature_radii=len(vals),max_logZ_error=qerr[0],max_mean_error=qerr[1],
        evaluated_triples=len(vals)**2*len(cs),minimum_KL=min_kl,max_upper_bound_violation=worst_bound,max_decomposition_error=max_decomp,
        max_log_affinity=max_aff,exact_rational_scalar_cases=n,examples=examples)
if __name__=='__main__': print(json.dumps(run(),indent=2))
