import Mathlib

namespace B33

theorem op_support (a x z : ℂ) :
    (!![a,0,0;x,1,0;0,0,1] : Matrix (Fin 3) (Fin 3) ℂ) *
    !![1,0,z;0,1,0;0,0,1] =
    !![1,0,a*z;0,1,x*z;0,0,1] * !![a,0,0;x,1,0;0,0,1] := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_succ]

theorem op_degree (c m d : ℕ) (h : -(m:ℤ) ≤ -((c:ℤ)+d)) :
    c + d ≤ m := by omega

theorem op_reverse (c m d : ℕ) (h : c + d ≤ m) :
    m - c - (m - c - d) = d := by omega

theorem op_log (c d m s : ℂ) :
    (1/2-s)*c-s*d = (1/2-s)*m + (m-c)/2-d-(1-s)*(m-c-d) := by ring

theorem op_ratio (c d m k : ℕ) (h : c*d*k = m) :
    m ∣ c*d*k ∧ c*d ∣ m := by
  exact ⟨by rw [h], k, h.symm⟩

end B33

#print axioms B33.op_support
#print axioms B33.op_degree
#print axioms B33.op_reverse
#print axioms B33.op_log
#print axioms B33.op_ratio
