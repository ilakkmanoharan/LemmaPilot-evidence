"""Ideal statevector and finite deterministic CHSH control; not experimental data."""
from itertools import product
from math import sqrt, isclose
import json
def run():
    H=lambda a,b: ((a+b)/sqrt(2),(a-b)/sqrt(2))
    plus=(1/sqrt(2),1/sqrt(2)); minus=(1/sqrt(2),-1/sqrt(2))
    p=lambda state: [abs(x)**2 for x in state]
    pr_plus,pr_minus=p(H(*plus)),p(H(*minus))
    assert isclose(pr_plus[0],1) and isclose(pr_minus[1],1)
    mixed=[.5,.5]
    scores=[a0*(b0+b1)+a1*(b0-b1) for a0,a1,b0,b1 in product((-1,1),repeat=4)]
    assert len(scores)==16 and all(abs(x)==2 for x in scores)
    assert isclose(sum(scores)/len(scores),0)
    return {"input_plus":p(plus),"input_minus":p(minus),
            "hadamard_plus":pr_plus,"hadamard_minus":pr_minus,"hadamard_mixture":mixed,
            "deterministic_CHSH":scores,"quantum_CHSH_reference":2*sqrt(2),
            "status":"synthetic finite controls, not evidence of a simulation"}
if __name__=='__main__': print(json.dumps(run(),indent=2))
