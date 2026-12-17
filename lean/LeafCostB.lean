import Mathlib

namespace B33

theorem bleafcost_orient (x y z t : ℝ) (hx : 0 < x) (hz : 0 < z)
    (h : y*t ≤ x*z) : x*y*t/(x^2*z) ≤ 1 := by
  rw [div_le_iff₀ (by positivity)]
  nlinarith [mul_le_mul_of_nonneg_left h hx.le]

theorem bleafcost_weight (u v : ℝ) (hu : 0 ≤ u) (hv : 0 ≤ v) :
    3*u*v^2 ≤ u^3+2*v^3 := by
  nlinarith [mul_nonneg (sq_nonneg (u-v)) (show 0 ≤ u+2*v by positivity)]

theorem bleafcost_cross (x y s t : ℝ) (hs : 0 < s) (ht : 0 < t) :
    2*x*y ≤ t/s*x^2 + s/t*y^2 := by
  field_simp
  nlinarith [sq_nonneg (t*x-s*y)]

theorem bleafcost_sum (a b c d : ℝ) (ha : 0 ≤ a) (hc : 0 ≤ c)
    (hab : a ≤ b) (hcd : c ≤ d) : a*c ≤ b*d := by
  exact mul_le_mul hab hcd hc (ha.trans hab)

theorem bleafcost_budget (u v : ℝ) (hu : u < -16.29) (hv : v < -1.78) :
    u+16.2 < -0.09 ∧ v+1.7 < -0.08 ∧
    (u+v)/2+8.95 < -0.085 := by
  repeat' first | constructor | linarith

end B33

#print axioms B33.bleafcost_orient
#print axioms B33.bleafcost_weight
#print axioms B33.bleafcost_cross
#print axioms B33.bleafcost_sum
#print axioms B33.bleafcost_budget
