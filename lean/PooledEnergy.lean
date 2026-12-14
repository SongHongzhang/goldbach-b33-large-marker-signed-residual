import Mathlib

namespace B33

/-- The two reduced numerators are compared at the same outer t.
    The two spacings in the inner sum may be different. -/
theorem same_outer (z w t u v h h' Z Z' k k' b b' : ℤ)
    (ha : u*Z = k + w*t*b) (hb : v*Z' = k' + w*t*b') :
    z*(h*Z - h'*Z')*(u*v) ≡ z*(h*k*v - h'*k'*u) [ZMOD w] := by
  apply Int.modEq_iff_dvd.mpr
  refine ⟨z*t*(h'*u*b' - h*v*b), ?_⟩
  linear_combination -z*h*v * ha + z*h'*u * hb

theorem same_gap (t u j k : ℤ) (hu : u=t-j*k) :
    Int.gcd k u = Int.gcd k t := by
  have he : u ≡ t [ZMOD k] := by
    apply Int.modEq_iff_dvd.mpr
    exact ⟨j, by rw [hu]; ring⟩
  rw [Int.gcd_comm, Int.gcd_comm k t, ← Int.gcd_emod, he, Int.gcd_emod]

/-- A collision forces a multiple of the reduced denominator. -/
theorem collision_mul {a b u v : ℕ} (hu : 0 < u) (he : a*v=b*u) :
    u / Nat.gcd a u ∣ v := by
  have hg := Nat.gcd_pos_of_pos_right a hu
  have hd := Nat.gcd_dvd_left a u
  have hu' := Nat.gcd_dvd_right a u
  have hc := Nat.coprime_div_gcd_div_gcd hg
  apply hc.symm.dvd_of_dvd_mul_left
  refine ⟨b, ?_⟩
  apply Nat.eq_of_mul_eq_mul_left hg
  rw [← mul_assoc, Nat.mul_div_cancel' hd, ← mul_assoc, Nat.mul_div_cancel' hu',
    he, mul_comm b]

theorem pooled_budget {q j t z : ℝ}
    (hq : q ≤ 455/1000) (hj : j ≤ 1/16)
    (hl : 6254/100000 ≤ t) (hz : 9999/10000 ≤ z)
    (ht : 7*q+5*t ≤ 37475/10000) :
    let h := 2*q + j - z + t
    j-t ≤ -4/100000 ∧ 2*q+2*j-z-t ≤ -2744/100000 ∧
    h-t ≤ -274/10000 ∧ 2*h+(t-q)/2 ≤ -105/100000 ∧
    2*h-q ≤ -27/100 := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith

theorem two_windows {q t : ℝ}
    (h : (q ≤ 455/1000 ∧ t ≤ 1125/10000) ∨ (q ≤ 438/1000 ∧ t ≤ 136/1000)) :
    7*q+5*t ≤ 37475/10000 := by
  rcases h with ⟨hq,ht⟩|⟨hq,ht⟩ <;> linarith

end B33

#print axioms B33.same_outer
#print axioms B33.same_gap
#print axioms B33.collision_mul
#print axioms B33.pooled_budget
#print axioms B33.two_windows
