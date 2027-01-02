import sys, pathlib, unittest
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parents[1]/"experiments"))
from check_models import run
class TestModels(unittest.TestCase):
    def test_exact(self):
        data=run()
        self.assertGreater(data["total_checks"], 10000)
        self.assertEqual(len({k.split("_")[0] for k in data["counts"]}),10)
        self.assertEqual(data["reversible_record"]["unitary_p_plus"],"1")
        self.assertEqual(data["reversible_record"]["fully_dephased_p_plus"],"1/2")
if __name__=="__main__": unittest.main()
