import Mathlib

namespace B33

theorem unvt_cost (d e f : ℝ) (hd : 0 ≤ d) (h : d = 0 ∨ d = 1) :
    |(d+e)*(d+f)-d| ≤ d*(|e|+|f|)+(e^2+f^2)/2 := by
  have hd' : d*d = d := by rcases h with h|h <;> rw [h] <;> norm_num
  rw [show (d+e)*(d+f)-d = d*(e+f)+e*f by nlinarith]
  apply (abs_add_le _ _).trans
  rw [abs_mul, abs_of_nonneg hd, abs_mul]
  apply add_le_add (mul_le_mul_of_nonneg_left (abs_add_le _ _) hd)
  nlinarith [sq_nonneg (|e|-|f|), sq_abs e, sq_abs f]

theorem unvt_tensor (x y a b : ℝ) :
    |x*y-a*b| ≤ |x-a| * |y-b|+|x-a| * |b|+|a| * |y-b| := by
  rw [show x*y-a*b = (x-a)*(y-b)+(x-a)*b+a*(y-b) by ring]
  refine (abs_add_le _ _).trans ?_
  refine add_le_add ((abs_add_le _ _).trans ?_) ?_ <;> simp [abs_mul]

theorem unvt_scale (a b : ℕ) (ha : 0 < a) (hab : 2*a < b) :
    a < 2*a ∧ 2*a < b ∧ b < 2*b := by omega

theorem unvt_ratio (x y a b : ℤ) (h : x*a = y*b) :
    (x*a)^2 = y^2*b^2 := by rw [h, mul_pow]

theorem unvt_budget :
    (2*16.3105-73.9998/2 : ℚ) < -4.37 ∧
    (3*16.3105-73.9998 : ℚ) < -25 ∧
    (4*16.3105-73.9998 : ℚ) < -8.75 ∧
    (58-41.7-4*5.07 : ℚ) > -4 := by norm_num

end B33

#print axioms B33.unvt_cost
#print axioms B33.unvt_tensor
#print axioms B33.unvt_scale
#print axioms B33.unvt_ratio
#print axioms B33.unvt_budget
