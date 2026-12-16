import Mathlib

namespace B33

theorem bmdcz_product (x y z a b c : ℚ) :
    (x/a)*(y/b)*(z/c) = x*y*z/(a*b*c) := by
  simp only [div_eq_mul_inv,mul_inv_rev]
  ring

theorem bmdcz_long (a b c : ℚ) (h : 34 ≤ a+b+c) :
    11 < a ∨ 11 < b ∨ 11 < c := by
  by_contra! h₁
  linarith

theorem bmdcz_weight (s t u : ℚ) (h : s ≤ 53.3) (ht : t ≤ s) (hu : u ≤ 6) :
    t-48+u-22 < -10 ∧ -20+3*s/8 ≤ -0.0125 ∧
    s-48-11/2 ≤ -0.2 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem bmdcz_budget (s : ℚ) (hb : s ≤ 53.3) :
    1.5*(s-16)-42.5 < 22 ∧ 1.5*(s-16)-48 ≤ 8 ∧
    -22 < 5-s/2 ∧
    (96+8-(107-s)-11)/2-(s-16)-11 < 5-s/2 ∧
    s-48+(53.5-s+(5-s/2)/2)/2 = -20+3*s/8 := by
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

theorem bmdcz_width :
    (112-56-22 : ℚ) = 34 ∧ 34/3 > (11:ℚ) ∧
    (53.3-53.5 : ℚ)+7*0.04/2 ≤ -0.06 := by norm_num

end B33

#print axioms B33.bmdcz_product
#print axioms B33.bmdcz_long
#print axioms B33.bmdcz_weight
#print axioms B33.bmdcz_budget
#print axioms B33.bmdcz_width
