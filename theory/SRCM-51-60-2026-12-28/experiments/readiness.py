"""SRCM-VI synthetic technical rehearsal. Never ingests or generates physical data.
Usage: python experiments/readiness.py --output evidence/digital-rehearsal.json
"""
import argparse, csv, hashlib, json, math, random
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ALPHA_S, ALPHA_C, BUDGET, BETA = .025, .025, .005, .2
REQUIRED = ("partner_confirmation", "instrument_configuration", "calibration_certificate",
            "reset_design", "positive_headroom_certificate", "external_preregistration_receipt",
            "blind_custodian", "locked_analysis_hash", "raw_data_manifest")

def radius(n, alpha=ALPHA_S, width=4):
    if not (type(n) is int and n>0 and 0<alpha<1 and width>0): raise ValueError("invalid radius")
    return width*math.sqrt(math.log(2/alpha)/(2*n))

def sufficient_pairs(target, B=BUDGET, alpha=ALPHA_S, beta=BETA):
    if target <= 2*B: return None
    return math.floor(8*(math.sqrt(math.log(2/alpha))+math.sqrt(math.log(1/beta)))**2/(target-2*B)**2)+1

def normalized_score(nplus,nminus,nzero):
    n = nplus+nminus+nzero
    if min(nplus,nminus,nzero)<0 or n<=0: raise ValueError("invalid counts")
    return (nplus-nminus)/n

def gate(receipt):
    """Presence/format gate only; cannot authenticate artifact or lab."""
    absent=[x for x in REQUIRED if not isinstance(receipt.get(x),str) or not receipt[x].strip()]
    return {"documentary_gate":not absent,"missing":absent,"authenticity_verified":False}

def rate_interval(lo,hi,qlo,qhi,Alo,Ahi):
    if not (all(math.isfinite(v) for v in (lo,hi,qlo,qhi,Alo,Ahi)) and lo<=hi and 0<=qlo<=qhi<=1 and 0<Alo<=Ahi):
        raise ValueError("invalid interval or physical bounds")
    if hi<0 or lo>qhi or (lo==qhi and lo>0):
        # For finite lambda, effect strictly below q>0.
        return {"status":"model_incompatible","lower":None,"upper":None}
    if qhi==0:
        return {"status":"unidentified","lower":0.0,"upper":None} if lo<=0<=hi else {"status":"model_incompatible","lower":None,"upper":None}
    lower=0.0 if lo<=0 else -math.log1p(-lo/qhi)/Ahi
    upper=None if qlo<=0 or hi>=qlo else -math.log1p(-max(0.,hi)/qlo)/Alo
    return {"status":"set_bound","lower":lower,"upper":upper}

def bound(Y,B,r,missing=0.0):
    if B<0 or r<0 or missing<0: raise ValueError("negative uncertainty")
    return [Y-B-r-missing,Y+B+r+missing]

def trials(seed,n,mu_s,mu_r,eta=.8):
    """Each scheduled score in {-1,0,1}; synthetic data, ideal independent pairs."""
    if not (0<eta<=1 and max(abs(mu_s),abs(mu_r))<=eta): raise ValueError("not valid score probabilities")
    rng=random.Random(seed)
    def sample(mu):
        x=rng.random()
        if x<(eta+mu)/2:return 1
        if x<eta:return -1
        return 0
    for k in range(n):
        arms=["S","R"]
        if rng.getrandbits(1):arms.reverse()
        for slot,a in enumerate(arms,1):yield [k+1,slot,a,sample(mu_s if a=="S" else mu_r)]

def validate_pairs(rows, expected):
    by={}
    for pid,slot,a,x in rows:
        if type(pid) is not int or pid<1 or pid>expected or slot not in (1,2) or a not in ("S","R") or type(x) is not int or x not in (-1,0,1):raise ValueError("invalid row")
        if slot in by.setdefault(pid,{}):raise ValueError("duplicate slot")
        by[pid][slot]=(a,x)
    if set(by)!=set(range(1,expected+1)):raise ValueError("missing pair")
    differences=[]
    for p in range(1,expected+1):
        if set(by[p])!={1,2}:raise ValueError("missing slot")
        m=dict(by[p].values())
        if set(m)!={"S","R"}:raise ValueError("invalid assignment")
        differences.append(m["S"]-m["R"])
    return sum(differences)/expected

def run(out):
    # Published Vnet benchmark is a literature value only, not a SRCM measured parameter.
    q=.65*.992
    power_grid=[{"target":t,"sufficient_pairs":sufficient_pairs(t)} for t in [.10,.05,.03,.02,.01]]
    calibration=[]
    for b in [.005,.002,.0015]:
        # Each independent component has fixed width-4 contrast, two-sided Hoeffding.
        a=ALPHA_C if b==.005 else ALPHA_C/3
        calibration.append({"halfwidth":b,"alpha":a,"pairs":math.ceil(8*math.log(2/a)/b**2)})
    n=sufficient_pairs(.05)
    summaries=[]
    for label,mu_s,mu_r in [("null",.65,.65),("target",.65,.60),("unmatched_noise",.65,.60)]:
        rows=list(trials(20261228,n,mu_s,mu_r))
        Y=validate_pairs(rows,n)
        rawhash=hashlib.sha256(json.dumps(rows,separators=(",",":")).encode()).hexdigest()
        ci=bound(Y,BUDGET,radius(n))
        summaries.append({"scenario":label,"n_pairs":n,"mean_contrast":Y,"synthetic_interval":ci,
                          "reject_if_calibration_valid":ci[0]>0,"raw_canonical_json_sha256":rawhash,
                          "physical_inference_permitted":False})
    assert summaries[1]["raw_canonical_json_sha256"]==summaries[2]["raw_canonical_json_sha256"]
    obj={"classification":"SYNTHETIC ONLY -- no laboratory, registration, or physical observations",
         "seed":20261228,"literature_benchmark_net_visibility":.992,"assumed_efficiency":.65,
         "hypothetical_raw_headroom":q,"target_dimensionless_lambda_A":-math.log1p(-.05/q),
         "statistical_pairs":n,"stat_radius":radius(n),"power_grid":power_grid,
         "calibration_halfwidth_examples":calibration,"pilot_2500_arm_radius":radius(2500,.05,2),
         "scenarios":summaries,"lab_status":gate({}),
         "illustrative_rate_bound":rate_interval(0,.015,.55,.70,.8,1.2),
         "actual_empirical_records":0}
    out.write_text(json.dumps(obj,indent=2,allow_nan=False)+"\n")
    print(json.dumps(obj,indent=2,allow_nan=False))

if __name__=="__main__":
    ap=argparse.ArgumentParser();ap.add_argument("--output",type=Path,default=ROOT/"evidence/digital-rehearsal.json")
    args=ap.parse_args();run(args.output)
