"""Exact parity-cylinder enumeration, rational fixed-point mass certificates."""
from dataclasses import dataclass
import json, sys
@dataclass(frozen=True)
class Lane:
    r:int
    m:int
    a:int # 3**number of odd steps
    b:int
    cap:int|None
    def first(self): return self.r if self.r>=2 else self.r+self.m
    def valid(self): return self.cap is None or self.first()<=self.cap

def step(n): return n//2 if n%2==0 else (3*n+1)//2

def direct(n,k):
    x=n
    for _ in range(k):
        x=step(x)
        if x<n: return False
    return n>=2

def children(l):
    for r in (l.r,l.r+l.m):
        assert (l.a*r+l.b)%l.m==0
        e=((l.a*r+l.b)//l.m)%2
        a=l.a*3**e
        b=l.b*3**e+e*l.m
        m=2*l.m
        cap=l.cap
        if m>a:
            u=b//(m-a)
            cap=u if cap is None else min(u,cap)
        v=Lane(r,m,a,b,cap)
        if v.valid(): yield v

def terms(l,N):
    end=N if l.cap is None else min(N,l.cap)
    return range(l.first(),end+1,l.m)

def run(K=20,N=200000):
    SCALE=10**18
    L=[Lane(1,1,1,0,None)]
    rows=[]; checks=0
    # Direct independent survivor sets: incrementally iterate surviving seeds.
    direct_states={n:n for n in range(2,N+1)}
    for k in range(1,K+1):
        L=[v for l in L for v in children(l)]
        direct_states={n:y for n,x in direct_states.items() if (y:=step(x))>=n}
        found={n for l in L for n in terms(l,N)}
        assert len(found)==sum(len(terms(l,N)) for l in L)
        assert found==direct_states.keys()
        checks+=N-1
        # Infinite tail enclosure via sum_{n>N} n^-2 <= 1/N.
        low=sum(SCALE//(n*n) for n in found)
        up=low+len(found)+(SCALE+N-1)//N
        # Tighter per-lane tail using integral compare; cap ignored for upper bound.
        lane_up=low+len(found)
        for l in L:
            x=l.first()+max(0,(N-l.first())//l.m+1)*l.m
            if l.cap is not None and x>l.cap: continue
            lane_up+=(SCALE+x*x-1)//(x*x)+(SCALE+l.m*x-1)//(l.m*x)
        up=min(up,lane_up)
        minimum=min(l.first() for l in L)
        assert (minimum>N and not found) or minimum==min(found)
        # Exact cancellation of finite cutoff mass across children checked by set equality.
        assert low<=up
        rows.append(dict(depth=k,lanes=len(L),bounded=sum(l.cap is not None for l in L),minimum=minimum,
                         survivors_to_N=len(found),lower_scaled=low,upper_scaled=up))
    return dict(N=N,K=K,scale=SCALE,membership_checks=checks,rows=rows)
if __name__=='__main__':
    print(json.dumps(run(*(map(int,sys.argv[1:]))),indent=2))
