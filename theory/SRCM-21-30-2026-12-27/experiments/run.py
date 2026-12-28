"""Exact synthetic finite-model checks. No laboratory data."""
from fractions import Fraction as F
from itertools import product, permutations
from collections import Counter
import json
def run():
    n=Counter()
    def check(k, cond):
        assert cond, k
        n[k]+=1
    for c,e in product(range(11),repeat=2):
        obs=c+e
        for lo in range(e+1):
            for hi in range(e,11):
                check(21,obs-hi<=c<=obs-lo)
        check(21,(obs,0)!=(0,obs) if obs else True)
    # commuting bit flips on three disjoint labels, arbitrary schedule
    for x in range(8):
        for order in permutations(range(3)):
            y=x
            for i in order:y^=1<<i
            check(22,y==(x^7))
    # finite mass invariance & independent cell events
    for x in product(range(5),repeat=3):
        for p in permutations(x):check(23,sum(x)==sum(p))
    for d in range(1,10):
        for a,b in product(range(d+1),repeat=2):
            check(23,F(a,d)*F(b,d)==F(a*b,d*d))
    for d in range(1,40):
        for m in range(d+1):
            for r in range(1,5):
                check(24,F(m,d)==F(m*r,d*r))
    for e0,e1,p,q,t in product(range(-3,4),range(-3,4),range(4),range(4),range(4)):
        if t<=p:
            check(25,e0*(p-t)+e1*(q+t)-(e0*p+e1*q)==(e1-e0)*t)
    for a,b in product([None,0,1],repeat=2):
        if a is None or b is None or a==b:
            g=a if a is not None else b
            check(26,(a is None or g==a) and (b is None or g==b))
    for a,b,c,d in product([-1,1],repeat=4):
        check(27,abs(a*b+a*d+c*b-c*d)<=2)
    f=lambda s:(s[0],s[1]^s[0],s[2])
    w=lambda s:(s[0],s[1],s[2]^s[1])
    for s in product([0,1],repeat=3):check(27,f(w(w(f(s))))==s)
    check(27,f(w(f((1,0,0))))==(1,0,1))
    # exponential damping using exact rational survival s^N, 0 <= s <= 1
    for d in range(1,12):
        for a in range(d+1):
            s=F(a,d)
            for m in range(21):check(28,s**(m+1)<=s**m)
    for d in range(1,12):
        for a,b in product(range(d+1),repeat=2):
            p,q=F(a,d),F(b,d)
            for u,v in product([F(0),F(1,2),F(1)],repeat=2):
                success=(p*u+(1-p)*v + q*(1-u)+(1-q)*(1-v))/2
                check(29,success<= (1+abs(p-q))/2)
    for lo,hi in product(range(10),repeat=2):
        if hi<lo:
            for p in range(10):check(30,not(lo<=p<=hi))
    return {str(k):v for k,v in sorted(n.items())}
if __name__=='__main__':
    n=run()
    print(json.dumps({'status':'synthetic exact checks only','counts':n,'total':sum(n.values())},indent=2))
