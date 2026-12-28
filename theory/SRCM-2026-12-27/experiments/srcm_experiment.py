"""Exact rational, finite examples; no physical data or Monte Carlo."""
from fractions import Fraction as F
from itertools import product
import json

def run():
    counts = {}
    # SRCM-01: all binary joint weight matrices with weights 0..5 and perfect record.
    n=0
    for a,b in product(range(6),repeat=2):
        if a+b==0: continue
        for x,w in enumerate((a,b)):
            if w:
                assert F(w,w)==1 and F(0,w)==0
                n+=1
    counts["perfect_record_positive_fibres"]=n
    # SRCM-02/03/10: local singleton vs global union; all masks.
    n=0
    for mask in product((False,True),repeat=2):
        realized=[x for x in range(2) if mask[x]]
        assert (len(realized)==1)==(bool(realized) and all(x==y for x in realized for y in realized))
        n+=1
    counts["realization_masks"]=n
    # SRCM-05: XOR reversible measurement record.
    for x,r in product(range(2),repeat=2):
        assert (x,(r^x)^x)==(x,r)
        assert (x,0^x)==(x,x)
    counts["record_reversals"]=4
    # SRCM-06: exact integer amplitudes; Hadamard norm preservation via numerator.
    n=0
    for a,b in product(range(-20,21),repeat=2):
        if not (a or b): continue
        den=2*(a*a+b*b)
        p,q=F((a+b)**2,den),F((a-b)**2,den)
        assert p>=0 and q>=0 and p+q==1
        n+=1
    counts["born_normalization_pairs"]=n
    # SRCM-07: all bit endomorphisms on independent coordinates.
    funcs=list(product(range(2),repeat=2))
    for f,g,x,y in product(funcs,funcs,range(2),range(2)):
        assert (f[x],g[y])==(f[x],g[y])
        state=(x,y)
        left=lambda s:(f[s[0]],s[1])
        right=lambda s:(s[0],g[s[1]])
        assert left(right(state))==right(left(state))
    counts["disjoint_event_orderings"]=64
    # SRCM-08: visibility query P(+)=(1+c)/2, contrast against c=0.
    rows=[]
    for c in (F(i,20) for i in range(21)):
        p=(1+c)/2
        assert p-F(1,2)==c/2
        rows.append({"coherence":str(c),"p_plus":str(p),"contrast":str(c/2)})
    counts["visibility_points"]=len(rows)
    # SRCM-09: commits on pending or already committed binary state.
    def commit(x,s):return x if s is None else s
    for x,s in product(range(2),(None,0,1)):
        assert commit(x,commit(x,s))==commit(x,s)
    counts["idempotent_commit_cases"]=6
    return {"counts":counts,"total_cases":sum(counts.values()),"visibility":rows,
            "scope":"Exact finite model only; no physical experiment or ontology test."}

if __name__=="__main__":
    print(json.dumps(run(),indent=2))
