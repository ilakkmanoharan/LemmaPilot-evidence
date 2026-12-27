"""Controlled prescribed-flow experiment, not an N-body, GRMHD or galaxy simulation."""
import json, math, cmath
A,B,T=.15,.8,.9
radii=[1,1.4,2,3,4.5]
nangles=64
def rhs(r,theta): return (-A/r,B/r**2)
def rk4(r,th,h):
    a,b=rhs(r,th); c,d=rhs(r+h*a/2,th+h*b/2)
    e,f=rhs(r+h*c/2,th+h*d/2); g,j=rhs(r+h*e,th+h*f)
    return r+h*(a+2*c+2*e+g)/6, th+h*(b+2*d+2*f+j)/6
def solve(r0,theta0,N):
    r,th=r0,theta0
    for _ in range(N): r,th=rk4(r,th,T/N)
    return r,th
def exact(r0,theta0):
    r=math.sqrt(r0*r0-2*A*T)
    return r,theta0+B/A*math.log(r0/r)
def mode(angles,weights,m): return abs(sum(w*cmath.exp(-1j*m*t) for w,t in zip(weights,angles)))/sum(weights)
results=[]
for N in [10,20,40,80]:
    maxerr=0.; maxuniform=0.; maxpert=0.
    for r0 in radii:
        init=[2*math.pi*j/nangles for j in range(nangles)]
        out=[solve(r0,th,N) for th in init]
        for (r,th),th0 in zip(out,init):
            er,eth=exact(r0,th0)
            maxerr=max(maxerr,abs(r-er),abs(th-eth))
        ang=[x[1] for x in out]
        maxuniform=max(maxuniform,max(mode(ang,[1]*nangles,m) for m in range(1,7)))
        weights=[1+.3*math.cos(2*t) for t in init]
        maxpert=max(maxpert,abs(mode(ang,weights,2)-.15))
    results.append(dict(steps=N,max_coordinate_error=maxerr,max_uniform_mode_1_to_6=maxuniform,max_perturbed_m2_amplitude_error=maxpert))
assert results[-1]['max_coordinate_error']<1e-8
assert all(row['max_uniform_mode_1_to_6']<1e-12 for row in results)
assert all(row['max_perturbed_m2_amplitude_error']<1e-12 for row in results)
ratios=[results[i]['max_coordinate_error']/results[i+1]['max_coordinate_error'] for i in range(len(results)-1)]
assert all(8<x<32 for x in ratios)
print(json.dumps({"model":"prescribed 2D sink-vortex, dimensionless units","radii":radii,"angles_per_ring":nangles,"A":A,"B":B,"T":T,"perturbed_weight":"1 + 0.3 cos(2theta0)","results":results,"error_ratios":ratios,"limitations":"No self-gravity, feedback, viscosity, GR or real data; ring weights are deterministic sampling, not independently observed objects."},indent=2))
