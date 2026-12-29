import sys,unittest
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"experiments"))
from staple import *
class Tests(unittest.TestCase):
    def test_zero(self): self.assertEqual(psi(0),0); self.assertEqual(A(0),0)
    def test_same(self):
        for r in (0,1,10,100): self.assertAlmostEqual(divergence(r,r,1),0)
    def test_antipodal(self):
        for r in (1,10,100): self.assertAlmostEqual(divergence(r,r,-1),2*r*A(r))
    def test_affinity_identity(self):
        for r in (1,10,100): self.assertAlmostEqual(affinity_log(r,r,-1),-psi(r))
    def test_scanned_bounds(self):
        x=run();self.assertEqual(x["evaluated_triples"],1152);self.assertEqual(x["exact_rational_scalar_cases"],7161)
    def test_radial_asymmetry(self):
        self.assertNotAlmostEqual(divergence(1,4,1),divergence(4,1,1))
if __name__=="__main__":unittest.main()
