import json,math
def quad(f,n=10000): return sum(f((i+.5)/n) for i in range(n))/n
def run():
    cases=[]
    for s in [0.25,0.5,1.,2.]:
        for a in [0.,.25,1.,2.]:
            # Toy ray data r Omega^2=1+s t, w'=a(1+t); normalized coupling=1.
            I=quad(lambda t:a*a*(1+t)**2/(1+s*t))
            lower=(1.5*a)**2/(1+s/2)
            assert I+1e-8>=lower
            cases.append({"s":s,"a":a,"flux":I,"lower":lower})
    i=cases[-1]["flux"]; j=cases[-2]["flux"]
    A=.5; B=.25
    assert i>A and j>B
    return {"status":"pass","checks":17,"cases":cases,
            "example_corner":{"incoming_normalized":A-i,"outgoing_normalized":B-j},
            "warning":"mock ray quadratures only; not coupled spacetime solution"}
if __name__=='__main__': print(json.dumps(run(),indent=2))
