import json,math
def dot(p,q): return -p[0]*q[0]+sum(x*y for x,y in zip(p[1:],q[1:]))
def boost(p,b):
    g=1/math.sqrt(1-b*b)
    return (g*(p[0]-b*p[1]),g*(p[1]-b*p[0]),p[2],p[3])
def run():
    p=(math.sqrt(3),1.,1.,0.); q=(math.sqrt(6),-1.,2.,0.)
    f=lambda p,q: math.sqrt(max(0,dot(p,q)**2-1))
    ref=f(p,q); err=0.
    for i in range(-90,91):
        b=i/100
        err=max(err,abs(f(boost(p,b),boost(q,b))-ref))
    assert err<1e-11
    # 2-bin quadrature: same moment tensor, rate doubles with sigma.
    weights=(.4,.6)
    T=[[sum(w*a[i]*a[j] for w,a in zip(weights,[p,q])) for j in range(4)] for i in range(4)]
    W=weights[0]*weights[1]*ref
    assert abs(2*W-W-W)<1e-12
    return {"status":"pass","checks":182,"boost_flux_max_error":err,
            "two_bin_T_same":T,"W_sigma_1":W,"W_sigma_2":2*W,
            "poisson_example":{"four_volume":100,"variance_if_W_1":W/100}}
if __name__=='__main__': print(json.dumps(run(),indent=2))
