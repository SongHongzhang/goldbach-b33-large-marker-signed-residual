import Mathlib

namespace B33

theorem bwalkcap_power (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    6*x*y^5 ≤ x^6+5*y^6 := by
  have h : 0 ≤ (x-y)^2*(x^4+2*x^3*y+3*x^2*y^2+4*x*y^3+5*y^4) := by positivity
  linarith only [h]

theorem bwalkcap_six (d t : ℝ) (hd : 0 ≤ d) (ht : d ≤ t) :
    d^6 ≤ t*d^5 := by
  simpa only [← pow_succ'] using mul_le_mul_of_nonneg_right ht (pow_nonneg hd 5)

theorem bwalkcap_row (x y d r : ℝ) (hx : 0 < x) (hy : 1 ≤ y)
    (hd : 0 ≤ d) (hr : 0 < r) :
    x*y*d/(x*(1+d/r)*y) ≤ r := by
  have h : 0 < y := by linarith
  field_simp
  linarith

theorem bwalkcap_psd (s t a b z : ℝ)
    (ha : a ≤ s*t) (hb : b ≤ s*t) (hz : t^2 ≤ z+a+b) :
    t^2 ≤ 2*z+4*s^2 := by
  nlinarith [sq_nonneg (t-2*s)]

theorem bwalkcap_window (x y d a c g s : ℝ)
    (hy : 10.99999 ≤ y) (hs : s ≤ 56.01)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (ht : 6*a+4*c+g < 5.1)
    (hd : d = x+2*y-2*a-c-g-s) :
    -16.29+(x-d)/6 < -9.77 ∧ -16.29+(x-d)/3 < -3.25 := by
  constructor <;> linarith

end B33

#print axioms B33.bwalkcap_power
#print axioms B33.bwalkcap_six
#print axioms B33.bwalkcap_row
#print axioms B33.bwalkcap_psd
#print axioms B33.bwalkcap_window
