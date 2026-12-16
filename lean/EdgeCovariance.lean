import Mathlib

namespace B33

theorem edcv_reverse {F : Type*} [Field F] (C j c m u p : F)
    (hp : p = u+j*c) (hj : j ≠ 0) (hm : m ≠ 0) :
    -C*c/m=C*u/(j*m)-C*p/(j*m) := by
  subst p
  field_simp
  ring

theorem edcv_gram (a b c d : ℂ) :
    (a*star b) * star (c*star d) =
      (a*star c) * star (b*star d) := by
  simp only [star_mul, star_star]; ring

theorem edcv_trace (x y w : ℝ) (hw : 0 < w) :
    2*x*y ≤ w*x^2+y^2/w := by
  rw [add_comm, ← sub_le_iff_le_add, le_div_iff₀ hw]
  nlinarith [sq_nonneg (w*x-y)]

theorem edcv_cost (H Q M d R : ℝ) (hh : H ≠ 0) (hm : M ≠ 0) :
    Q*M^2*(d*R)/(H*M)^2 = Q*d*R/H^2 := by field_simp

theorem edcv_diag (H M d : ℝ) (hh : H ≠ 0) (hm : M ≠ 0) :
    H*M^2*d/(H*M)^2=d/H := by field_simp

theorem edcv_tail (X Y Z : ℝ) (hy : X ≤ Y+Z)
    (hz : Z ≤ X/2) : X/2 ≤ Y := by linarith

theorem edcv_exp :
    (85.0001 + (6.15+5.12)+51.5-2*(84.9999-11.0001) : ℚ) < -0.22 ∧
    (5.12+6.15-(84.9999-11.0001) : ℚ) < -62.7 ∧
    (5.12+6.15-(5.299+10.9999) : ℚ) < -5.02 ∧
    (2*(84.9999-11.0001)-85.0001-6.15 : ℚ) > 56.84 := by norm_num

end B33

#print axioms B33.edcv_reverse
#print axioms B33.edcv_gram
#print axioms B33.edcv_trace
#print axioms B33.edcv_cost
#print axioms B33.edcv_diag
#print axioms B33.edcv_tail
#print axioms B33.edcv_exp
