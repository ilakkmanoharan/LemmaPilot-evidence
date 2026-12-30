"""Finite exact rational checks, synthetic interpolation diagnostics, and
actual 1+1D SU(2) circle character-coefficient diagnostics. Requires scipy
for quadrature/Bessel diagnostics, no four-dimensional sampling."""
import json, math, random
from fractions import Fraction as F
from itertools import product
from scipy.integrate import quad
from scipy.special import ive

rng=random.Random(1307)
counts={k:0 for k in ['exact_moment','exact_overlap','entropy_identity','entropy_lower','tail_arithmetic','exact_midpoint','exact_twist_endpoint','interpolation_log_odds','interpolation_curvature','projected_covariance','bessel_ratio','fundamental_bound','actual_circle_kernel','actual_circle_screening','one_step_haar_formula','exact_geometric']}
for m in (2,4,8):
    for _ in range(40):
        w=[rng.randrange(1,60) for t in range(m)]; pi=[F(x,sum(w)) for x in w]
        lo,hi=min(pi),max(pi); K=hi/lo
        for g in range(m):
            for p in (1,2,3,4):
                I=sum((m*pi[t^g])**(-p) for t in range(m))/m
                assert K**p/m**(p+1)<=I<=K**p
                counts['exact_moment']+=1
            pair=sum(sum(float(pi[t^h])*math.log(float(pi[t^h]/pi[t^g])) for t in range(m)) for h in range(m))/m
            J=sum((float(t)-1/m)*math.log(float(m*t)) for t in pi)
            assert abs(pair-J)<1e-12
            counts['entropy_identity']+=1
        assert m*lo>=lo/hi;counts['exact_overlap']+=1
        D=math.log(float(K))
        assert J+1e-12>=D*(1-math.exp(-D))/m**2
        counts['entropy_lower']+=1
        for p,delta,C in [(F(1),F(1,2),F(3)),(F(3),F(2),F(1,2))]:
            # Algebraic evaluated tail integral once the analytic layer cake is used.
            assert 1+p*C/delta>1;counts['tail_arithmetic']+=1
# Finite positive fiber model: A_h sends (t,k) to (t xor h,k).
# Square weights make the midpoint tilt exactly rational.
for m in (2,4,8):
    for _ in range(10):
        w=[[F(rng.randrange(1,12)**2) for k in range(3)] for t in range(m)]
        Z=sum(map(sum,w)); pi=[sum(row)/Z for row in w];D=math.log(float(max(pi)/min(pi)))
        Cs=0.0
        for h in range(1,m):
            defect=[[math.log(float(w[t^h][k]/w[t][k])) for k in range(3)] for t in range(m)]
            mid=[[F(math.isqrt(int(w[t][k]*w[t^h][k]))) for k in range(3)] for t in range(m)]
            for t in range(m):
                assert mid[t]==mid[t^h];counts['exact_midpoint']+=1
                assert sum(w[t][k]*(w[t^h][k]/w[t][k]) for k in range(3))==sum(w[t^h])
                counts['exact_twist_endpoint']+=1
            def stats(s,t):
                a=[float(w[t][k])*math.exp(s*defect[t][k]) for k in range(3)]
                total=sum(a); mu=sum(a[k]*defect[t][k] for k in range(3))/total
                var=sum(a[k]*(defect[t][k]-mu)**2 for k in range(3))/total
                return mu,var
            def V(s):
                a=[stats(s,t)[0] for t in range(m)]; avg=sum(a)/m
                return sum((x-avg)**2 for x in a)/m
            Cs+=m*quad(V,0,.5,epsabs=1e-10)[0]
            for t in range(m):
                actual=math.log(float(pi[t]/pi[t^h]))
                expected=-quad(lambda s:stats(s,t)[0]-stats(s,t^h)[0],0,.5,epsabs=1e-10)[0]
                assert abs(actual-expected)<1e-9
                counts['interpolation_log_odds']+=1
                curvature=-stats(.5,t)[0]+quad(lambda s:s*(stats(s,t)[1]-stats(s,t^h)[1]),0,.5,epsabs=1e-10)[0]
                assert abs(actual-curvature)<1e-9
                counts['interpolation_curvature']+=1
        assert D*D<=Cs+1e-9
        counts['projected_covariance']+=1
# Actual SU(2) character diagnostics (scaled Bessel functions avoid overflow).
def char(n,x):
    if abs(x)<1e-14:return n+1
    if abs(x-math.pi)<1e-14:return (-1)**n*(n+1)
    return math.sin((n+1)*x)/math.sin(x)
def eta(r):return (1+r)/(1-r)**3-1
def tail(r,n):
    k=n+2
    return r**(n+1)*(k*k/(1-r)+2*k*r/(1-r)**2+r*(1+r)/(1-r)**3)
assert eta(F(1,16))==F(977,3375) and eta(F(1,16))<F(1,2)
for r in (F(1,16),F(1,8),F(1,4),F(1,2)):
    for n in (1,3,7,20):
        assert sum((j+1)**2*r**j for j in range(1,n+1))+tail(r,n)==eta(r)
        counts['exact_geometric']+=1
angles=[0.,.2,.7,1.1,math.pi/2,2.3,math.pi]
for beta in (.1,.5,1.,4.,16.,64.,128.):
    l=[float(ive(n+1,beta)/ive(1,beta)) for n in range(81)]
    cap=2*beta/(2*beta+3)
    assert l[1]<=cap+1e-13;counts['fundamental_bound']+=1
    for n in range(1,81):
        assert l[n]<=l[1]**n+1e-13;counts['bessel_ratio']+=1
    for N in (1,2,5):
        b=max(1,math.ceil(math.log(16)/(N*math.log1p(3/(2*beta)))))
        r=cap**(N*b); assert r<=1/16+1e-14
        coeff=[z**(N*b) for z in l[:21]]
        for x,y in product(angles,repeat=2):
            k=sum(coeff[n]*char(n,x)*char(n,y) for n in range(21))
            opposite=sum(coeff[n]*char(n,x)*char(n,math.pi-y) for n in range(21))
            rem=tail(r,20)
            assert abs(k-1)<=eta(r)+rem+1e-12 and k-rem>0
            counts['actual_circle_kernel']+=1
            assert max((k+rem)/(opposite-rem),(opposite+rem)/(k-rem))<3+1e-10
            counts['actual_circle_screening']+=1
    if beta<=4:
        Zbeta=2*float(ive(1,beta))*math.exp(beta)/beta
        for x,y in product(angles,repeat=2):
            A=math.exp(beta*math.cos(x)*math.cos(y))
            z=beta*math.sin(x)*math.sin(y)
            A*=math.sinh(z)/z if abs(z)>1e-12 else 1.
            k=sum(l[n]*char(n,x)*char(n,y) for n in range(81))
            assert abs(k-A/Zbeta)<=tail(cap,80)+1e-10
            counts['one_step_haar_formula']+=1
print(json.dumps({'status':'PASS','counts':counts,'scope':{'exact':'rational sector and paired midpoint checks; exact geometric-tail identity','floating':'synthetic entropy/interpolation quadrature and actual reduced 1+1D Wilson character formulas using scipy; not interval-certified or 3+1D data'}},indent=2,sort_keys=True))
