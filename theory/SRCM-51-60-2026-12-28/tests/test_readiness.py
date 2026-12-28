import math, sys, unittest
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"experiments"))
from readiness import *
class ReadinessTests(unittest.TestCase):
    def test_power(self):
        self.assertEqual(sufficient_pairs(.05),56515)
        self.assertIsNone(sufficient_pairs(.01))
        self.assertGreater(sufficient_pairs(.03),sufficient_pairs(.05))
    def test_counts(self):
        self.assertEqual(normalized_score(50,10,40),.4)
        with self.assertRaises(ValueError):normalized_score(0,0,0)
    def test_missing(self):
        self.assertAlmostEqual(bound(.1,.01,.02,.03)[0],.04); self.assertAlmostEqual(bound(.1,.01,.02,.03)[1],.16)
    def test_gate(self):
        self.assertFalse(gate({})["documentary_gate"])
        self.assertFalse(gate({x:"synthetic" for x in REQUIRED})["authenticity_verified"])
    def test_rate_bound(self):
        r=rate_interval(0,.015,.55,.70,.8,1.2)
        self.assertAlmostEqual(r["upper"],-math.log1p(-.015/.55)/.8)
        self.assertEqual(rate_interval(.05,.6,.55,.7,.8,1.2)["upper"],None)
        self.assertEqual(rate_interval(.8,.9,.55,.7,.8,1.2)["status"],"model_incompatible")
        self.assertEqual(rate_interval(-.2,-.1,.55,.7,.8,1.2)["status"],"model_incompatible")
        self.assertEqual(rate_interval(0,0,0,0,.8,1.2)["status"],"unidentified")
    def test_invalid_rates(self):
        with self.assertRaises(ValueError):rate_interval(0,1,.8,.2,1,2)
    def test_random_order(self):
        rows=list(trials(42,100,.6,.5));self.assertTrue(-2<=validate_pairs(rows,100)<=2)
        self.assertEqual(rows,list(trials(42,100,.6,.5)))
    def test_invalid_row(self):
        rows=[[1,1,"S",1],[1,2,"R",2]]
        with self.assertRaises(ValueError):validate_pairs(rows,1)
    def test_duplicate(self):
        rows=[[1,1,"S",1],[1,1,"R",0]]
        with self.assertRaises(ValueError):validate_pairs(rows,1)
    def test_missing_pair(self):
        with self.assertRaises(ValueError):validate_pairs([[1,1,"S",1],[1,2,"R",0]],2)
    def test_invalid_assignment(self):
        with self.assertRaises(ValueError):validate_pairs([[1,1,"S",1],[1,2,"S",0]],1)
    def test_equivalence(self):
        self.assertEqual(list(trials(42,50,.65,.60)),list(trials(42,50,.65,.60)))
if __name__=="__main__":unittest.main()
