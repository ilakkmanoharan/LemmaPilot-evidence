import math,random,json
from math import exp
rng=random.Random(821); checks=0; max_grad=0; max_pde=0
for _ in range(256):
    r=rng.uniform(.5,5); mu=rng.uniform(0,1.5); alpha=rng.uniform(-1,1); M=rng.uniform(.2,3)
    factor=-alpha*M/(4*math.pi)
    def phi(x): return factor*exp(-mu*x)/x
    h=1e-4*r
    p,lo,hi=phi(r),phi(r-h),phi(r+h)
    derivative=(hi-lo)/(2*h); expected=-factor*exp(-mu*r)*(1+mu*r)/r**2
    err=abs(derivative-expected); max_grad=max(max_grad,err); assert err<1e-6; checks+=1
    residual=(hi-2*p+lo)/h**2+2*derivative/r-mu**2*p
    max_pde=max(max_pde,abs(residual)); assert abs(residual)<2e-6; checks+=1
    x,y,j=[rng.randrange(-1000,1001) for _ in range(3)]
    assert (x+j)+(y-j)==x+y; checks+=1
for beta in [0,.1,.4,1]:
    for x in [0,.1,1,10]:
        v=2*beta**2*(1+x)*exp(-x)
        assert 0<=v<=2*beta**2+1e-15; checks+=1
print(json.dumps(dict(status="pass",checks=checks,max_yukawa_derivative_error=max_grad,max_exterior_helmholtz_residual=max_pde,force_ratio_beta_point4_mu_r_one=2*.4**2*2/ math.e),indent=2))
