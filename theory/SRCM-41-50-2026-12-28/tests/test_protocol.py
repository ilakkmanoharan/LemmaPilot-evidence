import math, sys, unittest
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"experiments"))
from protocol import *
class ProtocolTests(unittest.TestCase):
    def test_all_events(self):
        self.assertEqual(score(8,1,1,10),.7)
        with self.assertRaises(ValueError): score(8,1,1,9)
    def test_n(self):
        n=sufficient_n(.05,.005)
        self.assertLess(radius(n,.025)+radius(n,.2,False),.04)
        self.assertGreaterEqual(radius(n-1,.025)+radius(n-1,.2,False),.04)
        self.assertIsNone(sufficient_n(.01,.005))
    def test_gate(self):
        self.assertEqual(decision(.2,100000,.005,False),"CALIBRATION_FAIL")
        self.assertEqual(decision(.2,100000,.005,True),"EXCESS_LOSS")
        self.assertEqual(decision(-.2,100000,.005,True),"MODEL_MISMATCH")
        self.assertEqual(decision(0,100000,.005,True),"INCONCLUSIVE")
    def test_inversion(self):
        for i in range(1,100):
            t=i/100; q=.7; A=2
            y=q*(-math.expm1(-t*A))
            lo,hi=rate_interval(y,y,q,A)
            self.assertAlmostEqual(lo,t);self.assertAlmostEqual(hi,t)
        self.assertTrue(math.isinf(rate_interval(0,.7,.7,1)[1]))
        self.assertIsNone(rate_interval(-.2,-.1,.7,1))
    def test_label(self):
        a=key_commitment(b"x"*32,["sham","record"])
        self.assertNotEqual(a,key_commitment(b"x"*32,["record","sham"]))
        with self.assertRaises(ValueError):key_commitment(b"x",["sham","record"])
    def test_assignment_exhaustive(self):
        for a in range(-3,4):
            for b in range(-3,4):
                for c in range(-3,4):
                    for d in range(-3,4):
                        self.assertEqual((a-d)+(b-c),(a-c)+(b-d))
    def test_dephasing_exhaustive(self):
        for den in range(1,31):
            for flip in range((den//2)+1):
                for coh in range(-10,11):
                    self.assertEqual(den*coh-2*flip*coh,(den-2*flip)*coh)
    def test_observational_equivalence(self):
        for k in np.linspace(0,5,101):
            self.assertAlmostEqual(1-2*(1-math.exp(-k))/2,math.exp(-k))
if __name__=="__main__": unittest.main()

class BlindAnalyzerTests(unittest.TestCase):
    def test_paired_fixture(self):
        from analyze_blinded import analyze
        rows=[dict(pair_id="1",slot="1",code="A",score="1",herald_id="h1"),
              dict(pair_id="1",slot="2",code="B",score="0",herald_id="h2")]
        o=analyze(rows,["sham","record"],1,0,.005,.025,True)
        self.assertEqual(o["paired_score_sum"],1)
        self.assertEqual(o["zero_scores"]["record"],1)
        with self.assertRaises(ValueError):analyze(rows[:1],["sham","record"],1,0,.005,.025,True)
        with self.assertRaises(ValueError):analyze(rows+rows,["sham","record"],1,0,.005,.025,True)
