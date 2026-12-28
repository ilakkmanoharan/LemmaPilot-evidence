"""Analyze frozen blinded scheduled-pair data AFTER external custody/validation.
No real inputs shipped; the lab must supply credible calibration and key.
"""
import argparse, csv, json, math, hashlib
from pathlib import Path
from protocol import key_commitment, interval, decision, sufficient_n
def analyze(rows, mapping, n, d0, B, alpha, cal_ok):
    if not math.isfinite(d0) or not -2<=d0<=2 or B<0 or not math.isfinite(B):
        raise ValueError("invalid frozen calibration")
    pairs={}; heralds=set()
    for r in rows:
        pair=r["pair_id"]; slot=int(r["slot"]); arm=r["code"]; value=int(r["score"])
        if slot not in (1,2) or arm not in ("A","B") or value not in (-1,0,1):
            raise ValueError("invalid event")
        if not r["herald_id"] or r["herald_id"] in heralds:
            raise ValueError("duplicate/empty herald")
        heralds.add(r["herald_id"])
        block=pairs.setdefault(pair,{})
        if slot in block: raise ValueError("duplicate slot")
        block[slot]=(arm,value)
    if len(pairs)!=n: raise ValueError("fixed N violation")
    ix={a:mapping[i] for i,a in enumerate(("A","B"))}
    total=0; losses={"record":0,"sham":0}
    for pair,slots in pairs.items():
        if set(slots)!={1,2} or {a for a,v in slots.values()}!={"A","B"}:
            raise ValueError("missing slot or malformed assignment")
        scores={ix[a]:v for a,v in slots.values()}
        total+=scores["sham"]-scores["record"]
        for a,v in scores.items(): losses[a]+=v==0
    y=total/n-d0
    return {"paired_score_sum":total,"pairs":n,"zero_scores":losses,"residual":y,
            "interval":interval(y,n,B,alpha),"decision":decision(y,n,B,cal_ok,alpha)}

def main():
    ap=argparse.ArgumentParser()
    for arg in ("data","lock","reveal"):ap.add_argument(arg,type=Path)
    a=ap.parse_args()
    lock=json.loads(a.lock.read_text()); reveal=json.loads(a.reveal.read_text())
    raw=a.data.read_bytes()
    if hashlib.sha256(raw).hexdigest()!=lock["data_sha256"]:raise ValueError("data lock mismatch")
    mapping=reveal["mapping"]
    if key_commitment(bytes.fromhex(reveal["nonce"]),mapping)!=lock["mapping_commitment"]:
        raise ValueError("mapping commitment mismatch")
    N=sufficient_n(.05,.005,.025,.2)
    if lock["n"]!=N or lock["B"]!=.005 or lock["alpha"]!=.025:
        raise ValueError("protocol mismatch (requires new version)")
    if lock["calibration_passed"] is not True:
        raise ValueError("independent calibration not passed")
    with a.data.open(newline="") as f: rows=list(csv.DictReader(f))
    result=analyze(rows,mapping,N,lock["standard_contrast"],.005,.025,True)
    result["data_sha256"]=lock["data_sha256"]
    result["warning"]="Calibration validity and custody must be independently reviewed; code does not establish physical validity."
    print(json.dumps(result,indent=2))
if __name__=="__main__":main()
