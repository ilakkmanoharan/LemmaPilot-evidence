import unittest, sys, pathlib, json, csv, hashlib, zipfile
import numpy as np
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parents[1]/"experiments"))
from analyze_interference import analyze
class TestPacket(unittest.TestCase):
 def test_data(self):
  root=pathlib.Path(__file__).resolve().parents[1]
  with (root/"evidence/real-interferometry-fits.csv").open() as f: rows=list(csv.DictReader(f))
  self.assertEqual(len(rows),95)
  self.assertEqual(sum(int(r["n"]) for r in rows),3895)
  self.assertEqual(sum(int(r["counts"]) for r in rows),10772714)
  self.assertEqual(max(rows,key=lambda r:float(r["visibility"]))["name"],"Sodium_int_powerscan_55")
  self.assertAlmostEqual(max(float(r["visibility"]) for r in rows),.09753509831689507,places=8)
  self.assertEqual(sum(float(r["p_nominal"])<.05/95 for r in rows),41)
 def test_independent_model(self):
  x=np.array([0,133/4,133/2,3*133/4]); X=np.column_stack([np.ones(4),np.cos(2*np.pi*x/133),np.sin(2*np.pi*x/133)])
  self.assertTrue(np.allclose(np.linalg.lstsq(X,[110,105,90,95],rcond=None)[0],[100,10,5]))
 def test_design(self):
  p=pathlib.Path(__file__).resolve().parents[1]/"evidence/synthetic-design.json"
  j=json.loads(p.read_text());self.assertEqual(j["synthetic_assertions"],4375)
  self.assertEqual(next(x for x in j["design"] if x["target_visibility_loss"]==.05 and x["nuisance"]==.005)["n_per_arm"],57775)
if __name__=="__main__":unittest.main()
