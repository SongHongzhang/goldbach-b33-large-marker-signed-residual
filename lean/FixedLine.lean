import Mathlib

namespace B33

theorem fxln_parallel (a b s t k : ℤ) :
    (a+t*k)*s+(b-s*k)*t = a*s+b*t := by ring

theorem fxln_slope (a b s t k v z : ℤ) :
    (a+t*k)*v+(b-s*k)*z = a*v+b*z-(s*z-v*t)*k := by ring

theorem fxln_param {F : Type*} [Field F] (A a t k : F) (ht : t ≠ 0) :
    A*(a+t*k)/t = A*(a/t+k) := by
  field_simp

theorem fxln_budget (Q j L : ℝ) (hq : Q ≠ 0) (hj : j ≠ 0) (hl : L ≠ 0) :
    Q/(j^2*(Q^2/(j*L)))=L/(j*Q) := by field_simp

theorem fxln_save (Q S T K N F : ℝ) (hk : K ≠ 0) :
    (Q*S*T)*(F*Q/K)*N = (Q*S*T*K*N)*(Q*F/K^2) := by
  field_simp

theorem fxln_absorb (D E R : ℝ) (hD : 0 ≤ D) (hE : 0 ≤ E)
    (h : D ≤ Real.sqrt (D*E) + R) :
    D ≤ E+2*R := by
  have h1 := Real.sq_sqrt (mul_nonneg hD hE)
  have h2 := Real.sqrt_nonneg (D*E)
  have h3 : 2*Real.sqrt (D*E) ≤ D+E := by
    nlinarith [sq_nonneg (D-E)]
  linarith

theorem fxln_range :
    (111.9997+41.7-11.0001-85.0001 : ℚ) ≥ 57.6995 ∧
    (85.0001+25.2-2*57.6995 : ℚ) < -5.19 ∧
    (111.9997 - 11.0001 - 85.0001 : ℚ) < 17 ∧
    (85.0001/2 - 57.6995 : ℚ) < -15.19 := by norm_num

end B33

#print axioms B33.fxln_parallel
#print axioms B33.fxln_slope
#print axioms B33.fxln_param
#print axioms B33.fxln_budget
#print axioms B33.fxln_save
#print axioms B33.fxln_absorb
#print axioms B33.fxln_range
