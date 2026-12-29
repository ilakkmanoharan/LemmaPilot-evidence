import unittest, sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[1]/"experiments"))
from curvature import A, logz, kl, segment_min, envelope, qmul
import numpy as np
class TestCurvature(unittest.TestCase):
    def test_sharp(self):
        b=np.array([.0001,0.,0.,0.])
        self.assertAlmostEqual(kl(np.zeros(4),b)/np.linalg.norm(b)**2,1/8,places=8)
    def test_zero(self):
        a=np.zeros(4)
        self.assertEqual(kl(a,a),0)
        self.assertEqual(envelope(a,a),0)
    def test_antipodes(self):
        a=np.array([4.,0.,0.,0.])
        self.assertEqual(segment_min(a,-a),0.)
        self.assertAlmostEqual(kl(a,-a),8*A(4))
    def test_segment(self):
        a,b=np.array([4.,0.,0.,0.]),np.array([4.,3.,0.,0.])
        self.assertAlmostEqual(segment_min(a,b),4.)
        self.assertAlmostEqual(envelope(a,b),9/8)
    def test_quaternion(self):
        x,y=np.array([0.,1.,0.,0.]),np.array([0.,0.,1.,0.])
        self.assertTrue(np.array_equal(qmul(x,y),np.array([0.,0.,0.,1.])))
    def test_bregman(self):
        a,b=np.array([2.,1.,0.,0.]),np.array([2.,-1.,0.,0.])
        self.assertTrue(0<=kl(a,b)<=envelope(a,b))
if __name__=="__main__": unittest.main()
