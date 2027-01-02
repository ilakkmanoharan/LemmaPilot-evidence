import subprocess,sys,json,pathlib
p=pathlib.Path(__file__).resolve().parents[1]/"experiments/run.py"
a=subprocess.check_output([sys.executable,str(p)],text=True)
b=subprocess.check_output([sys.executable,str(p)],text=True)
assert a==b and json.loads(a)["status"]=="pass"
print(a)
