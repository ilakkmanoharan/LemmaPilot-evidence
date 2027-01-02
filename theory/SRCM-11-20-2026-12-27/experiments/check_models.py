"""Exact synthetic tests, not experimental physics; Python stdlib only."""
from collections import Counter
from fractions import Fraction as F
from itertools import product, combinations_with_replacement
from math import comb
import json

def run():
    count = Counter()
    def check(k, ok):
        assert ok, k
        count[k] += 1
    for a in combinations_with_replacement(range(7),4):
        for t in range(8):
            hits=[i for i,x in enumerate(a) if x>=t]
            check("11_threshold", not hits or hits==list(range(hits[0],4)))
    for p,q,r,s in product(range(5),repeat=4):
        if p+q and r+s:
            c=F(p-q,p+q); d=F(r-s,r+s)
            check("11_phase_channel",abs(c*d)<=1 and c*d==F((p-q)*(r-s),(p+q)*(r+s)))
    # Stationary |0> density matrix with diagonal H. X+/X- Born probabilities.
    def mm(m,n):
        return tuple(sum(m[2*i+k]*n[2*k+j] for k in range(2)) for i,j in product(range(2),repeat=2))
    rho=(1,0,0,0)
    for e0,e1 in product(range(-5,6),repeat=2):
        H=(e0,0,0,e1); plus=(F(1,2),F(1,2),F(1,2),F(1,2)); minus=(F(1,2),F(-1,2),F(-1,2),F(1,2))
        pp=mm(plus,rho); pm=mm(minus,rho)
        check("12_stationary",mm(H,rho)==mm(rho,H) and pp[0]+pp[3]==pm[0]+pm[3]==F(1,2))
    def cnot(v): return (v[0],v[1],v[3],v[2])
    def norm(v): return sum(x*x for x in v)
    def pplus(v): return F((v[0]+v[2])**2+(v[1]+v[3])**2,2*norm(v))
    for v in product(range(-3,4), repeat=4):
        if norm(v):
            check("13_cnot", cnot(cnot(v))==v and norm(cnot(v))==norm(v) and pplus(cnot(cnot(v)))==pplus(v))
    check("13_recovery", pplus((1,0,1,0))==1 and (pplus((1,0,0,0))+pplus((0,0,1,0)))/2==F(1,2))
    for n00,n01,n10,n11 in product(range(5),repeat=4):
        correct=n00+n11; error=n01+n10; total=sum((n00,n01,n10,n11))
        check("14_confusion",correct+error==total and (error!=0 or (n01==n10==0)))
    # 2x2 mass split for fixed remote outcome; every split conserves remote total.
    for a,b,c,d in product(range(7),repeat=4):
        check("15_marginal", (a+c)+(b+d)==(a+b)+(c+d))
    for n in range(1,41):
        for b in range((n-1)//2+1):
            for ones in range(n+1):
                if n-ones<=b: check("16_majority",2*ones>n)
                if ones<=b: check("16_majority",2*ones<=n)
    tails=[]
    for n in [1,3,5,11,21]:
        for p in [F(1,10),F(1,5),F(2,5)]:
            err=sum(F(comb(n,k))*p**k*(1-p)**(n-k) for k in range(n//2+1,n+1))
            check("16_independence",err<=p)
            tails.append({"n":n,"p":str(p),"independent_error":str(err),"correlated_error":str(p)})
    for a,b in product(product([0,1], repeat=2),repeat=2):
        check("17_hidden", (a==b)==(a[0]==b[0] and a[1]==b[1]))
    for a,b,w in product(range(10),range(10),[0,1]):
        check("18_split", (a+b)*w==a*w+b*w)
    for c,o,rc,ro in product(range(5),repeat=4):
        for ct in [c-rc,c+rc]:
            for ot in [o-ro,o+ro]:
                check("19_calibration",c-o-rc-ro<=ct-ot<=c-o+rc+ro)
    for low,up,x in product(range(-5,6),repeat=3):
        check("20_exclusion", not (up<low and low<=x<=up))
    return {"scope":"exact synthetic arithmetic; no laboratory data", "counts":dict(count),
            "total_checks":sum(count.values()),"majority_tail_exact":tails,
            "reversible_record":{"unitary_p_plus":"1","fully_dephased_p_plus":"1/2"}}
if __name__=="__main__":
    print(json.dumps(run(),indent=2))
