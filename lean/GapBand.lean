import Mathlib

namespace B33

theorem gpbd_common {F : Type*} [Field F] (j c u p m : F)
    (hj : j ≠ 0) (hm : m ≠ 0) (hp : p = u+j*c) :
    (-p/(j*m)+c/m = -u/(j*m)) ∧ (u/(j*m)+c/m = p/(j*m)) := by
  subst p
  constructor
  · field_simp
    ring
  · field_simp

theorem gpbd_rescale {F : Type*} [Field F] (c C m t : F) (hc : c ≠ 0) :
    (-c/m)/(t*c/C) = (-1/m)/(t/C) := by
  simp only [div_eq_mul_inv, mul_inv_rev, inv_inv]
  have hi := mul_inv_cancel₀ hc
  linear_combination -(m⁻¹*C*t⁻¹)*hi

theorem gpbd_phase (u p c j t : ℝ) (hu : u ≠ 0) (hp : p ≠ 0)
    (he : p-u = j*c) :
    t*c/u-t*c/p = t*j*c^2/(u*p) := by
  field_simp
  linear_combination t*c*he

theorem gpbd_mult (x r : ℝ) (h : |x| ≤ r) :
    x^2 ≤ r*|x| := by
  nlinarith [sq_abs x, mul_le_mul_of_nonneg_right h (abs_nonneg x)]

theorem gpbd_gram (a b e : ℝ) (ha : |a| ≤ e) :
    |a*b| ≤ e*|b| := by
  rw [abs_mul]
  exact mul_le_mul_of_nonneg_right ha (abs_nonneg _)

theorem gpbd_cost (L d M r E : ℝ) (hM : 0 ≤ M) (hr : 0 ≤ r)
    (hd : d ≤ r*M*E^2) :
    (L*d)*(L*r*M) ≤ (L*M*r*E)^2 := by
  convert mul_le_mul_of_nonneg_left hd
    (mul_nonneg (mul_nonneg (sq_nonneg L) hr) hM) using 1 <;> ring

theorem gpbd_scales :
    (5.301+11.0001+85.0001/2-58.9 : ℚ) < -0.098 ∧
    (5.299+10.9999-2*5.07 : ℚ) > 6.15 ∧
    (84.9999-11.0001-58.9 : ℚ) > 15.09 ∧
    (5.301+11.0001-84.9999/2 : ℚ) < -26.19 := by norm_num

end B33

#print axioms B33.gpbd_common
#print axioms B33.gpbd_rescale
#print axioms B33.gpbd_phase
#print axioms B33.gpbd_mult
#print axioms B33.gpbd_gram
#print axioms B33.gpbd_cost
#print axioms B33.gpbd_scales
