import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith

namespace LonelyRunner.CollapsedPrimeShell

/-- The exact two-point leaf has three numerical cases. -/
theorem regimes (k m : ℕ) (hk : 10 ≤ k) (hk' : k ≤ 12)
    (hp : Nat.Prime (k+1)) (hm : 8 ≤ m) (hm' : m ≤ 9) (hcollapse : m ≤ k-2) :
    (k=10 ∧ m=8) ∨ (k=12 ∧ (m=8 ∨ m=9)) := by
  have hk11 : k ≠ 11 := by
    rintro rfl
    exact (by decide : ¬ Nat.Prime 12) hp
  omega

/-- The endpoint piece's modular-to-circle conversion at an arbitrary integer threshold. -/
theorem residue_to_circle (p a q v : ℕ) (hp : 0 < p) (hq : 0 < q)
    (hl : q ≤ p*((a*v)%q)) (hh : p*((a*v)%q) ≤ (p-1)*q) :
    (1:ℝ)/(p : ℝ) ≤ dist ((((a : ℝ)/q)*(v : ℝ) : ℝ) : UnitAddCircle) 0 := by
  have hpR : (0:ℝ) < p := by exact_mod_cast hp
  have hqR : (0:ℝ) < q := by exact_mod_cast hq
  let r := (a*v)%q
  have hr : r ≤ q := (Nat.mod_lt _ hq).le
  have hlo : (q:ℝ) ≤ (p:ℝ)*(r:ℝ) := by exact_mod_cast hl
  have hhi : (p:ℝ)*(r:ℝ) ≤ ((p-1:ℕ):ℝ)*(q:ℝ) := by exact_mod_cast hh
  rw [Nat.cast_sub (show 1 ≤ p by omega),Nat.cast_one] at hhi
  rw [dist_zero_right, UnitAddCircle.norm_eq, div_mul_eq_mul_div,
    ← Nat.cast_mul, abs_sub_round_div_natCast_eq, Nat.cast_min, Nat.cast_sub hr,
    ← min_div_div_right hqR.le, le_min_iff]
  constructor <;> apply (le_div_iff₀ hqR).2 <;> field_simp <;> linarith

private theorem nonzero_slots_injective {p w : ℕ} (hp : Nat.Prime p)
    (hw : ¬ p ∣ w) :
    Function.Injective (fun j : Fin (p-1) => ((j.val+1)*w)%p) := by
  intro j l he
  by_contra hne
  have hcop := hp.coprime_iff_not_dvd.mpr hw
  have impossible (x y : Fin (p-1)) (hxy : x.val < y.val)
      (hres : ((x.val+1)*w)%p = ((y.val+1)*w)%p) : False := by
    have hle := Nat.mul_le_mul_right w (show x.val+1 ≤ y.val+1 by omega)
    have hd := (Nat.modEq_iff_dvd' hle).mp hres
    rw [← Nat.sub_mul] at hd
    have hbig := Nat.le_of_dvd (show 0 < y.val+1-(x.val+1) by omega)
      (hcop.dvd_of_dvd_mul_right hd)
    omega
  rcases lt_or_gt_of_ne (show j.val ≠ l.val from fun h => hne (Fin.ext h)) with h | h
  · exact impossible j l h he
  · exact impossible l j h he.symm

private theorem unit_slots {p m : ℕ} (hp : Nat.Prime p) (hm : m < p-1)
    (z : Fin m → ℕ) :
    ∃ j : ℕ, 0 < j ∧ j < p ∧ ∀ i, ¬ p ∣ z i →
      0 < (j*z i)%p ∧ (j*z i)%p ≤ p-2 := by
  classical
  have hp2 := hp.two_le
  have nz (j : Fin (p-1)) (i : Fin m) (hn : ¬ p ∣ z i) :
      0 < ((j.val+1)*z i)%p := by
    apply Nat.pos_of_ne_zero
    intro hz
    rcases hp.dvd_mul.mp (Nat.dvd_of_mod_eq_zero hz) with h | h
    · have := Nat.le_of_dvd (show 0 < j.val+1 by omega) h
      omega
    · exact hn h
  by_contra! h
  have hbad (j : Fin (p-1)) : ∃ i : Fin m, ¬ p ∣ z i ∧ ((j.val+1)*z i)%p = p-1 := by
    obtain ⟨i,hi,hfail⟩ := h (j.val+1) (by omega) (by omega)
    have hpos := nz j i hi
    have hlt := Nat.mod_lt ((j.val+1)*z i) hp.pos
    exact ⟨i,hi,by omega⟩
  choose f hf using hbad
  obtain ⟨j,l,hjl,he⟩ := Fintype.exists_ne_map_eq_of_card_lt f (by simpa using hm)
  have hres : ((j.val+1)*z (f j)) % p = ((l.val+1)*z (f j)) % p := by
    rw [(hf j).2, he, (hf l).2]
  exact hjl (nonzero_slots_injective hp (hf j).1 hres)

/-- One-sided shifts handle a singleton divisible shell when its speed is maximal.
Each other speed rules out at most one nonzero digit. -/
theorem singleton_maximal {p m : ℕ} (hp : Nat.Prime p) (hm : m < p-1)
    (z : Fin m → ℕ) (i₀ : Fin m) (hpos : 0 < z i₀) (_hdiv : p ∣ z i₀)
    (hmax : ∀ i, z i ≤ z i₀) (hsingle : ∀ i, p ∣ z i → i = i₀) :
    ∃ t : ℝ, 0 ≤ t ∧ ∀ i, (1:ℝ)/(p : ℝ) ≤
      dist ((t*(z i : ℝ) : ℝ) : UnitAddCircle) 0 := by
  obtain ⟨j, _, _, hj⟩ := unit_slots hp hm z
  let V := z i₀
  let q := p*V
  let a := j*V+1
  have hq : 0 < q := Nat.mul_pos hp.pos hpos
  refine ⟨(a:ℝ)/q, by positivity, ?_⟩
  intro i
  let r := (j*z i)%p
  have hsplit : a*z i = (j*z i/p)*q + (V*r+z i) := by
    have he := Nat.div_add_mod (j*z i) p
    dsimp [a,q,r]
    nlinarith [congrArg (fun n : ℕ => n*V) he]
  have hp2 := hp.two_le
  have hV : 0 < V := hpos
  have hband : V ≤ V*r+z i ∧ V*r+z i ≤ (p-1)*V := by
    by_cases h : p ∣ z i
    · have hr : r = 0 := Nat.mod_eq_zero_of_dvd (dvd_mul_of_dvd_right h j)
      rw [hsingle i h, hr, mul_zero, zero_add]
      exact ⟨le_rfl, by exact le_mul_of_one_le_left (by omega) (by omega)⟩
    · obtain ⟨hr,hr'⟩ := hj i h
      have hlo : V*1 ≤ V*r := Nat.mul_le_mul_left _ hr
      have hhi : V*r ≤ V*(p-2) := Nat.mul_le_mul_left _ hr'
      have hmax' : z i ≤ V := hmax i
      have he : (p-1)*V = V*(p-2)+V := by
        rw [show p-1 = (p-2)+1 by omega, Nat.add_mul, one_mul, Nat.mul_comm (p-2)]
      rw [he]
      omega
  have hlt : V*r+z i < q := by
    have hstep : (p-1)*V < p*V := Nat.mul_lt_mul_of_pos_right (by omega) hV
    exact hband.2.trans_lt hstep
  have hre : (a*z i)%q = V*r+z i := by
    rw [hsplit, Nat.mul_comm (j*z i/p), Nat.mul_add_mod_self_left, Nat.mod_eq_of_lt hlt]
  apply residue_to_circle p a q (z i) hp.pos hq <;> rw [hre]
  · exact Nat.mul_le_mul_left p hband.1
  · simpa [q, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using Nat.mul_le_mul_left p hband.2

/-- At a common phase scale V, divisible speeds may occupy one or more
positions in [V,(p-1)V]. A nondivisible speed at most V costs one nonzero
digit, and a speed at most 2V costs at most two. -/
theorem bounded_shell {p m V : ℕ} (hp : Nat.Prime p) (hV : 0 < V)
    (z : Fin m → ℕ)
    (hDiv : ∀ i, p ∣ z i → V ≤ z i ∧ z i ≤ (p-1)*V)
    (hNondiv : ∀ i, ¬ p ∣ z i → z i ≤ 2*V)
    (hcost : (∑ i ∈ Finset.univ.filter (fun i => ¬ p ∣ z i),
      if z i ≤ V then 1 else 2) < p-1) :
    ∃ t : ℝ, 0 ≤ t ∧ ∀ i, (1:ℝ)/(p : ℝ) ≤
      dist ((t*(z i : ℝ) : ℝ) : UnitAddCircle) 0 := by
  classical
  let U := Finset.univ.filter (fun i : Fin m => ¬ p ∣ z i)
  let residue (i : Fin m) (j : Fin (p-1)) := ((j.val+1)*z i)%p
  let bad (i : Fin m) : Finset (Fin (p-1)) :=
    Finset.univ.filter (fun j => (p-1)*V < V*residue i j+z i)
  have hp2 := hp.two_le
  have hcard : ∀ i ∈ U, (bad i).card ≤ if z i ≤ V then 1 else 2 := by
    intro i hi
    have hn : ¬ p ∣ z i := (Finset.mem_filter.mp hi).2
    have hinj : Function.Injective (residue i) := nonzero_slots_injective hp hn
    have hlt (j : Fin (p-1)) : residue i j < p := Nat.mod_lt _ hp.pos
    have hnum (j : Fin (p-1)) (hj : j ∈ bad i) : (p-1)*V < V*residue i j+z i :=
      (Finset.mem_filter.mp hj).2
    by_cases hslow : z i ≤ V
    · rw [if_pos hslow]
      have hbad (j : Fin (p-1)) (hj : j ∈ bad i) : residue i j = p-1 := by
        by_contra hne
        have hr : residue i j ≤ p-2 := by have := hlt j; omega
        have hv := Nat.mul_le_mul_left V hr
        have hsum : V*(p-2)+V = (p-1)*V := by
          rw [show p-1 = (p-2)+1 by omega, Nat.add_mul, one_mul, Nat.mul_comm (p-2)]
        have := hnum j hj
        omega
      exact Finset.card_le_one.mpr fun j hj k hk => hinj ((hbad j hj).trans (hbad k hk).symm)
    · rw [if_neg hslow]
      have hsubset : (bad i).image (residue i) ⊆ {p-2,p-1} := by
        intro r hr
        obtain ⟨j,hj,rfl⟩ := Finset.mem_image.mp hr
        have ha := hlt j
        have hb := hnum j hj
        have hz := hNondiv i hn
        have hcase : residue i j = p-2 ∨ residue i j = p-1 := by
          by_contra! hne
          have ht : residue i j+2 ≤ p-1 := by omega
          have hm := Nat.mul_le_mul_left V ht
          rw [Nat.mul_add, Nat.mul_comm V (p-1), Nat.mul_comm V 2] at hm
          omega
        simpa [Finset.mem_insert, Finset.mem_singleton] using hcase
      rw [← Finset.card_image_of_injective (bad i) hinj]
      exact (Finset.card_le_card hsubset).trans (Finset.card_insert_le _ _)
  have hbound : (U.biUnion bad).card < p-1 :=
    (Finset.card_biUnion_le.trans (Finset.sum_le_sum hcard)).trans_lt hcost
  obtain ⟨j,hj⟩ : ∃ j : Fin (p-1), j ∉ U.biUnion bad := by
    by_contra! h
    have hall : U.biUnion bad = Finset.univ := Finset.eq_univ_of_forall h
    rw [hall, Finset.card_univ, Fintype.card_fin] at hbound
    omega
  let q := p*V
  let a := (j.val+1)*V+1
  have hq : 0 < q := Nat.mul_pos hp.pos hV
  refine ⟨(a:ℝ)/q, by positivity, ?_⟩
  intro i
  let r := residue i j
  have hadd : a*z i = ((j.val+1)*z i/p)*q + (V*r+z i) := by
    have he := Nat.div_add_mod ((j.val+1)*z i) p
    dsimp [a,q,r,residue]
    nlinarith [congrArg (fun n : ℕ => n*V) he]
  have hwindow : V ≤ V*r+z i ∧ V*r+z i ≤ (p-1)*V := by
    by_cases h : p ∣ z i
    · have hr : r = 0 := Nat.mod_eq_zero_of_dvd (dvd_mul_of_dvd_right h (j.val+1))
      rw [hr,mul_zero,zero_add]
      exact hDiv i h
    · have hr : 0 < r := by
        apply Nat.pos_of_ne_zero
        intro hzero
        rcases hp.dvd_mul.mp (Nat.dvd_of_mod_eq_zero hzero) with hD | hD
        · have := Nat.le_of_dvd (show 0 < j.val+1 by omega) hD
          omega
        · exact h hD
      have hlo := Nat.mul_le_mul_left V (show 1 ≤ r by omega)
      have hbad : j ∉ bad i := fun hj' => hj (Finset.mem_biUnion.mpr
        ⟨i, Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩, hj'⟩)
      refine ⟨by omega, ?_⟩
      by_contra! hb
      exact hbad (Finset.mem_filter.mpr ⟨Finset.mem_univ _,hb⟩)
  have hlt : V*r+z i < q := hwindow.2.trans_lt
    (Nat.mul_lt_mul_of_pos_right (by omega) hV)
  have he : (a*z i)%q = V*r+z i := by
    rw [hadd, Nat.mul_comm (((j.val+1)*z i)/p), Nat.mul_add_mod_self_left, Nat.mod_eq_of_lt hlt]
  apply residue_to_circle p a q (z i) hp.pos hq <;> rw [he]
  · exact Nat.mul_le_mul_left p hwindow.1
  · simpa [q,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using Nat.mul_le_mul_left p hwindow.2

/-- Pairwise coprimality in the nondivisible shell makes the exact leaf's
thinning lower bound automatic when the shell has at least one spare index. -/
theorem thinning_lower_bound {m p s q c : ℕ} (z : Fin m → ℕ)
    (hc : 0 < c) (hcq : c < q)
    (hcard : s+1 ≤ (Finset.univ.filter (fun i => ¬ p ∣ z i)).card)
    (hpair : ∀ i j, ¬ p ∣ z i → ¬ p ∣ z j → i ≠ j → Nat.Coprime (z i) (z j)) :
    s ≤ (Finset.univ.filter (fun i => ¬ p ∣ z i ∧ ¬ q ∣ c*z i)).card := by
  let U := Finset.univ.filter (fun i => ¬ p ∣ z i)
  have hle : (U.filter (fun i => q ∣ c*z i)).card ≤ 1 := by
    apply Finset.card_le_one.mpr
    intro i hi j hj
    by_contra hne
    obtain ⟨hiU,hiD⟩ := Finset.mem_filter.mp hi
    obtain ⟨hjU,hjD⟩ := Finset.mem_filter.mp hj
    have hcop := hpair i j (Finset.mem_filter.mp hiU).2 (Finset.mem_filter.mp hjU).2 hne
    have hh : q ∣ Nat.gcd (c*z i) (c*z j) := Nat.dvd_gcd hiD hjD
    rw [Nat.gcd_mul_left, hcop.gcd_eq_one, mul_one] at hh
    exact (not_le_of_gt hcq) (Nat.le_of_dvd hc hh)
  have he := Finset.card_filter_add_card_filter_not (s := U) (fun i => q ∣ c*z i)
  have hcompl : U.filter (fun i => ¬ q ∣ c*z i) =
      Finset.univ.filter (fun i => ¬ p ∣ z i ∧ ¬ q ∣ c*z i) := by
    dsimp [U]
    rw [Finset.filter_filter]
  rw [hcompl] at he
  change s+1 ≤ U.card at hcard
  omega

def eightSpeeds : Fin 8 → ℕ := ![7,9,19,23,29,110,132,200]

/-- An eight-speed tuple with both multiple divisible speeds and a larger
nondivisible speed. The common-phase proof works at scale 110. -/
theorem eight_speeds_example :
    ∃ t : ℝ, 0 ≤ t ∧ ∀ i, (1:ℝ)/11 ≤
      dist ((t*(eightSpeeds i : ℝ) : ℝ) : UnitAddCircle) 0 :=
  bounded_shell (p := 11) (V := 110) (by decide) (by decide) eightSpeeds
    (by decide) (by decide) (by decide)

#print axioms bounded_shell
#print axioms thinning_lower_bound
#print axioms regimes
#print axioms singleton_maximal

end LonelyRunner.CollapsedPrimeShell
