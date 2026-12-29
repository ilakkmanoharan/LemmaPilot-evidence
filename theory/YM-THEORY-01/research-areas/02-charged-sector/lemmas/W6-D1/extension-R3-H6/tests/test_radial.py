import unittest, sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'experiments'))
from radial import moments,run
class RadialTest(unittest.TestCase):
    def test_uniform_and_pair_bounds(self):
        self.assertEqual(run()['ordered_pairs'],225)
    def test_uniform_haar(self):
        p,a,v,e = moments(0.)
        self.assertAlmostEqual(p,0.,places=10)
        self.assertAlmostEqual(a,0.,places=10)
        self.assertAlmostEqual(v,.25,places=10)
    def test_large_radius_curvature(self):
        _,_,v,_ = moments(512.)
        self.assertLess(v*512**2,3.75)
if __name__=='__main__': unittest.main()
