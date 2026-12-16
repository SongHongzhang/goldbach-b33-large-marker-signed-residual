import Mathlib

namespace B33

theorem frmk_solve (u c s t x y : ℝ) :
    (u*y-c*t)*s+(c*s-u*x)*t = u*(s*y-t*x) ∧
    (u*y-c*t)*x+(c*s-u*x)*y = c*(s*y-t*x) := by
  constructor <;> ring

theorem frmk_class (u c h s t x y m : ℤ) (hs : m ∣ x-h*s) (ht : m ∣ y-h*t)
    (hc : m ∣ c-h*u) : m ∣ u*y-c*t ∧ m ∣ c*s-u*x := by
  constructor
  · rw [show u*y-c*t = u*(y-h*t)-t*(c-h*u) by ring]
    exact dvd_sub (dvd_mul_of_dvd_right ht _) (dvd_mul_of_dvd_right hc _)
  · rw [show c*s-u*x = s*(c-h*u)-u*(x-h*s) by ring]
    exact dvd_sub (dvd_mul_of_dvd_right hc _) (dvd_mul_of_dvd_right hs _)

theorem frmk_near (u c k m t y : ℝ) (hm : m ≠ 0) :
    (u*y-(c+k*m)*t)/m = (u*y-c*t)/m-k*t := by field_simp; ring

theorem frmk_diff (x y r : ℝ) (hx : |x| ≤ r) (hy : |y| ≤ r) :
    (x-y)^2 ≤ 2*r*|x-y| := by
  have h : |x-y| ≤ 2*r := by linarith [abs_sub x y]
  nlinarith [sq_abs (x-y), mul_le_mul_of_nonneg_right h (abs_nonneg (x-y))]

theorem frmk_band (d L K r M : ℝ) (hd : d ≠ 0) (hL : L ≠ 0) (hK : K ≠ 0) :
    d*K * (r*(L/(4*K))*M/(L*d)) = r*M/4 := by field_simp

theorem frmk_trace (d a : ℝ) (hd : 0 ≤ d) (ha : a^2 ≤ d) :
    Real.sqrt d * a ≤ d := by
  nlinarith [Real.sq_sqrt hd, sq_nonneg (Real.sqrt d-a)]

theorem frmk_scales :
    (85.0001/2+2*(11.0001+5.301)-(84.9999-11.0001) : ℚ) < 1.11 ∧
    (2*1.11 : ℚ) < 6.15 ∧
    (10.9999+5.299-6.15 : ℚ) > 2*5.07 := by norm_num

end B33

#print axioms B33.frmk_solve
#print axioms B33.frmk_class
#print axioms B33.frmk_near
#print axioms B33.frmk_diff
#print axioms B33.frmk_band
#print axioms B33.frmk_trace
#print axioms B33.frmk_scales
