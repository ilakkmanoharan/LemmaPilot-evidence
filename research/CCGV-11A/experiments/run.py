import math,random,json
rng=random.Random(1121); checks=0; max_null=0; max_rk=0
for _ in range(256):
    E=[rng.randint(-100,100) for _ in range(3)]
    B=[rng.randint(-100,100) for _ in range(3)]
    twice_rho=sum(x*x for x in E+B)
    S=E[0]*B[1]-E[1]*B[0]
    null=twice_rho-2*S-E[2]**2-B[2]**2
    square=(E[0]-B[1])**2+(E[1]+B[0])**2
    assert null==square and null>=0; checks+=2
    theta=rng.randint(-10,10); losses=[rng.randint(0,9) for _ in range(8)]
    end=theta-sum(losses)-rng.randint(0,4)
    assert end<=theta-sum(losses)
    if sum(losses)>theta: assert end<0
    checks+=1
for q in [.05,.2,1,3]:
    for theta0 in [-2,-.3,0,1,3]:
        c=math.sqrt(2*q); ang=math.atan(theta0/c); tmax=math.sqrt(2/q)*(ang+math.pi/2)
        dt=.8*tmax/4096; theta=theta0
        def f(t): return -.5*t*t-q
        for _ in range(4096):
            a=f(theta); b=f(theta+dt*a/2); d=f(theta+dt*b/2); e=f(theta+dt*d)
            theta+=dt*(a+2*b+2*d+e)/6
        exact=c*math.tan(ang-math.sqrt(q/2)*(.8*tmax))
        err=abs(theta-exact); max_rk=max(max_rk,err); assert err<2e-7; checks+=1
print(json.dumps(dict(status="pass",checks=checks,maximum_Riccati_error=max_rk,focus_bound_q_one_theta_zero=math.pi/math.sqrt(2),scope="classical algebra and scalar ODE, not EYM evolution"),indent=2))
