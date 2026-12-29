"""Finite categorical analog of coupled hidden-complement disintegration (not Wilson data)."""
import itertools
import math
import random
import json

def normalize(d):
    total = sum(d.values())
    return {k: v / total for k, v in d.items()}

def kl(p, q):
    return sum(v * math.log(v / q[k]) for k, v in p.items())

def conditional(m, prefix, i, width):
    rows = {k: v for k, v in m.items() if k[:i] == prefix}
    future = {}
    marginal = {x: 0. for x in range(width)}
    rest = {}
    for k, v in rows.items():
        x, w = k[i], k[i+1:]
        marginal[x] += v
        future[w] = future.get(w, 0.) + v
        rest.setdefault(w, {})[x] = v
    return normalize(future), {w: normalize(d) for w, d in rest.items()}, normalize(marginal), sum(rows.values())

def evaluate(p, q, n, width):
    chain, bound = 0., 0.
    max_mix_error, max_violation = 0., 0.
    cases = 0
    for i in range(n):
        for z in itertools.product(range(width), repeat=i):
            mp, kp, cp, pz = conditional(p, z, i, width)
            mq, kq, cq, _ = conditional(q, z, i, width)
            pi = {(u, v): a*b for u,a in mp.items() for v,b in mq.items()}
            for u in mp:
                assert abs(sum(v for (a,_),v in pi.items() if a==u)-mp[u]) < 1e-12
            for v in mq:
                assert abs(sum(t for (_,b),t in pi.items() if b==v)-mq[v]) < 1e-12
            for x in range(width):
                a = sum(weight * kp[u][x] for (u,v),weight in pi.items())
                b = sum(weight * kq[v][x] for (u,v),weight in pi.items())
                max_mix_error = max(max_mix_error, abs(a-cp[x]), abs(b-cq[x]))
            d = kl(cp, cq)
            cost = sum(weight*kl(kp[u],kq[v]) for (u,v),weight in pi.items())
            max_violation = max(max_violation, d-cost)
            chain += pz*d
            bound += pz*cost
            cases += 1
    exact = kl(p,q)
    assert abs(exact-chain)<1e-11
    assert max_mix_error<1e-12 and max_violation<1e-11 and exact<=bound+1e-11
    return cases, max_mix_error, max_violation, bound-exact

def run():
    rng=random.Random(20261229)
    cases=prefixes=0; max_mix=max_viol=0.; min_slack=math.inf
    for n,width,trials in [(2,2,60),(3,3,60),(4,2,60)]:
        keys=list(itertools.product(range(width),repeat=n))
        for _ in range(trials):
            p=normalize({k: math.exp(rng.uniform(-3,3)) for k in keys})
            q=normalize({k: math.exp(rng.uniform(-3,3)) for k in keys})
            c,e,v,s=evaluate(p,q,n,width)
            cases+=1;prefixes+=c;max_mix=max(max_mix,e);max_viol=max(max_viol,v);min_slack=min(min_slack,s)
    # Ising counterexample, encode -1,+1 as 0,1.
    p=normalize({(x,w):math.exp(1.4*(2*x-1)*(2*w-1)) for x,w in itertools.product(range(2),repeat=2)})
    m,k,c,_=conditional(p,(),0,2)
    assert abs(c[1]-0.5)<1e-12 and abs(k[(1,)][1]-0.5)>0.1
    independent=sum(a*b*kl(k[u],k[v]) for u,a in m.items() for v,b in m.items())
    diagonal=sum(a*kl(k[u],k[u]) for u,a in m.items())
    assert independent>0 and diagonal==0
    return {"seed":20261229,"random_positive_tables":cases,"prefix_cases":prefixes,
            "max_mixture_error":max_mix,"max_positive_inequality_violation":max_viol,
            "min_total_slack":min_slack,"identical_Ising_product_coupling_cost":independent,
            "identical_Ising_diagonal_cost":diagonal,"scope":"synthetic finite categorical analog only; not SU(2) Wilson field data"}
if __name__=="__main__":
    print(json.dumps(run(),indent=2,sort_keys=True))
