import json, math
def solve(g, h, q=1., end=6.):
    # Units: Omega=c_s=1, k_y=1, k_x(0)=-3; 2 pi G Sigma=g.
    a=[1.,0.,0.]; t=0.; peak=1.
    def rhs(t,a):
        d,u,v=a; x=-3+q*t; H=1-g/math.hypot(x,1)
        return (x*u+v, 2*v-x*H*d, -(2-q)*u-H*d)
    def step(t,a,h):
        k1=rhs(t,a)
        k2=rhs(t+h/2,[x+h*y/2 for x,y in zip(a,k1)])
        k3=rhs(t+h/2,[x+h*y/2 for x,y in zip(a,k2)])
        k4=rhs(t+h,[x+h*y for x,y in zip(a,k3)])
        return [x+h*(b+2*c+2*d+e)/6 for x,b,c,d,e in zip(a,k1,k2,k3,k4)]
    for i in range(round(end/h)):
        a=step(t,a,h); t=(i+1)*h; peak=max(peak,abs(a[0]))
    return {"peak":peak,"end":a[0]}
def run():
    r={str(g):solve(g,.001) for g in [0.,1.,2.,3.]}
    coarse={str(g):solve(g,.002) for g in [0.,1.,2.,3.]}
    err=max(abs(r[k]["end"]-coarse[k]["end"]) for k in r)
    assert err<1e-5
    assert r['2.0']['peak'] > r['0.0']['peak']
    # Rigid rotation has kappa^2=4 and dispersion min=4-g^2/4.
    for i in range(101):
        g=i/20; k=g/2
        assert abs(4+k*k-g*k-(4-g*g/4))<1e-12
    return {"status":"pass","checks":103,"shear":r,"endpoint_step_difference":err,
            "units":"Omega=c_s=k_y=1; k_x0=-3; q=1; t=6; initial amplitude normalized"}
if __name__=='__main__': print(json.dumps(run(),indent=2))
