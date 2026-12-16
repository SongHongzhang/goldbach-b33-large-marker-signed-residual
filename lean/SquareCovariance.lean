import Mathlib

namespace B33

variable {F : Type*} [Field F]

theorem sqcv_scale (x y : F) (hx : x ≠ 0) (hy : y ≠ 0) (hs : x+y ≠ 0) :
    1/x + 1/y = 1/((x+y)*(x/(x+y))*(1-x/(x+y))) := by
  rw [show 1-x/(x+y) = y/(x+y) by field_simp; ring]
  field_simp
  exact add_comm _ _

theorem sqcv_linear (a b s t : F) (hs : s ≠ 0) (ht : t ≠ 0)
    (ha : a ≠ 0) (h : a/s + b/t = 0) : t = -b*s/a := by
  field_simp at h ⊢
  linear_combination h

theorem sqcv_conic (x y r : F) (h : y*(1-y)=r*x*(1-x)) :
    (1-2*y)^2-r*(1-2*x)^2 = 1-r := by
  linear_combination -4*h

theorem sqcv_factor (x y k : F) :
    (y-k*x)*(y+k*x)=y^2-k^2*x^2 := by ring

theorem sqcv_count (p chi d : ℝ) (hp : p ≠ 0) :
    (p+p*d-chi-4)-(p-2)^2/p=p*d-chi-4/p := by field_simp; ring

theorem sqcv_negative (p d x y : ℝ) (hp : 0 < p) :
    p*d-x^2-(4/p)*y^2 ≤ p*d := by
  have h : 0 ≤ 4/p*y^2 := by positivity
  nlinarith [sq_nonneg x]

theorem sqcv_density (Q j N : ℝ) (hq : Q ≠ 0) (hj : j ≠ 0) (hn : N ≠ 0) :
    (Q/(j*N))/(Q/j)=1/N := by field_simp

theorem sqcv_scale_budget :
    (-5.299+2*0.1 : ℚ) < -5.09 ∧
    (5.12+6.15-16.2989 : ℚ) < -5.02 ∧
    (-5.299+0.21 : ℚ) < -5.08 := by norm_num

end B33

#print axioms B33.sqcv_scale
#print axioms B33.sqcv_linear
#print axioms B33.sqcv_conic
#print axioms B33.sqcv_factor
#print axioms B33.sqcv_count
#print axioms B33.sqcv_negative
#print axioms B33.sqcv_density
#print axioms B33.sqcv_scale_budget
