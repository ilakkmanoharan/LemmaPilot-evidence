"""Finite regression probes of abstract models; never a proof of physical claims."""
import itertools
counts={}
def run(name, observations):
    n=0
    for ok in observations:
        assert ok, name
        n+=1
    counts[name]=n
# Observation collision: enumerate all binary classifiers for equal observations.
run("CSBAD01", (not (f[o]==x and f[o]==y) for f in itertools.product(range(2), repeat=2)
    for o in range(2) for x,y in [(0,1),(1,0)]))
# Three-state equivalence, material projection witness.
run("CSBAD02", ((x!=y or y!=z or x==z) for x,y,z in itertools.product(range(3),repeat=3)))
# Pointwise increments and cumulative bounds.
run("CSBAD03", (sum(a)<=sum(b) for a,b in itertools.product(itertools.product(range(3),repeat=3),repeat=2)
    if all(x<=y for x,y in zip(a,b))))
# Exhaustive directed graph reachability for every forward-closed subset of 3 vertices.
def graph_checks():
    for mask in range(512):
        edges={(i,j) for i in range(3) for j in range(3) if mask & (1<<(3*i+j))}
        for cut in range(8):
            inside={i for i in range(3) if cut & (1<<i)}
            if any(i in inside and j not in inside for i,j in edges): continue
            for x in inside:
                reach={x}
                while True:
                    new=reach|{j for i,j in edges if i in reach}
                    if new==reach: break
                    reach=new
                yield reach<=inside
run("CSBAD04", graph_checks())
# Evaluate every encoder from 3 states to 2 observations and every decoder.
run("CSBAD05",(not all(d[e[i]]==i for i in range(3))
    for e in itertools.product(range(2),repeat=3) for d in itertools.product(range(3),repeat=2)))
run("CSBAD06",(b**n<=b**(n+1) and (b<2 or b**n<b**(n+1)) for b in range(1,8) for n in range(9)))
run("CSBAD07",((a-f)+(b+f-g)+(c+g)==a+b+c for a,b,c,f,g in itertools.product(range(-2,3),repeat=5)))
run("CSBAD08",((None==None) and ((x==y)==((x,) == (y,))) for x,y in itertools.product(range(12),repeat=2)))
for k,v in counts.items(): print(f"{k}: {v} cases passed")
print("Total:",sum(counts.values()))
