import Mathlib

namespace B33

theorem pw_zero (u a : ℂ) (h : u ≠ 1) :
    u/(u-1)*(1-a)-1 = -(u*a-1)/(u-1) := by
  have h1 : u-1 ≠ 0 := sub_ne_zero.mpr h
  field_simp
  ring

theorem pw_same (q : ℝ) (hq : 1 ≤ q) : (q-1)^2 ≤ q^2 := by nlinarith

theorem pw_split (a b c d : ℂ) : a*b - (a-c)*(b-d) = c*b+a*d-c*d := by ring

theorem pw_scale (q : ℝ) (hq : 2 ≤ q) : 1/(q-1) ≤ 2/q := by
  rw [div_le_div_iff₀ (by linarith : 0 < q-1) (by linarith : 0 < q)]
  linarith

theorem pw_diag : (176:ℚ)+10.41-74.6997-84.9999-27 < -0.28 := by norm_num

theorem pw_budget (r q m : ℚ) (hr : 1.9 ≤ r) (hq : 84.9999 ≤ q)
    (hm : 0 ≤ m) (he : m ≤ 1) :
    27-q-0.07-r+m*(27-r) < -34.86 := by nlinarith

end B33

#print axioms B33.pw_zero
#print axioms B33.pw_same
#print axioms B33.pw_split
#print axioms B33.pw_scale
#print axioms B33.pw_diag
#print axioms B33.pw_budget
