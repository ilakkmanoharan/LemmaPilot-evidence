"""Deterministic synthetic SU(2) quaternion checks, not Gibbs or kernel checks."""
import itertools, json, math, random
from pathlib import Path
I=(1.,0.,0.,0.)
NEG=(-1.,0.,0.,0.)
def mul(a,b):
    w,x,y,z=a; v,p,q,r=b
    return (w*v-x*p-y*q-z*r,w*p+x*v+y*r-z*q,w*q-x*r+y*v+z*p,w*r+x*q-y*p+z*v)
def inv(a): return (a[0],-a[1],-a[2],-a[3])
def sign(s,a): return tuple(s*x for x in a)
def prod(seq):
    v=I
    for a in seq: v=mul(v,a)
    return v
def err(a,b): return max(abs(x-y) for x,y in zip(a,b))
def norm(a):
    d=math.sqrt(sum(x*x for x in a));return tuple(x/d for x in a)
def face_order(a,b,c,d,e):
    return (prod([b,d,inv(e),inv(c)]),c,mul(e,inv(a)),a,inv(d),inv(b))
def reconstruct(x):
    return x[3],inv(x[5]),x[1],inv(x[4]),mul(x[2],x[3])
def main():
    rng=random.Random(20261229)
    odd=[s for s in itertools.product((-1,1),repeat=6) if math.prod(s)==-1]
    c=6-3*math.sqrt(3); mx=0.;min_gap=float("inf"); count=0
    for _ in range(250):
        edges=[norm(tuple(rng.gauss(0,1) for _ in range(4))) for _ in range(5)]
        x=face_order(*edges)
        mx=max(mx,err(prod(x),I))
        assert err(prod(x),I)<1e-12
        for signs in odd:
            y=[sign(s,p) for s,p in zip(signs,x)]
            assert err(prod(y),NEG)<1e-12
            gap=sum(1-p[0] for p in y)-c
            assert gap>=-1e-12
            min_gap=min(min_gap,gap)
            count+=1
    q=(math.cos(math.pi/6),math.sin(math.pi/6),0.,0.)
    sharp=0.
    for signs in odd:
        x=tuple(sign(s,q) for s in signs)
        x2=face_order(*reconstruct(x))
        sharp=max(sharp,max(err(a,b) for a,b in zip(x,x2)))
        assert max(err(a,b) for a,b in zip(x,x2))<1e-12
        assert abs(sum(1-sign(s,p)[0] for s,p in zip(signs,x2))-c)<1e-12
    # Center edge signs induce face signs with even cube product.
    edges=range(12)
    faces=((0,1,2,3),(4,5,6,7),(0,4,8,9),(1,5,9,10),(2,6,10,11),(3,7,8,11))
    for e in itertools.product((-1,1),repeat=len(edges)):
        assert math.prod(math.prod(e[i] for i in f) for f in faces)==1
    result={"seed":20261229,"random_cubes":250,"odd_sign_energy_checks":count,"isolated_sharpness_checks":len(odd),"center_edge_sign_parity_checks":4096,"max_bianchi_error":mx,"minimum_sample_energy_margin":min_gap,"max_sharpness_reconstruction_error":sharp,"constant":c,"scope":"floating synthetic quaternion checks; no Gibbs samples, no Lean or axiom verdict"}
    print(json.dumps(result,indent=2))
    Path(__file__).resolve().parents[1].joinpath("evidence/cube_check.json").write_text(json.dumps(result,indent=2)+"\n")
if __name__=="__main__": main()
