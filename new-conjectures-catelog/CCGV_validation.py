"""Deterministic synthetic checks of the restricted CCGV models (not physical data)."""
from fractions import Fraction as F
from math import cos,sin,pi,sqrt,log,tan,radians,isclose
from collections import Counter
counts=Counter()
def check(code, ok):
    assert ok, code
    counts[code]+=1
for q in [F(0),F(1,3),F(3,4),F(1),F(4,3)]:
    for r0 in [F(0),F(1),F(17,3)]:
        r=r0
        for n in range(13):
            check('01',r==r0*q**n)
            r*=q
for A in [F(1,3),F(2),F(7)]:
    for R in [F(2),F(9)]:
        a=F(1)
        t=(R**2-a**2)/(2*A)
        check('02',R**2-2*A*t==a**2)
        for r in [a,R]:
            check('02',r*(A/r)==A)
for M in [F(1),F(2),F(5)]:
    for k in [F(4),F(6),F(7),F(10),F(20)]:
        R=k*M; L2=M*R**2/(R-3*M)
        Vp=2*M/R**2-2*L2/R**3+6*M*L2/R**4
        Vpp=-4*M/R**3+6*L2/R**4-24*M*L2/R**5
        check('03',Vp==0)
        check('03',Vpp==2*M*(R-6*M)/(R**3*(R-3*M)))
        check('03',(Vpp>0)==(R>6*M))
for q in [F(0),F(1,2),F(3,4),F(1)]:
    L=F(12)
    for n in range(1,13):
        L*=q*F(3,4)
        check('04',L<=12*q**n)
for M in [1,1e3,4e6]:
    r=(2*M)**(1/3)
    check('05',isclose(2*M/r**3,1,rel_tol=1e-12))
for A,B in [(1,2),(3,4),(5,12)]:
    check('05',A*A+B*B==(-A)*(-A)+(-B)*(-B))
for p in [7,12,20,35]:
    v=233; vr=-v*tan(radians(p))
    check('06',isclose(abs(vr/v),tan(radians(p)),rel_tol=1e-12))
for n in [32,64,128]:
    for m in range(1,5):
        for theta0 in [0,.37,1.2]:
            re=sum(cos(m*(theta0+2*pi*j/n)) for j in range(n))/n
            im=sum(sin(m*(theta0+2*pi*j/n)) for j in range(n))/n
            check('07',abs(re)<1e-12 and abs(im)<1e-12)
# Algebraic toy metric-compatible Euclidean constant-metric divergence example: X=C I, C=a*x+b*y.
for a,b in [(0,0),(1,0),(0,2),(1,-3)]:
    h=F(1,100)
    C=lambda x,y:a*x+b*y
    divx=(C(h,0)-C(-h,0))/(2*h)
    divy=(C(0,h)-C(0,-h))/(2*h)
    check('08',(divx,divy)==(a,b))
for n in range(1,9):
    for m in range(n+1):
        fibers=Counter(x>>(n-m) for x in range(2**n))
        check('09',len(fibers)==2**m and set(fibers.values())=={2**(n-m)})
for scale in [F(1,5),F(1),F(7),F(100)]:
    for q in [F(1,3),F(1),F(5,4)]:
        for x in [F(0),F(1),F(17,3)]:
            check('10',q*scale*x/scale==q*x)
for a in range(-9,10):
    for b in range(-9,10):
        check('11',2*abs(a*b)<=a*a+b*b)
G=4.30091e-6; M=4e6; R=8.2; vobs=233
v=sqrt(G*M/R); ratio=v*v/vobs**2; Meq=R*vobs**2/G
check('12',1.44<v<1.46)
check('12',3.8e-5<ratio<4.0e-5)
check('12',1.0e11<Meq<1.1e11)
print('Deterministic synthetic/finite assertions (not Lean or observational evidence):')
for code in sorted(counts): print(f'CCGV-{code}: {counts[code]}')
print(f'Total: {sum(counts.values())}')
print(f'Point mass circular speed: {v:.6f} km/s; squared fraction {ratio:.8g}; proxy mass {Meq:.8g} solar masses')
print(f'Pitch endpoints: {233*tan(radians(7)):.4f}, {233*tan(radians(20)):.4f} km/s')
