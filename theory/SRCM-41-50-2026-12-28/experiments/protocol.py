"""SRCM-V pre-acquisition design and illustrative simulations, no lab data."""
import csv, hashlib, json, math
from pathlib import Path
import numpy as np

ROOT = Path(__file__).resolve().parents[1]
CONFIG = ROOT / "publication/preregistration.json"

def radius(n, alpha, two_sided=True):
    if n <= 0 or not 0 < alpha < 1:
        raise ValueError("invalid n or alpha")
    return math.sqrt(8 * math.log((2 if two_sided else 1) / alpha) / n)

def sufficient_n(theta, B, alpha=.025, beta=.2):
    gap=theta-2*B
    if gap <= 0: return None
    return math.floor(8*(math.sqrt(math.log(2/alpha))+math.sqrt(math.log(1/beta)))**2/gap**2)+1

def interval(y, n, B, alpha=.025):
    if B < 0: raise ValueError("negative calibration budget")
    R=radius(n,alpha)
    return (y-B-R,y+B+R)

def decision(y,n,B,cal_ok,alpha=.025):
    if not cal_ok: return "CALIBRATION_FAIL"
    lo,hi=interval(y,n,B,alpha)
    if hi<0: return "MODEL_MISMATCH"
    if lo>0: return "EXCESS_LOSS"
    return "INCONCLUSIVE"

def score(plus,minus,loss,scheduled):
    if any(type(x) is not int or x<0 for x in (plus,minus,loss,scheduled)):
        raise ValueError("nonnegative integer counts required")
    if scheduled<=0 or plus+minus+loss!=scheduled:
        raise ValueError("count mismatch")
    return (plus-minus)/scheduled

def key_commitment(secret, mapping):
    # secret must be >=32 independently random bytes in actual use.
    if len(secret)<32 or sorted(mapping)!=["record","sham"]:
        raise ValueError("invalid secret or mapping")
    msg=json.dumps(list(mapping),separators=(",",":")).encode()
    return hashlib.sha256(b"SRCM-V-label-v1\0"+secret+msg).hexdigest()

def rate_interval(lo,hi,q,A):
    if not 0<q<=1 or A<=0 or lo>hi or hi<0 or lo>=q:
        return None
    return (-math.log1p(-max(lo,0)/q)/A,
            math.inf if hi>=q else -math.log1p(-max(hi,0)/q)/A)

def pure_probability(mu, loss):
    if not 0<=loss<=1 or abs(mu)>1-loss: raise ValueError("invalid mean")
    return [(1-loss+mu)/2,(1-loss-mu)/2,loss]

def simulate(cfg):
    rng=np.random.default_rng(cfg["simulation_seed"])
    N=sufficient_n(cfg["target_effect"],cfg["B"],cfg["alpha_stat"],cfg["beta"])
    rows=[]
    # Conditional on calibration event, pair slots have independent categorical outcomes.
    # Worst null and worst alternative relative to positive-excess decision.
    for scenario,theta,noise in [("null_worst",0,cfg["B"]),("null_center",0,0),
        ("effect_worst",cfg["target_effect"],-cfg["B"]),
        ("effect_center",cfg["target_effect"],0),
        ("subfloor",cfg["B"],-cfg["B"])]:
        q=cfg["synthetic_sham_mean"]
        m=q-cfg["synthetic_standard_contrast"]-theta-noise
        s=rng.multinomial(N,pure_probability(q,cfg["synthetic_loss"]),size=cfg["simulation_replicates"])
        r=rng.multinomial(N,pure_probability(m,cfg["synthetic_loss"]),size=cfg["simulation_replicates"])
        y=(s[:,0]-s[:,1]-r[:,0]+r[:,1])/N-cfg["synthetic_standard_contrast"]
        cut=cfg["B"]+radius(N,cfg["alpha_stat"])
        hits=int(np.sum(y>cut)); reps=len(y)
        rows.append(dict(scenario=scenario,theta=theta,nuisance=noise,
            pairs=N,replicates=reps,rejections=hits,frequency=hits/reps,
            mean_residual=float(y.mean()),threshold=cut))
    return rows

def main():
    c=json.loads(CONFIG.read_text())
    rows=simulate(c)
    n=rows[0]["pairs"]
    assert radius(n,c["alpha_stat"])+radius(n,c["beta"],False)<c["target_effect"]-2*c["B"]
    assert radius(n-1,c["alpha_stat"])+radius(n-1,c["beta"],False)>=c["target_effect"]-2*c["B"]
    with (ROOT/"evidence/simulation.csv").open("w",newline="") as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]),lineterminator="\n");w.writeheader();w.writerows(rows)
    print(json.dumps({"data_class":"SYNTHETIC ONLY","pairs":n,"scheduled_trials":2*n,
        "r_alpha":radius(n,c["alpha_stat"]),"r_beta":radius(n,c["beta"],False),
        "scenarios":rows},indent=2))

if __name__=="__main__": main()
