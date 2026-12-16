import Mathlib

namespace B33

theorem band_inside {x s l : ℝ} (hx : x ≤ 1/16) (hl : 0 ≤ l)
    (hu : s+l ≤ 1/16) (h : 0.61734 < 4*x+4*s+2*(s+l)) :
    l < 0.001915 ∧ 0.96936*(1/16-l) < s ∧ s ≤ 1/16-l := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem band_unique {l s k : ℝ} (hl : 0 ≤ l) (hk : l ≤ 0.001915)
    (hs : 0.96936*(1/16-l) < s) (hr : 0.0587 < k) :
    0.0587 < s ∧ 0.060585 < s+l ∧ 1/16 < s+k := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem band_constant {x c : ℝ} (hx : 1 < x) (hc : 0 < c) :
    Real.log (Real.log x / Real.log (x ^ c)) = -Real.log c := by
  rw [Real.log_rpow (by linarith : 0 < x)]
  have h : Real.log x ≠ 0 := (Real.log_pos hx).ne'
  rw [show Real.log x / (c * Real.log x) = c⁻¹ by field_simp, Real.log_inv]

theorem band_joint {α : Type*} (s : Finset α) (w v : α → ℝ) (c : ℝ) :
    ∑ b ∈ s, w b * v b =
    c * ∑ b ∈ s, w b + ∑ b ∈ s, w b * (v b - c) := by
  rw [Finset.mul_sum, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl (fun b _ => by ring)

theorem band_cross {x y k : ℝ} (hk : 0 < k) :
    k*(1/16-y) < x ↔ 1/16-x/k < y := by
  rw [sub_lt_comm, lt_div_iff₀ hk, mul_comm]

#print axioms band_inside
#print axioms band_unique
#print axioms band_constant
#print axioms band_joint
#print axioms band_cross
end B33
