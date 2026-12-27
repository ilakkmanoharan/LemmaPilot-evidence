import math,json,random
from math import sin,cos,log,exp,cosh,sinh,tanh,pi,atan2
rng=random.Random(721); checks=0
A,B,d,m,R=1.1,2.3,.18,3,5.0
def density(r,theta):
    K=m*d/A*log(R/r); y=m*(theta+B/A*log(r/R))
    return 1/(cosh(K)+sinh(K)*cos(y))
def f(y): return m*d*sin(y)
def rk(y,s):
    h=s/300
    for _ in range(300):
        p=f(y); q=f(y+h*p/2); u=f(y+h*q/2); v=f(y+h*u)
        y+=h*(p+2*q+2*u+v)/6
    return y
err=0.0
for _ in range(128):
    s=rng.uniform(0,2); y0=rng.uniform(-pi,pi)
    exact=2*atan2(exp(m*d*s)*sin(y0/2),cos(y0/2))
    error=abs(rk(y0,s)-exact); err=max(err,error); assert error<2e-8; checks+=1
max_flux=max_four=max_pde=0.0
for r in [4.8,4,3,2,1,.5]:
    K=m*d/A*log(R/r); N=4096
    vals=[density(r,2*pi*i/N-B/A*log(r/R)) for i in range(N)]
    flux=sum(vals)/N; amp=sum(v*cos(m*2*pi*i/N) for i,v in enumerate(vals))/N
    max_flux=max(max_flux,abs(flux-1)); max_four=max(max_four,abs(amp+tanh(K/2)))
    assert abs(flux-1)<1e-10 and abs(amp+tanh(K/2))<1e-10; checks+=2
    assert abs(density(r,pi/m-B/A*log(r/R))/density(r,-B/A*log(r/R))-exp(2*K))<1e-9; checks+=1
    for _ in range(48):
        th=rng.uniform(-pi,pi); h=1e-5
        def ang(t): return density(r,t)*(B+d*sin(m*(t+B/A*log(r/R))))
        residual=(-A*(density(r+h,th)-density(r-h,th))+(ang(th+h)-ang(th-h))/r)/(2*h*r)
        max_pde=max(max_pde,abs(residual)); assert abs(residual)<2e-5; checks+=1
print(json.dumps(dict(status="pass",checks=checks,parameters=dict(A=A,B=B,delta=d,m=m,R=R),max_phase_error=err,max_flux_error=max_flux,max_fourier_error=max_four,max_continuity_residual=max_pde,contrast_at_half=exp(2*m*d/A*log(R/.5)),mode_at_half=tanh(m*d/A*log(R/.5)/2)),indent=2))
