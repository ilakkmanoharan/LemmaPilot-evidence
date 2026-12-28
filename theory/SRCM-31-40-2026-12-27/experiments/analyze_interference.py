"""Independent harmonic regression on the published Vienna sodium-cluster data.
Source Pedalino et al. (2025), DOI 10.5281/zenodo.17502163, CC BY 4.0.
Not a reproduction of the full authors' Talbot-Lau or macroscopicity analysis.
"""
import argparse, hashlib, io, json, csv, zipfile, urllib.request
from pathlib import Path
import numpy as np
import pandas as pd
from scipy.stats import f
URL = "https://zenodo.org/records/17502163/files/Na-Cluster-Interference.zip?download=1"
MD5 = "7917961b27676f4e9df3af6d3b01c374"
SHA = "b92355d06e06f16b3c746020ef7bc6c6eac6a629d36d739aff79e6a894003b9a"
PREFIX = "Na-Cluster-Interference/Na-Cluster/Data_April2025/22042025/"
def analyze(raw):
    assert hashlib.md5(raw).hexdigest() == MD5 and hashlib.sha256(raw).hexdigest() == SHA
    with zipfile.ZipFile(io.BytesIO(raw)) as z:
        metadata = pd.read_excel(io.BytesIO(z.read(PREFIX+"Powerscan_85kTh_22042025.xlsx")))
        rows=[]
        for _,m in metadata.iterrows():
            name=m["name"]
            a=np.loadtxt(io.BytesIO(z.read(PREFIX+"Interference Scans/"+name+"_s1.dat")))
            x,y=a[:,0],a[:,1]; n=len(y)
            assert n==m["# scan steps"] and n>3 and np.all(y>=0)
            X=np.column_stack([np.ones(n),np.cos(2*np.pi*x/133),np.sin(2*np.pi*x/133)])
            beta,_,rank,_=np.linalg.lstsq(X,y,rcond=None)
            assert rank==3 and beta[0]>0
            rss=float(np.sum((y-X@beta)**2)); rss0=float(np.sum((y-y.mean())**2))
            amp=float(np.hypot(beta[1],beta[2])); vis=amp/beta[0]
            cov=rss/(n-3)*np.linalg.inv(X.T@X)
            grad=np.array([-amp/beta[0]**2,beta[1]/(beta[0]*amp),beta[2]/(beta[0]*amp)]) if amp>0 else np.zeros(3)
            se=float(np.sqrt(grad@cov@grad))
            F=max(0.,(rss0-rss)/2)/(rss/(n-3))
            p=float(f.sf(F,2,n-3))
            rows.append(dict(name=name,g1_mW=float(m.iloc[5]),g2_mW=float(m.iloc[6]),g3_mW=float(m.iloc[7]),n=n,mean=float(beta[0]),visibility=float(vis),se=se,F=float(F),p_nominal=p,counts=int(sum(y))))
    return rows
def main():
    p=argparse.ArgumentParser();p.add_argument("--archive");p.add_argument("--out",default="evidence");a=p.parse_args()
    raw=Path(a.archive).read_bytes() if a.archive else urllib.request.urlopen(URL,timeout=60).read()
    rows=analyze(raw);out=Path(a.out);out.mkdir(parents=True,exist_ok=True)
    with (out/"real-interferometry-fits.csv").open("w") as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]),lineterminator="\n");w.writeheader();w.writerows(rows)
    active=[r for r in rows if r["g1_mW"]>=1];ref=[r for r in rows if r["g1_mW"]<1]
    def summary(g):
        if not g:return {}
        return dict(scans=len(g),points=sum(r["n"] for r in g),counts=sum(r["counts"] for r in g),median_visibility=float(np.median([r["visibility"] for r in g])),max_visibility=max(g,key=lambda r:r["visibility"]),nominal_F_p_lt_005=sum(r["p_nominal"]<.05 for r in g),bonferroni_95=sum(r["p_nominal"]<.05/95 for r in g))
    result=dict(source_doi="10.5281/zenodo.17502163",source_url=URL,license="CC BY 4.0; third-party data remain attributed",archive_md5=MD5,archive_sha256=SHA,period_nm=133,all=summary(rows),active=summary(active),reference=summary(ref),limitations="Exploratory fixed-period OLS, conditional on independent homoskedastic Gaussian residuals; amplitude biased positive near zero; no calibrated record arms, no collapse-parameter fit, no proof of ontology. Max visibility selected after search, not a confidence interval. Bonferroni is descriptive under stated model; correlations and systematics not checked.")
    (out/"real-interferometry-summary.json").write_text(json.dumps(result,indent=2)+"\n")
    print(json.dumps(result,indent=2))
if __name__=="__main__": main()
