import Std
namespace CSBAD03C
-- Free directed two-generator graph: edges increment one generator.
def V := Nat × Nat
inductive Walk : V → V → Nat → Prop where
  | nil (p : V) : Walk p p 0
  | left {p q : V} {n : Nat} : Walk p q n → Walk p (q.1+1,q.2) (n+1)
  | right {p q : V} {n : Nat} : Walk p q n → Walk p (q.1,q.2+1) (n+1)

theorem walk_counts {p q : V} {n : Nat} (h : Walk p q n) :
    p.1 ≤ q.1 ∧ p.2 ≤ q.2 ∧ p.1+p.2+n=q.1+q.2 := by
  induction h with
  | nil => omega
  | left h ih => rcases ih with ⟨a,b,c⟩; simp; omega
  | right h ih => rcases ih with ⟨a,b,c⟩; simp; omega

theorem walk_extend_left {p q : V} {n : Nat} (h : Walk p q n) (a : Nat) :
    Walk p (q.1+a,q.2) (n+a) := by
  induction a with
  | zero => simpa using h
  | succ a ih => exact Walk.left ih

theorem walk_extend_right {p q : V} {n : Nat} (h : Walk p q n) (b : Nat) :
    Walk p (q.1,q.2+b) (n+b) := by
  induction b with
  | zero => simpa using h
  | succ b ih => exact Walk.right ih

theorem walk_complete {p q : V} (h₁ : p.1 ≤ q.1) (h₂ : p.2 ≤ q.2) :
    Walk p q ((q.1-p.1)+(q.2-p.2)) := by
  have h := walk_extend_right (walk_extend_left (Walk.nil p) (q.1-p.1)) (q.2-p.2)
  simpa [Nat.add_sub_of_le h₁, Nat.add_sub_of_le h₂, Nat.add_comm, Nat.sub_add_cancel h₁, Nat.sub_add_cancel h₂] using h

theorem walk_length_unique {p q : V} {n m : Nat} (h : Walk p q n) (g : Walk p q m) : n=m := by
  have h1 := (walk_counts h).2.2
  have h2 := (walk_counts g).2.2
  omega

-- The explicit interval enumeration is a product of finite types, not an assumed volume.
def intervalSites (a b : Nat) := (List.range (a+1)).flatMap (fun i => (List.range (b+1)).map (fun j => (i,j)))
theorem interval_count (a b : Nat) : (intervalSites a b).length=(a+1)*(b+1) := by
  have count : ∀ l : List Nat, (l.map (fun _ => b+1)).sum=l.length*(b+1) := by
    intro l
    induction l with
    | nil => simp
    | cons i l ih => simp [ih,Nat.succ_mul,Nat.add_comm]
  simp only [intervalSites,List.length_flatMap,List.map_map,Function.comp_def,List.length_map,List.length_range]
  rw [count,List.length_range]

theorem corrected_count (a b : Nat) :
    (a+1)*(b+1)=a*b+(a+b)+1 := by simp [Nat.mul_add,Nat.add_mul]; omega

theorem intrinsic_product (a b c d : Nat) (h : a+b=c+d)
    (v : (a+1)*(b+1)=(c+1)*(d+1)) : a*b=c*d := by
  rw [corrected_count,corrected_count] at v
  omega

theorem null_product_zero (a b : Nat) : a*b=0 ↔ a=0 ∨ b=0 := Nat.mul_eq_zero

-- Doubled time and spatial coordinates give exact squared timelike interval.
theorem coordinate_product (a b : Int) :
    (a+b)*(a+b) - (a-b)*(a-b) = 4*(a*b) := by
  simp [Int.mul_add,Int.add_mul,Int.mul_sub,Int.sub_mul,Int.mul_comm b a]
  omega

theorem coordinate_product_nonneg (a b : Int) (ha : 0≤a) (hb : 0≤b) :
    0 ≤ (a+b)*(a+b)-(a-b)*(a-b) := by
  rw [coordinate_product]; exact Int.mul_nonneg (by decide) (Int.mul_nonneg ha hb)

#print axioms walk_counts
#print axioms walk_extend_left
#print axioms walk_extend_right
#print axioms walk_complete
#print axioms walk_length_unique
#print axioms interval_count
#print axioms corrected_count
#print axioms intrinsic_product
#print axioms null_product_zero
#print axioms coordinate_product
#print axioms coordinate_product_nonneg
end CSBAD03C
