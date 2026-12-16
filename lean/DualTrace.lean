import Mathlib

namespace B33

theorem dc_inverse (M a b c d e f g h i : ℚ) (hm : M ≠ 0) :
    (!![1/M,0,0;0,0,1;0,1,0] : Matrix (Fin 3) (Fin 3) ℚ) *
    !![a,d,M*g;b,e,M*h;c,f,i] * !![M,0,0;0,0,1;0,1,0] =
    !![a,g,d/M;M*c,i,f;M*b,M*h,e] := by
  ext r s
  fin_cases r <;> fin_cases s <;> simp [Matrix.mul_apply, Fin.sum_univ_succ] <;> field_simp

theorem dc_cusp (M a b c d e f g h i : ℚ) (hm : M ≠ 0) :
    (!![1,0,0;0,0,1;0,M,0] : Matrix (Fin 3) (Fin 3) ℚ) *
    !![a,b,c;d,e,f;M*g,M*h,i] * !![1,0,0;0,0,1/M;0,1,0] =
    !![a,c,b/M;M*g,i,h;M*d,M*f,e] := by
  ext r s
  fin_cases r <;> fin_cases s <;> simp [Matrix.mul_apply, Fin.sum_univ_succ] <;> field_simp

theorem dc_shift (r m z : ℂ) :
    r-m-(r-m)*(1-z) = r*z-m*z := by ring

theorem dc_weight (m z : ℂ) : -m*z - m*(1/2-z) = -m/2 := by ring

theorem dc_volume (M : ℝ) (h : 0 < M) :
    (1/Real.sqrt M)^2 = 1/M := by rw [div_pow, one_pow, Real.sq_sqrt h.le]

end B33

#print axioms B33.dc_inverse
#print axioms B33.dc_cusp
#print axioms B33.dc_shift
#print axioms B33.dc_weight
#print axioms B33.dc_volume
