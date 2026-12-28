"""Independent replay of finite results and exact record boundaries."""
import json
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"experiments"))
from experiment import run
root=Path(__file__).resolve().parents[1]
e=json.loads((root/"evidence/results.json").read_text())
assert run(e["max_L"],e["cap"])==e
assert e["failures"]==[]
assert e["seed_count"]==1048574
for r in e["records"]:
    n=r["argmax_d"]
    x=n
    for i in range(1,r["D_L_if_all_clear"]+1):
        x = (3*x+1)//2 if x%2 else x//2
        assert (x<n)==(i==r["D_L_if_all_clear"])
assert e["records"][3]["L"]==5 and e["records"][3]["D_L_if_all_clear"]==59
assert e["records"][-1]["D_L_if_all_clear"]==183
print("PASS: complete exact replay of 1,048,574 seeds; every record witness independently replayed; D_5=59, D_20=183")
