"""Synthetic quadrature only; no Wilson gauge-ensemble data."""
import json, math
from scipy.integrate import quad


def moments(r):
    # Rescale near concentration for stable integration; truncate only at physical support.
    k = max(1., r)
    top = 2*k
    def integ(n):
        return quad(lambda z: z**n * math.exp(-r*z/k)*math.sqrt(z*(2-z/k)),
                    0, top, epsabs=1e-11, epsrel=1e-11, limit=300)[0]
    v0,v1,v2 = (integ(i) for i in range(3))
    ey = v1/v0/k
    ey2 = v2/v0/k**2
    # Z = 2/pi * exp(r) * k^(-3/2) * v0
    return r+math.log(2/math.pi)+math.log(v0)-1.5*math.log(k), 1-ey, ey2-ey**2, ey2


def run():
    radii = [0., .001,.01,.1,.3,1.,2.,4.,8.,16.,32.,64.,128.,256.,512.]
    data = {r:moments(r) for r in radii}
    for r, (_, a, var, ey2) in data.items():
        assert 0 <= a+1e-10 <= min(1.,r)+1e-9
        assert -1e-12 <= var <= 1+1e-10
        if r>0: assert ey2 <= 15/(4*r*r)+1e-10
    n=0; largest_ratio=0.
    for r in radii:
        for s in radii:
            pr,a,_,_=data[r]; ps,*_=data[s]
            actual=ps-pr-a*(s-r)
            b=.5*(s-r)**2
            if r>0 and s>0:
                q=s/r; b=min(b,3.75*(q-1-math.log(q)))
            assert -1e-9 <= actual <= b+1e-8,(r,s,actual,b)
            if b>1e-8: largest_ratio=max(largest_ratio,actual/b)
            n+=1
    return {"radius_cases":len(radii),"ordered_pairs":n,"max_observed_cost_to_bound_ratio":largest_ratio,
            "scope":"synthetic 1D quadrature, no empirical Wilson data or kernel proof"}

if __name__=='__main__':
    print(json.dumps(run(),indent=2))
