import Mathlib

namespace B33

open Finset

theorem targets_reduction {a b c d r : ℤ}
    (h : (a : ZMod r.natAbs) * d = (c : ZMod r.natAbs) * b) :
    (r.natAbs : ℤ) ∣ a*d-c*b := by
  rw [← ZMod.intCast_zmod_eq_zero_iff_dvd]
  push_cast
  exact sub_eq_zero.mpr h

theorem targets_pairs {ι κ : Type*} [DecidableEq κ]
    (s : Finset ι) (u : Finset κ) (p : ι → κ) (hp : ∀ i ∈ s, p i ∈ u) :
    (∑ b ∈ u, ((s.filter (fun i => p i = b)).card : ℝ)^2) =
    ∑ i ∈ s, ∑ j ∈ s, if p i = p j then (1 : ℝ) else 0 := by
  have hf (b : κ) : ((s.filter (fun i => p i = b)).card : ℝ) =
      ∑ i ∈ s, if p i = b then (1 : ℝ) else 0 := by
    rw [← sum_filter]
    simp
  simp_rw [hf, sq, sum_mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro i hi
  rw [sum_comm]
  apply sum_congr rfl
  intro j hj
  simp [hp j hj]

theorem targets_bound {a b c u r x : ℝ} (hr : 0 < r) (hx : 0 < x)
    (hb : 0 ≤ b)
    (h : u^2 ≤ a*b) (h1 : a ≤ r^2*x) (h2 : b ≤ r*c+c^2) :
    (u / r^2)^2 ≤ (x/r)*(c+c^2/r) := by
  have he := h.trans (mul_le_mul h1 h2 hb (by positivity))
  rw [div_pow, div_le_iff₀ (by positivity)]
  apply he.trans_eq
  field_simp

theorem targets_exponents {y r e : ℝ} (he : e ≤ 0.000000001)
    (hy : y ≤ 112+176*900*e) (hr : 96-176*162*e ≤ r) :
    y-r+0.002 < 16.003 ∧ y-2*r+0.002 < -79.99 ∧
    y-r-4*4.01 < -0.039 ∧ 2*y-3*r-2*4.01 < -72 := by
  repeat' apply And.intro
  all_goals linarith

#print axioms targets_reduction
#print axioms targets_pairs
#print axioms targets_bound
#print axioms targets_exponents

end B33
