"""Synthetic exhaustive integer histograms; not experimental data or kernel proof."""
from itertools import product
from fractions import Fraction
import json

BITS = [(1,1,1),(1,1,0),(1,0,1),(0,1,1),(1,0,0),(0,1,0),(0,0,1),(0,0,0)]

def compositions(n,k):
    if k==1:
        yield (n,)
    else:
        for x in range(n+1):
            for rest in compositions(n-x,k-1):
                yield (x,)+rest

def moments(weights):
    a,b,c,d,e,f=(sum(w*m for w,(x,y,z) in zip(weights,BITS)
                    for m in [fn(x,y,z)])
               for fn in (lambda x,y,z:x,lambda x,y,z:y,lambda x,y,z:z,
                          lambda x,y,z:x*y,lambda x,y,z:x*z,lambda x,y,z:y*z))
    return a,b,c,d,e,f

def bounds(n,a,b,c,d,e,f):
    return max(0,d+e-a,d+f-b,e+f-c), min(d,e,f,n-a-b-c+d+e+f)

def weights(n,a,b,c,d,e,f,t):
    return (t,d-t,e-t,f-t,a-d-e+t,b-d-f+t,c-e-f+t,n-a-b-c+d+e+f-t)

def run():
    candidates=compatible=histograms=0
    for n in range(1,7):
        feasible=set()
        for w in compositions(n,8):
            histograms+=1
            feasible.add(moments(w))
        for m in product(range(n+1),repeat=6):
            l,u=bounds(n,*m)
            assert (l<=u)==(m in feasible), (n,m,l,u)
            candidates+=1
            if l<=u:
                compatible+=1
                w=weights(n,*m,l)
                assert sum(w)==n and min(w)>=0 and moments(w)==m
    symmetric=0
    for denom in range(1,101):
        for num in range(denom+1):
            q=Fraction(num,denom)
            p=(1-q)/2
            l,u=bounds(1,Fraction(1,2),Fraction(1,2),Fraction(1,2),p,p,p)
            assert (l<=u)==(q<=Fraction(2,3))
            if q<=Fraction(2,3):
                w=[(1-3*q/2)/2 if len(set(bit))==1 else q/4 for bit in BITS]
                assert min(w)>=0 and sum(w)==1 and moments(w)==(Fraction(1,2),)*3+(p,)*3
            symmetric+=1
    return {"integer_moment_candidates":candidates,"compatible_candidates":compatible,
            "independently_enumerated_histograms":histograms,"symmetric_rational_cases":symmetric,
            "mass_range":[1,6],"symmetric_denominator_range":[1,100],
            "status":"passed","scope":"synthetic arithmetic only"}
if __name__=="__main__":
    print(json.dumps(run(),indent=2))
