namespace LemmaPilotPieces

def SmallResidue (n : Nat) : Prop := n % 4 < 4

def ResidueCases (n : Nat) : Prop :=
  n % 4 = 0 ∨ n % 4 = 1 ∨ n % 4 = 2 ∨ n % 4 = 3

def SquareResidue (n : Nat) : Prop := (n * n) % 4 = 0 ∨ (n * n) % 4 = 1

def ParityCases (n : Nat) : Prop := n % 2 = 0 ∨ n % 2 = 1

end LemmaPilotPieces

open LemmaPilotPieces
