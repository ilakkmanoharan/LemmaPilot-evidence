import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"experiments"))
from lanes import run
assert run(8,1000)["membership_checks"]==7992
