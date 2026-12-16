import Mathlib

namespace B33

theorem bbndz_spacing (a b r d : ℤ) (h : a*d ≠ b*r) :
    1 ≤ |a*d-b*r| := by
  have hh : 0 < |a*d-b*r| := abs_pos.mpr (sub_ne_zero.mpr h)
  omega

theorem bbndz_gap (x y : ℚ) (hx : |x| ≤ 1/1000) (hy : |y| ≤ 1/1000) :
    3/1000 ≤ 5/1000+x+y ∧ 5/1000+x+y ≤ 7/1000 := by
  rw [abs_le] at hx hy
  constructor <;> linarith

theorem bbndz_pair (c p u : ℂ) (h : p=0) (hc : c = -u) :
    c-p = -u := by rw [h,hc,sub_zero]

theorem bbndz_count (k m t : ℝ) (h : k*t^2 ≤ m) (ht : 0 < t) :
    k ≤ m/t^2 := (le_div_iff₀ (by positivity)).mpr h

theorem bbndz_budget :
    (9*9 : ℚ)*2/1000 < 1 ∧ (50.5+56 : ℚ) < 112 ∧
    (2*50.5+11 : ℚ) = 112 ∧ (4:ℚ)*6/1000 < 1 ∧
    (112.01+11 : ℚ)/2-85 < -23.49 ∧
    (4-20/2 : ℚ) < -5 ∧ (112-85 : ℚ)/2-11 = 2.5 := by norm_num

end B33

#print axioms B33.bbndz_spacing
#print axioms B33.bbndz_gap
#print axioms B33.bbndz_pair
#print axioms B33.bbndz_count
#print axioms B33.bbndz_budget
