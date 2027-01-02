import FastChecker
namespace CollatzFourBlocks

/-- Direct Boolean branching avoids repeatedly constructing Decidable proofs
during kernel evaluation; the four children are written explicitly. -/
def followKernel : Nat → Nat → Bool
  | 0, _ => true
  | k+1, n =>
    match n % 32 with
    | 15 => followKernel k ((81*n+65)/32)
    | 7 => followKernel k ((81*n+73)/32)
    | 27 => followKernel k ((81*n+85)/32)
    | 9 => followKernel k ((81*n+103)/32)
    | _ => false

def kernelSearch (bound : Nat) : Nat → Nat → Nat → Nat → Nat → Bool
  | 0, _, _, r, _ => Nat.ble bound r
  | k+1, q, p, r, y =>
    match Nat.ble bound r with
    | true => true
    | false =>
      match Nat.ble bound q with
      | true => !(followKernel (k+1) y)
      | false =>
        let p32 := p % 32
        let y32 := y % 32
        let q' := 32*q
        let p' := 81*p
        let child := fun a c =>
          let t := (p32 * (a + 32 - y32)) % 32
          let r' := r+q*t
          match Nat.ble bound r' with
          | true => true
          | false => kernelSearch bound k q' p' r' ((81*(y+p*t)+c)/32)
        child 15 65 && child 7 73 && child 27 85 && child 9 103

end CollatzFourBlocks
