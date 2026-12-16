import Mathlib

namespace B33

theorem edrc_clip (x L : ℝ) (hl : 0 ≤ L) (hx : 2*L ≤ x) :
    L*x ≤ 2*(x-L)^2 := by
  nlinarith [mul_nonneg (sub_nonneg.mpr hx) (show 0 ≤ x-L by linarith)]

theorem edrc_isom (x y L : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (ha : x ≤ L) (hb : y ≤ L) : x*y ≤ L^2 := by
  rw [sq]
  exact mul_le_mul ha hb hy (hx.trans ha)

theorem edrc_rectangle (a b c d e f g h : ℂ) :
    ((a*star b)*star (c*star d))*((e*star f)*star (g*star h)) =
    (a*star g)*(d*star b)*(e*star c)*(h*star f) := by
  simp only [star_mul, star_star]; ring

theorem edrc_kyfan (x y z : ℝ) (hx : x^2 ≤ y) (hy : y^2 ≤ z) :
    x^4 ≤ z := by nlinarith [sq_nonneg x]

theorem edrc_repeat (H J : ℝ) (hh : H ≠ 0) :
    H*J^2*(H^2*J)/H^4 = J^3/H := by field_simp

theorem edrc_norm (H U E : ℝ) :
    H^4*U^3*(U*E^4) = (H*U*E)^4 := by ring

theorem edrc_budget :
    (2*(58.0005-31.2)+3*0.01+4*5.07-(84.9999-11.0001) : ℚ) < -0.08 ∧
    (2*26.82+0.01+4*5.07-(84.9999-11.0001) : ℚ) < -0.06 ∧
    (-15.96+0.01 : ℚ) < -2*5.07 ∧
    (3*(16.3+0.01)-74 : ℚ) < -25 ∧
    (16.3-4*5.07 : ℚ) = -3.98 := by norm_num

end B33

#print axioms B33.edrc_clip
#print axioms B33.edrc_isom
#print axioms B33.edrc_rectangle
#print axioms B33.edrc_kyfan
#print axioms B33.edrc_repeat
#print axioms B33.edrc_norm
#print axioms B33.edrc_budget
