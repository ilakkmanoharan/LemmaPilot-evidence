"""Deterministic exact rational certificates + separately labeled SU(2) quadrature checks."""
from fractions import Fraction as Q
from itertools import product
import math, random, json
counts={}
def chk(name,cond):
    assert cond, name
    counts[name]=counts.get(name,0)+1
rng=random.Random(4301)
# Moment recurrence scalar implication at rational samples.
for i in range(3000):
    r=Q(rng.randrange(1,100),rng.randrange(1,100)); m1=Q(3,2)/r*Q(rng.randrange(101),100)
    m2=Q(5,2)*m1/r*Q(rng.randrange(101),100)
    chk("radial_moment_rational", r*r*m2<=Q(15,4))
for i in range(-1000,1001):
    d=Q(i,1000)
    chk("chord_wedge_rational",1-d*d<=2*(1-d))
for i in range(3000):
    n=Q(rng.randrange(100),rng.randrange(1,50)); N=n+Q(rng.randrange(100),37)
    r=Q(rng.randrange(1,100),19); s=r+Q(rng.randrange(100),23)
    chk("ratio_budget_rational",n/s<=N/r)
for i in range(3000):
    b=Q(rng.randrange(100),11); r=b*Q(rng.randrange(101),100); s=b*Q(rng.randrange(101),100)
    t=abs(2*r-s)+(2*r+s-abs(2*r-s))*Q(rng.randrange(101),100)
    chk("norm_deficit_rational",t+s-2*r<=2*b)
for i in range(3000):
    w=[Q(rng.randrange(1,100),100) for _ in range(4)]; sw=sum(w); w=[v/sw for v in w]
    r=[Q(rng.randrange(1,80),10) for _ in w]; C=sum(a*b for a,b in zip(w,r))
    M=Q(rng.randrange(1,80),9); v=[M*Q(rng.randrange(101),100) for _ in w]
    chk("bellman_step_rational",sum(a*b*c for a,b,c in zip(w,r,v))<=C*M)
for n in range(1,1001):
    n=Q(n); chk("rare_atom_rational",(1-1/n**2)+n**3/n**2==1-1/n**2+n)
for i in range(3000):
    x=Q(rng.randrange(-50,51),11); y=Q(rng.randrange(-50,51),11); k=Q(rng.randrange(101),100)
    c=k*x*y-Q(rng.randrange(101),100)
    chk("gram_margin_rational",x*x+y*y-2*c>=(1-k)*(x*x+y*y))
# Exact finite Markov path, direct squared likelihood vs normalized tilted path product.
for i in range(400):
    def row():
        w=[Q(rng.randrange(1,20)) for _ in range(2)]
        s=sum(w)
        return [x/s for x in w]
    p=[[row() for _ in range(2)] for _ in range(4)]
    q=[[row() for _ in range(2)] for _ in range(4)]
    R=[[sum(x*x/y for x,y in zip(pj[s],qj[s])) for s in range(2)] for pj,qj in zip(p,q)]
    direct=Q(0); tilted=Q(0)
    for seq in product(range(2),repeat=4):
        s=0; d=Q(1); h=Q(1); budget=Q(1)
        for j,t in enumerate(seq):
            l=p[j][s][t]**2/q[j][s][t]
            d*=l; h*=l/R[j][s]; budget*=R[j][s]; s=t
        direct+=d; tilted+=h*budget
    chk("squared_path_rational",direct==tilted)
    chk("path_worst_budget_rational",direct<=math.prod(max(x) for x in R))
# SU(2) radial Haar quadrature: Gauss-Chebyshev second kind.
# Approximate only. The JSON records only deterministic check counts.
N=512
nodes=[math.cos(math.pi*k/(N+1)) for k in range(1,N+1)]
weights=[2/(N+1)*math.sin(math.pi*k/(N+1))**2 for k in range(1,N+1)]
def radial(r):
    w=[a*math.exp(r*(t-1)) for a,t in zip(weights,nodes)]
    z=math.fsum(w); x=math.fsum(a*(1-t) for a,t in zip(w,nodes))/z
    x2=math.fsum(a*(1-t)**2 for a,t in zip(w,nodes))/z
    trans=math.fsum(a*(1-t*t)/3 for a,t in zip(w,nodes))/z
    return r+math.log(z), x, x2, trans
for r in [0.01,0.1,0.5,1,2,3,5,10,15,20,40,80,100,200,500,1000,2000]:
    z,x,x2,tr=radial(r)
    chk("numerical_radial_first",r*x<=1.5+1e-7)
    chk("numerical_radial_second",r*r*x2<=3.75+1e-7)
    chk("numerical_transverse",r*tr<=1+1e-7)
    chk("numerical_radial_variance",r*r*(x2-x*x)<=3.75+1e-7)
for b in [0.1,1,2,5,10,20,50,100,200,500]:
    global_v=radial(3*b)[0]-radial(b)[0]
    chk("numerical_global_rate",global_v<=2*b+1e-7)
    for rr,ss,cos in product([0,0.25,0.75,1],[0,0.25,0.75,1],[-1,-.5,0,.5,1]):
        r=rr*b; s=ss*b; t=math.sqrt(max(0,4*r*r+s*s-4*r*s*cos))
        v=radial(t)[0]+radial(s)[0]-2*radial(r)[0]
        chk("numerical_optimal_bound",v<=global_v+1e-7)
        # high shell: actual minimum of squared radius over t in [0,2]
        dot=r*s*cos; d2=r*r+s*s-2*dot
        tstar=max(0,min(2,(s*s-dot)/d2)) if d2>0 else 0
        R2=max(0,s*s+2*tstar*(dot-s*s)+tstar*tstar*d2)
        if R2>=0.01*b*b and R2>0:
            wedge=max(0,r*r*s*s-dot*dot)
            Vupper=3.75*d2/R2+wedge/(R2**1.5)
            chk("numerical_tilt_segment",v<=Vupper+1e-7)
exact=sum(v for k,v in counts.items() if "rational" in k)
numeric=sum(v for k,v in counts.items() if "numerical" in k)
print(json.dumps({"batch":"WAF-01","status":"PASS","exact_rational_checks":exact,"approximate_su2_quadrature_checks":numeric,"total_checks":exact+numeric,"counts":counts,"scope":"Synthetic finite rational algebra/path checks; deterministic SU(2) one-link quadrature only; no original joint-law samples or physical uniform proof."},indent=2,sort_keys=True))
