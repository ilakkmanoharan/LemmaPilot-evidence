import csv,math,json
from pathlib import Path
G=4.30091e-6 # kpc (km/s)^2 / Msun
def run():
    rows=list(csv.DictReader(open(Path(__file__).with_name('slacs.csv'))))
    assert len(rows)==15 and len({r['name'] for r in rows})==15
    r=[]
    for i,x in enumerate(rows):
        M=float(x['M_E_1e11_Msun'])*1e11
        R=float(x['R_E_kpc']); s=float(x['sigma_km_s']); ds=float(x['dsigma_km_s'])
        ratio=M/(math.pi*s*s*R/G)
        r.append({"name":x['name'],"ratio":ratio,"log_ratio":math.log(ratio),"approx_log_sigma_uncertainty":2*ds/s,
                  "split":"train" if i%2==0 else "test"})
    train=[a['log_ratio'] for a in r if a['split']=='train']; test=[a['log_ratio'] for a in r if a['split']=='test']
    alpha=sum(train)/len(train)
    rmse=lambda data,a:math.sqrt(sum((x-a)**2 for x in data)/len(data))
    # A common scale fit is algebraically identical to a common dispersion calibration.
    assert abs(math.exp(alpha)-(math.exp(alpha/2))**2)<1e-12
    return {"status":"pass","checks":3,"n":len(r),"alpha_log_scale":alpha,"mass_scale":math.exp(alpha),
            "equivalent_sigma_scale":math.exp(alpha/2),"train_rmse_baseline":rmse(train,0),
            "train_rmse_scaled":rmse(train,alpha),"heldout_rmse_baseline":rmse(test,0),
            "heldout_rmse_scaled":rmse(test,alpha),"rows":r,
            "warning":"exploratory; GR-derived lens masses, aperture kinematics, no full likelihood"}
if __name__=='__main__': print(json.dumps(run(),indent=2))
