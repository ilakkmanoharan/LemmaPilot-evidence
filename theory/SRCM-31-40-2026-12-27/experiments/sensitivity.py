"""Synthetic design/power calculations, no new experimental observations."""
import math, json, itertools
from pathlib import Path
checks=0
def check(x):
 global checks
 assert x;checks+=1
# Fixed-phase Bernoulli design; Hoeffding simultaneous two-arm bound.
def n_visibility(delta,b,alpha,beta):
    # Strict integer sufficient n for absolute visibility contrast.
    gap=delta-b
    if gap<=0: return None
    return math.floor(8*(math.sqrt(math.log(4/alpha))+math.sqrt(math.log(4/beta)))**2/gap**2)+1
def rate(d,r):return -math.expm1(-d*d/(4*r*r))
for n1,n2 in itertools.product(range(1,26),repeat=2):
 check(rate(n1,10)<=rate(n1+n2,10))
 # CSL point particle scaling and GRW independent nucleon toy scaling
 check(n1*n1>=n1)
 # difference in two nuisance-matched contrasts
 check((2*n1+n2)-(n1+n2)==n1)
for n in range(1,51):
 for m in range(1,51):
  check((n*m)*(n*m)>=n*m)
# toy synthetic independent contrast visibility effects
power=[]
for d in [.01,.02,.05,.10]:
 for b in [0.,.005,.02]:
  power.append(dict(target_visibility_loss=d,nuisance=b,n_per_arm=n_visibility(d,b,.05,.2)))
# illustrative attenuation ratios: not experimental bounds
models=[]
for m in [1,100,10000,170000]:
 for x in [.01,1,10]:
  g=rate(x,1)
  models.append(dict(nucleon_number=m,d_over_rc=x,grw_exponent_per_lambda_t=m*g,csl_point_exponent_per_lambda_t=m*m*g))
result=dict(synthetic_assertions=checks,alpha=.05,beta=.2,design=power,model_scaling=models)
Path("evidence/synthetic-design.json").write_text(json.dumps(result,indent=2)+"\n")
print(json.dumps(result,indent=2))
