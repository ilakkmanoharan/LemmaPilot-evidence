import pathlib,sys,unittest
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parents[1]/"experiments"))
from srcm_experiment import run
class SRCMTests(unittest.TestCase):
    def test_exact_regression(self):
        r=run()
        self.assertEqual(r["counts"], {"perfect_record_positive_fibres":60,"realization_masks":4,"record_reversals":4,"born_normalization_pairs":1680,"disjoint_event_orderings":64,"visibility_points":21,"idempotent_commit_cases":6})
        self.assertEqual(r["total_cases"],1839)
        self.assertEqual(r["visibility"][-1]["p_plus"],"1")
        self.assertEqual(r["visibility"][0]["p_plus"],"1/2")
if __name__=="__main__":unittest.main()
