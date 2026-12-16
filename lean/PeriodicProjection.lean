import Mathlib

namespace B33

theorem bmdp_reflect (x y z : ℂ) :
    (x+y)*z/2 - (y-x)*z/2 = x*z := by ring

theorem bmdp_sign (x y : ℂ) :
    (‖x+y‖^2 + ‖x-y‖^2)/2 = ‖x‖^2 + ‖y‖^2 := by
  have h := parallelogram_law_with_norm ℝ x y
  nlinarith

theorem bmdp_flat (k q m s : ℝ) (hk : q ≤ k) (hq : 0 < q)
    (hm : 0 < m) (hs : 0 ≤ s) :
    (1+k/q)*q*s*m^2/(k*m*q*m) ≤ 2*s/q := by
  have hp := hq.trans_le hk
  field_simp
  nlinarith [mul_le_mul_of_nonneg_right hk hs]

theorem bmdp_loss (e r p : ℝ)
    (h : r ≤ e/2) (hp : e ≤ p+r) : e/2 ≤ p := by linarith

theorem bmdp_contribution (q j t d m : ℝ)
    (hq : 0 < q) (hj : 0 < j) (hm : 0 < m) :
    q^2 * (q*t*d/(j*m)) / (q^2*j)^2 = t*d/(q*j^3*m) := by
  field_simp

theorem bmdp_size :
    (112 - 11 - 10 : ℚ) > 85 ∧
    (11 + 27 - 85 : ℚ) < -10 ∧
    (85 + 3*11 + 4.9 - 112 : ℚ) < 11 := by norm_num

end B33

#print axioms B33.bmdp_reflect
#print axioms B33.bmdp_sign
#print axioms B33.bmdp_flat
#print axioms B33.bmdp_loss
#print axioms B33.bmdp_contribution
#print axioms B33.bmdp_size
