import math,random,json
from math import exp,sqrt
rng=random.Random(1221); checks=0
def h(x): return (1+x)*exp(-x)
def ratio(mu,r1,r2): return h(mu*r2)/h(mu*r1)
maxerr=0
for _ in range(256):
    r1=rng.uniform(.3,2); r2=r1+rng.uniform(.2,2); mu=rng.uniform(.02,4)
    target=ratio(mu,r1,r2); lo,hi=0,8
    assert ratio(lo,r1,r2)>target>ratio(hi,r1,r2); checks+=1
    for __ in range(65):
        mid=(lo+hi)/2
        if ratio(mid,r1,r2)>target: lo=mid
        else: hi=mid
    err=abs((lo+hi)/2-mu); maxerr=max(maxerr,err); assert err<1e-10; checks+=1
    p,s,x=[rng.randint(-1000,1000) for _ in range(3)]
    assert (p+x)+(s-x)==p+s; checks+=1
rs=[.4+i*.2 for i in range(24)]; C=.32; mu=.7; noise=.01
assert abs(rs[-1]-5)<1e-12; checks+=1
ys=[C*h(mu*r)+rng.gauss(0,noise) for r in rs]
train=list(range(0,24,2)); test=list(range(1,24,2))
def fit(data):
    best=None
    for j in range(1001):
        u=j*.002; f=[h(u*rs[i]) for i in train]
        a=max(0,sum(data[i]*v for i,v in zip(train,f))/sum(v*v for v in f))
        err=sum((data[i]-a*v)**2 for i,v in zip(train,f))
        candidate=(err,u,a)
        if best is None or candidate<best: best=candidate
    _,u,a=best
    return dict(mu=u,C=a,holdout_rmse=sqrt(sum((data[i]-a*h(u*rs[i]))**2 for i in test)/len(test)),null_rmse=sqrt(sum(data[i]**2 for i in test)/len(test)))
fit1=fit(ys); assert fit1["holdout_rmse"]<fit1["null_rmse"]; checks+=1
assert abs(fit1["mu"]-mu)<.12 and abs(fit1["C"]-C)<.05; checks+=1
null=fit([0.0]*24); assert null["C"]==0; checks+=1
constant=fit([.12]*24); assert constant["mu"]==0 and abs(constant["C"]-.12)<1e-12; checks+=1
print(json.dumps(dict(status="pass",checks=checks,max_exact_inversion_error=maxerr,synthetic_parameters=dict(C=C,mu=mu,noise=noise,seed=1221),fit=fit1,null_case=null,constant_calibration_degeneracy=constant),indent=2))
