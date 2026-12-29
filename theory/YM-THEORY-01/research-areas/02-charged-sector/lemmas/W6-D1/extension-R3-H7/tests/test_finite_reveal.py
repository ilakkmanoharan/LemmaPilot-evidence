import unittest
from experiments.finite_reveal import run
class TestFiniteReveal(unittest.TestCase):
    def test_seeded_regression(self):
        result=run()
        self.assertEqual(result["random_positive_tables"],180)
        self.assertLess(result["max_positive_inequality_violation"],1e-11)
        self.assertGreater(result["identical_Ising_product_coupling_cost"],0)
        self.assertEqual(result["identical_Ising_diagonal_cost"],0)
if __name__=="__main__":
    unittest.main()
