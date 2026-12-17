import Mathlib

namespace B33

theorem bwalshm_sign (r t : ℝ) (hr : r ≠ 0) (ht : t ≠ 0) :
    ((r+r/t)/2 - (r-r/t)/2)/r = 1/t ∧
    (r+r/t)/2 + (r-r/t)/2 = r := by
  constructor
  · field_simp
    ring
  · ring

theorem bwalshm_bit (s : ℝ) (hs : s^2 = 1) :
    Complex.normSq (1 + s * Complex.I) = 2 := by
  rw [Complex.normSq_apply]
  simp
  nlinarith

theorem bwalshm_tensor (U V P : ℂ) (h : U * V = 1) (hp : P * P = P) :
    (U * P) * (V * P) = P := by
  calc
    _ = (U*V)*(P*P) := by ring
    _ = _ := by rw [h,hp,one_mul]

theorem bwalshm_size (b w k t : ℝ) (hb : 0 < b) (hw : 0 < w) (ht : 0 < t)
    (h : k = 4*b*w^2*t^2) :
    (k / t)^2 / (b*w^2) = 4*k ∧
    4*b*(k/t)^2 = (4*b*w)^2*k := by
  subst k
  constructor <;> field_simp

theorem bwalshm_budget :
    (79:ℚ)/2+17/6-68 = -27+4/3 ∧
    (28+40+(28:ℚ)/3)/2-68 < -29 ∧
    (79:ℚ)/2-68 < -27 := by
  norm_num

end B33

#print axioms B33.bwalshm_sign
#print axioms B33.bwalshm_bit
#print axioms B33.bwalshm_tensor
#print axioms B33.bwalshm_size
#print axioms B33.bwalshm_budget
