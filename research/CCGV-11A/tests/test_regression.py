from pathlib import Path
import subprocess,sys,json
root=Path(__file__).resolve().parents[1]
a=subprocess.check_output([sys.executable,str(root/"experiments/run.py")], text=True)
b=subprocess.check_output([sys.executable,str(root/"experiments/run.py")], text=True)
assert a==b, "non-reproducible output"
result=json.loads(a)
assert result["checks"]>0
assert result["status"]=="pass"
print("PASS deterministic rerun:",result["checks"],"checks")
