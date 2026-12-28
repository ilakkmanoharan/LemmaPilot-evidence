"""Deterministic synthetic regressions; not observational data."""
from fractions import Fraction as F
from itertools import product
from math import sqrt, exp
from random import Random
from collections import Counter
import json
counts=Counter()
def ck(key, condition):
    assert condition,key
    counts[key]+=1
# 03C: enumerate directed paths through BFS, independent of rectangle formula.
for a,b in product(range(21),repeat=2):
    frontier={(0,0)}
    allsites=set(frontier)
    for step in range(a+b):
        frontier={(i+di,j+dj) for i,j in frontier for di,dj in [(1,0),(0,1)] if i+di<=a and j+dj<=b}
        allsites.update(frontier)
    ck('03C.diamond',len(allsites)==(a+1)*(b+1) and frontier=={(a,b)})
    ck('03C.interval',len(allsites)-(a+b)-1==a*b)
    ck('03C.metric',(a+b)**2-(b-a)**2==4*a*b)
rng=Random(72903)
rounding=[]
for N in [8,16,32,64,128,256,512]:
    h=F(1,N); worst=0.0
    for _ in range(1000):
        u,v,A,B=[F(rng.randrange(0,8193),4096) for _ in range(4)]
        a=((u+A)//h-u//h)*h; b=((v+B)//h-v//h)*h
        D=4*(h*(A+B)+h*h)
        ck('03C.snap_order',a>=0 and b>=0 and abs(a-A)<h and abs(b-B)<h)
        ck('03C.snap_interval',abs(4*a*b-4*A*B)<=D)
        err=abs(2*sqrt(float(a*b))-2*sqrt(float(A*B)))
        ck('03C.snap_clock',err<=sqrt(float(D))+1e-12)
        worst=max(worst,err)
    rounding.append({'h':float(h),'max_sampled_tau_error':worst})
# 04C: independently expand reachable positions across all short capacity schedules.
for length in range(5):
    for vs in product(range(3),repeat=length):
        for r in range(5):
            frontier={r}
            for v in vs:
                frontier={x+j for x in frontier for j in range(v+1)}
            for R in range(10):
                ck('04C.reach',any(x>=R for x in frontier)==(r>=max(0,R-sum(vs))))
# Thin shell exact doubled-coordinate matching.
for m in range(1,21):
    for v in range(-4*m,1):
        ck('04C.shell',(4*m+v)>=0 and F(4*m+v,2)==2*m+F(v,2))
# Smooth Vaidya: m(v) ramps from 0 to 1 over v in [0,1], r(1)=2.
def mass(v): return min(1,max(0,v*v*(3-2*v)))
def rhs(v,r): return .5*(1-2*mass(v)/r)
def integrate(n,rk4):
    h=1/n; v=1.;r=2.; low=r
    for k in range(n):
        if rk4:
            k1=rhs(v,r); k2=rhs(v-h/2,r-h*k1/2); k3=rhs(v-h/2,r-h*k2/2); k4=rhs(v-h,r-h*k3)
            r-=h*(k1+2*k2+2*k3+k4)/6
        else: r-=h*rhs(v,r)
        v=1-(k+1)*h;low=min(low,r)
    return r,low
ref,_=integrate(16384,True); fine,_=integrate(32768,True)
ck('04C.reference',abs(ref-fine)<1e-10)
euler=[]
for n in [16,32,64,128,256,512]:
    r,low=integrate(n,False); e=abs(r-fine)
    ck('04C.euler',low>1 and e<1/n)
    euler.append({'steps':n,'r_at_0':r,'error_vs_rk4':e})
# Binary detector exact counts: independently enumerate both decision rules.
for D in range(1,31):
    for p,q in product(range(D+1),repeat=2):
        best=max(p+D-q,q+D-p,D) # including constant decision
        ck('04C.detector',best==D+abs(p-q))
# 07C: exact rational equation of state and sound-speed inequalities.
for x,beta in product([F(i,4) for i in range(65)], [F(j,16) for j in range(33)]):
    p=x+beta*x*x; rho=x+3*beta*x*x
    ck('07C.energy',rho+p==2*x+4*beta*x*x and rho>=p>=0 and -rho+3*p==2*x)
    cs2=(1+2*beta*x)/(1+6*beta*x)
    ck('07C.sound',F(1,3)<cs2<=1 and (cs2<1)==(beta*x>0))
for a,b,q in product(range(-10,11),repeat=3):
    ck('07C.exchange',a+q+b-q==a+b and ((a+q==a)==(q==0)))
# Ideal stationary external gravitating mass energy example, NOT a measurement.
G=6.67430e-11;c=299792458.
example={'delta_energy_J':100.,'delta_mass_kg':100/c**2,'radius_m':0.1,'delta_acceleration_m_s2':G*100/(c*c*.1**2)}
out={'case_counts':dict(counts),'total':sum(counts.values()),'clock_mesh_examples':rounding,'vaidya_rk4_reference_r_at_0':fine,'vaidya_euler':euler,'mass_energy_example':example}
print(json.dumps(out,indent=2,sort_keys=True))
