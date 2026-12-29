"""Synthetic finite-dimensional sanity checks only, not Wilson ensemble data."""
import json, math, platform
import numpy as np
from scipy.special import ive
import scipy
from pathlib import Path

def unit(x):
    return x/np.linalg.norm(x)

def qmul(x,y):
    a,u=x[0],x[1:]
    b,v=y[0],y[1:]
    return np.r_[a*b-u@v, a*v+b*u+np.cross(u,v)]

def product(x):
    return qmul(qmul(x[0],x[1]),x[2])

def A(r):
    if r<1e-3: return r/4-r**3/96
    return float(ive(2,r)/ive(1,r))

def logz(r):
    if r<1e-3: return r*r/8-r**4/384
    return float(r+math.log(2*ive(1,r)/r))

def kl(a,b):
    r,s=np.linalg.norm(a),np.linalg.norm(b)
    g=A(r)*a/r if r else np.zeros(4)
    return logz(s)-logz(r)-g@(b-a)

def segment_min(a,b):
    d=b-a
    t=np.clip(-a@d/(d@d),0.,1.) if d@d else 0.
    return np.linalg.norm(a+t*d)

def envelope(a,b):
    m=segment_min(a,b)
    return (np.linalg.norm(b-a)**2/2)*(min(.25,1/m) if m else .25)

def experiment():
    rgrid=np.geomspace(.001,1000,512)
    qs=np.array([A(r)/r for r in rgrid])
    aps=np.array([1-A(r)**2-3*A(r)/r for r in rgrid])
    assert np.all(aps>=-1e-11) and np.all(aps<=qs+1e-10)
    assert np.all(qs<=np.minimum(.25,1/rgrid)+1e-12)
    assert np.all(np.diff(qs)<0)
    rng=np.random.default_rng(20261229)
    max_ratio=0.
    max_excess=-float("inf")
    good=bad=0
    product_checks=0
    max_tel=-float("inf")
    for n in range(2048):
        beta=float([.01,.1,1.,10.,100.,1000.][n%6])
        base=rng.normal(size=(6,3,4))
        X=np.array([[unit(z) for z in row] for row in base])
        if n%4==0:
            # Aligned near-identity triples produce many high-radius segments.
            X=np.array([[unit(np.r_[1.,np.zeros(3)]+.04*rng.normal(size=4)) for z in row] for row in base])
        Y=np.array([[unit(z+(0.001 if n%2 else .1)*rng.normal(size=4)) for z in row] for row in X])
        eps=rng.choice([-1,1],size=6) if n%4 else np.ones(6)
        ep2=eps.copy()
        if n%7==0: ep2[0]*=-1
        v=np.array([eps[i]*product(X[i]) for i in range(6)])
        w=np.array([ep2[i]*product(Y[i]) for i in range(6)])
        dif=np.linalg.norm(v-w,axis=1)
        tel=np.linalg.norm(X-Y,axis=2).sum(axis=1)+np.abs(eps-ep2)
        max_tel=max(max_tel,float(np.max(dif-tel)))
        assert np.all(dif<=tel+2e-12)
        product_checks+=6
        S=float(dif.sum())
        a,b=beta*v.sum(axis=0),beta*w.sum(axis=0)
        assert np.linalg.norm(a-b)<=beta*S+2e-9
        D=kl(a,b); bound=envelope(a,b)
        tol=1e-9*(1+np.linalg.norm(a)+np.linalg.norm(b))
        assert D>=-tol and D<=bound+tol
        max_excess=max(max_excess,float(D-bound))
        if bound>1e-10: max_ratio=max(max_ratio,float(D/bound))
        if segment_min(a,b)>=beta: good+=1; coarse=beta*S*S/2
        else: bad+=1; coarse=beta*beta*S*S/8
        assert D<=coarse+tol
    # Antipodal segments and sharp small displacement checks.
    for r in (0.1,1.,10.,100.):
        a=np.array([r,0.,0.,0.])
        assert segment_min(a,-a)==0
        assert kl(a,-a)<=envelope(a,-a)+1e-9
    return {"scope":"synthetic numeric sanity checks, not a formal proof or gauge-ensemble observation",
            "seed":20261229,"radial_grid_count":len(rgrid),"r_min":float(rgrid[0]),"r_max":float(rgrid[-1]),
            "q_strictly_decreasing_on_grid":bool(np.all(np.diff(qs)<0)),
            "min_radial_variance":float(np.min(aps)),"max_radial_variance":float(np.max(aps)),
            "staple_cases":2048,"product_telescoping_checks":product_checks,
            "good_cases_c_equal_1":good,"bad_cases_c_equal_1":bad,
            "max_kl_minus_envelope":max_excess,"max_kl_to_envelope":max_ratio,
            "max_product_difference_minus_telescope":max_tel,"antipodal_cases":4,
            "python":platform.python_version(),"numpy":np.__version__,"scipy":scipy.__version__}
if __name__=="__main__":
    print(json.dumps(experiment(),indent=2))
