"""Generate the Lean proof tree, with independently checked leaf certificates."""

from pathlib import Path

SPLIT_DEPTH = 5
BLOCKS = ((15, 65), (7, 73), (27, 85), (9, 103))
target = Path(__file__).with_name("CollatzFourBlocksCertificates.lean")
BATCH_SIZE = 16
leaves = []


def certificate(depth, start, endpoint):
    remaining = 15 - depth
    q, p = 32**depth, 81**depth
    if depth == SPLIT_DEPTH:
        name = f"certificate_{len(leaves)}"
        leaves.append(
            f"theorem {name} : "
            f"excludesBelow exactBound {remaining} {q} {p} {start} {endpoint} = true"
            " := by decide +kernel"
        )
        return name
    children = []
    for residue, constant in BLOCKS:
        digit = (p * (residue - endpoint)) % 32
        child = certificate(
            depth + 1, start + q * digit, (81 * (endpoint + p * digit) + constant) // 32
        )
        children.append(child)
    return (
        f"(combineCertificates {remaining - 1} {q} {p} {start} {endpoint}\n"
        + "\n".join("  " + child.replace("\n", "\n  ") for child in children)
        + ")"
    )


proof = certificate(0, 0, 0)
import sys

batch_dir = Path(sys.argv[1])
batch_dir.mkdir(parents=True, exist_ok=True)
imports = []
for i in range(0, len(leaves), BATCH_SIZE):
    module = f"CollatzCertificateBatch{i // BATCH_SIZE:03}"
    imports.append(f"import {module}")
    (batch_dir / (module + ".lean")).write_text(
        "import CollatzFourBlocks\nnamespace CollatzFourBlocks\n"
        "set_option maxHeartbeats 0\nset_option maxRecDepth 10000\n"
        + "\n".join(leaves[i:i + BATCH_SIZE])
        + "\nend CollatzFourBlocks\n"
    )

target.write_text(
    "\n".join(imports) + "\n\nnamespace CollatzFourBlocks\n\n"
    "set_option maxHeartbeats 0\nset_option maxRecDepth 10000\n\n"
    + "\n\ntheorem exactCertificate : excludesBelow exactBound 15 1 1 0 0 = true :=\n"
    + proof
    + "\n\ntheorem exactMinimum : IsLeast {n : ℕ | follows 15 n = true} exactBound :=\n"
    "  ⟨cutoff_witness, fun _ h => cutoff_of_certificate _ _ exactCertificate h⟩\n\n"
    "#print axioms exactMinimum\nend CollatzFourBlocks\n"
)
