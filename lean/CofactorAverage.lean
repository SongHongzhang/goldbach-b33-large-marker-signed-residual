import Mathlib

namespace B33
open Finset

/-- The resonant divisors match except when the denominator contains p. -/
theorem matching_multiples {p r d : ℕ} (hp : p.Prime) (hpr : ¬p ∣ r) :
    r ∣ p*d ↔ r ∣ d :=
  (hp.coprime_iff_not_dvd.mpr hpr).symm.dvd_mul_left

theorem large_injective {p q d j : ℕ} (hp : p.Prime) (hq : q.Prime)
    (hj : 0 < j) (hlt : j < p) (he : p*d = q*j) : p = q ∧ d = j := by
  have h : p ∣ q*j := ⟨d,he.symm⟩
  have hpq : p ∣ q := (hp.dvd_mul.mp h).resolve_right fun hd =>
    hlt.not_ge (Nat.le_of_dvd hj hd)
  obtain rfl := (Nat.prime_dvd_prime_iff_eq hp hq).mp hpq
  exact ⟨rfl,Nat.eq_of_mul_eq_mul_left hp.pos he⟩

/-- One residue class after removing the common factor with b. -/
theorem average_class {g b q n r : ℕ} (hg : 0 < g) (hb : b.Coprime r)
    (i : ℕ) (hi : b*i ≡ 1 [MOD r]) :
    g*b*q ≡ g*n [MOD g*r] ↔ q ≡ i*n [MOD r] := by
  have ht : b*(i*n) ≡ n [MOD r] := by
    rw [← mul_assoc]
    simpa using hi.mul_right n
  rw [mul_assoc]
  constructor
  · intro h
    have h' := Nat.ModEq.mul_left_cancel' hg.ne' h
    exact (h'.trans ht.symm).cancel_left_of_coprime hb.symm
  · intro h
    exact ((h.mul_left b).trans ht).mul_left' g

/-- The density average only sees the divisor projections. -/
theorem average_projection (U : ℕ) (w f : ℕ → ℝ) :
    (∑ d ∈ Icc 1 U, w d / d * ∑ r ∈ d.divisors, f r) =
    ∑ r ∈ Icc 1 U, f r * ∑ d ∈ Icc 1 U, if r ∣ d then w d / d else 0 := by
  simp only [mul_sum]
  rw [sum_comm (s := Icc 1 U) (f := fun r d => f r * (if r ∣ d then w d / d else 0))]
  refine sum_congr rfl fun d hd => ?_
  have hp : 0 < d := (mem_Icc.mp hd).1
  have he : d.divisors = (Icc 1 U).filter (fun r => r ∣ d) := by
    ext r
    rw [Nat.mem_divisors, mem_filter, and_iff_left hp.ne']
    exact ⟨fun h => ⟨mem_Icc.mpr ⟨Nat.pos_of_dvd_of_pos h hp,
      (Nat.le_of_dvd hp h).trans (mem_Icc.mp hd).2⟩,h⟩,fun h => h.2⟩
  rw [he, sum_filter]
  refine sum_congr rfl fun r _ => ?_
  split <;> simp [mul_comm]

theorem average_exponent {δ : ℝ} (hd : 0 < δ) (hu : δ ≤ 7/16) :
    let k := 1-(1/16+δ)+1/16
    9/16 ≤ k ∧ k < 1 ∧ 1+2*k-2 = 1-2*δ ∧
      1-2*(1/3-1/16) = (11/24 : ℝ) ∧ 1-2*(7/16) = (1/8 : ℝ) := by
  dsimp
  refine ⟨by linarith,by linarith,by ring,by norm_num,by norm_num⟩

theorem small_moduli_budget {x : ℝ} (hs : 0.32 ≤ x) :
    2*(1/16 : ℝ)+2*0.06 < x ∧ 1/16+x/2 < x ∧
    (0.32 : ℝ)+1/16 < 1-9/16 := by
  refine ⟨by linarith,by linarith,by norm_num⟩

end B33

#print axioms B33.matching_multiples
#print axioms B33.large_injective
#print axioms B33.average_class
#print axioms B33.average_projection
#print axioms B33.average_exponent
#print axioms B33.small_moduli_budget
