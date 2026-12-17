import Mathlib

namespace B33

theorem bsignfl_point (x t : ℝ) (hx : 0 ≤ x) (ht : 0 ≤ t) :
    3*t^2*x^2 ≤ x^4+2*t^3*x := by
  have h : 0 ≤ x*(x-t)^2*(x+2*t) := by positivity
  linarith

theorem bsignfl_moment (t m b : ℝ) (ht : 0 < t) (hb : b ≤ 2*t^4)
    (h : 3*t^2*t^2 ≤ b+2*t^3*m) : t/2 ≤ m := by
  apply le_of_mul_le_mul_left _ (show 0 < 2*t^3 by positivity)
  linarith

theorem bsignfl_off (a n d q : ℝ) (hq : 0 < q) (hn : n^2 ≤ q*a)
    (hd : 2*q*d ≤ n^2) : n^2/(2*q) ≤ a-d := by
  rw [div_le_iff₀ (by positivity)]
  linarith

theorem bsignfl_scale (h k l q : ℝ)
    (hh : 0 < h) (hk : 0 < k) (hl : 0 < l) (hq : 0 < q) :
    q*k/(h*k^2*l^2)^2 * (h^2*k^2/q)*l^4 = 1/k := by
  field_simp

theorem bsignfl_gap : (85:ℝ) - 51 - 40 = -6 ∧ (27:ℝ) - 40/2 = 7 := by
  norm_num

end B33

#print axioms B33.bsignfl_point
#print axioms B33.bsignfl_moment
#print axioms B33.bsignfl_off
#print axioms B33.bsignfl_scale
#print axioms B33.bsignfl_gap
