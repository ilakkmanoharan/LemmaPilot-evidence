"""Generate exhaustive kernel-only certificate source. No trusted oracle.

All branch states are rechecked through the types of Lean's combine theorem;
each leaf certificate uses decide +kernel. The generator is not trusted.
"""
import argparse
from pathlib import Path

BLOCKS = ((15,65),(7,73),(27,85),(9,103))
SPLIT = 5
BATCH_SIZE = 4
TOTAL = 4**SPLIT
BATCHES = TOTAL//BATCH_SIZE

def generate(out: Path):
    out.mkdir(parents=True, exist_ok=True)
    leaves = []
    def tree(d, r, y):
        q, p, k = 32**d, 81**d, 20-d
        if d == SPLIT:
            name = f"strictCertificate20_{len(leaves):04}"
            leaves.append(
                f"theorem {name} : excludesBelowFast strictBound20 {k} {q} {p} {r} {y} = true := by\n"
                "  rw [← kernelSearch_eq]\n  decide +kernel\n")
            return name
        children = []
        for a,c in BLOCKS:
            t = (p*(a-y)) % 32
            v = 81*(y+p*t)+c
            if v%32:
                raise AssertionError("nonintegral lift")
            children.append(tree(d+1,r+q*t,v//32))
        return (f"(combineStrictCertificates strictBound20 {k-1} {q} {p} {r} {y} (by decide +kernel)\n"
                + "\n".join("  "+x.replace("\n","\n  ") for x in children)+")")
    proof = tree(0,0,0)
    assert len(leaves) == TOTAL
    imports = []
    for i in range(BATCHES):
        name = f"Depth20KernelBatch{i:03}"
        imports.append(f"import {name}")
        (out / (name+".lean")).write_text(
            "import Depth20Kernel\nnamespace CollatzFourBlocks\n"
            "set_option maxHeartbeats 0\nset_option maxRecDepth 100000\n"
            + "\n".join(leaves[i*BATCH_SIZE:(i+1)*BATCH_SIZE])
            + "\nend CollatzFourBlocks\n")
    (out/"Depth20KernelFinal.lean").write_text(
        "\n".join(imports)
        + "\n\nnamespace CollatzFourBlocks\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\n"
        + "theorem strictExactCertificate20 : excludesBelowFast strictBound20 20 1 1 0 0 = true :=\n"
        + proof
        + "\n\ntheorem strictExactMinimum20 : IsLeast {n : ℕ | follows 20 n = true} strictBound20 :=\n"
        + "  strictMinimumOfCertificate20 strictExactCertificate20\n"
        + "\n#print axioms strictExactCertificate20\n#print axioms strictExactMinimum20\nend CollatzFourBlocks\n")
    print(f"{TOTAL} leaves, {BATCHES} batches generated")
if __name__ == "__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    generate(parser.parse_args().output)
