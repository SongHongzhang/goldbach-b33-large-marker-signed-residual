import Mathlib

namespace B33

theorem brmfz_center (s u m t j : ℝ) (ht : t ≠ 0) (hm : m ≠ 0) (hj : j ≠ 0) :
    s/(t*m/j)-u/t = (s-u*m/j)/(t*m/j) := by field_simp

theorem brmfz_large (e x y j : ℝ) (hj : 0 < j)
    (h : e^2 ≤ (x*j)*y) : e^2/j ≤ x*y := by
  rw [div_le_iff₀ hj]
  linarith

theorem brmfz_coeff (a b c d : ℝ) (h : 0 < a) (g : 0 < b)
    (he : |d| ≤ c/(a*b)) : |a*d| ≤ c/b := by
  rw [abs_mul, abs_of_pos h]
  calc
    a*|d| ≤ a*(c/(a*b)) := by gcongr
    _ = _ := by field_simp

theorem brmfz_range (s : ℚ) (hl : 46.5 ≤ s) (hh : s ≤ 50.5) :
    3*(s-16) < 107 ∧ 107-s+22 < 107 ∧
    (107-(107-s)-22)/2-(s-16) = 5-s/2 ∧
    (96+3.75-(107-s)-11)/2-(s-16)-11 < 5-s/2 ∧
    -22 < 5-s/2 ∧
    s-48+(53.5-s+(5-s/2)/2)/2 ≤ -1.0625 := by
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem brmfz_budget :
    (112-50.5 : ℚ) > 2*11 ∧ (50.5-48 : ℚ) - 11/2 = -3 ∧
    (50.5-48 : ℚ) - 11 < -8 ∧ (46.5-48 : ℚ) < -1 := by norm_num

end B33

#print axioms B33.brmfz_center
#print axioms B33.brmfz_large
#print axioms B33.brmfz_coeff
#print axioms B33.brmfz_range
#print axioms B33.brmfz_budget
