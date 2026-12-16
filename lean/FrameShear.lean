import Mathlib

namespace B33

theorem frsh_det (s t x y j : ℤ) :
    s*(t+j*y)-(s+j*x)*t = j*(s*y-t*x) := by ring

theorem frsh_lock (a c t z h k D u p : ℤ)
    (ha : u*h-p*t=a*D) (hc : u*k-p*z=c*D) :
    (a*z-c*t)*D=u*(h*z-k*t) := by
  linear_combination -z*ha+t*hc

theorem frsh_preserve (a b s t v z k : ℤ) :
    a*(s+k*t)+(b-k*a)*t = a*s+b*t ∧
    a*(v+k*z)+(b-k*a)*z = a*v+b*z ∧
    (s+k*t)*z-(v+k*z)*t = s*z-v*t := by
  constructor
  · ring
  constructor <;> ring

theorem frsh_phase (s t v z k x y : ℝ) :
    x*((s+k*t)-(v+k*z))+y*(t-z) =
      x*(s-v)+y*(t-z)+k*x*(t-z) := by ring

theorem frsh_kernel {F : Type*} [Field F] (a p t D : F)
    (ht : t ≠ 0) (hd : D ≠ 0) (h : -p*t=a*D) :
    a/t = -p/D := by
  exact (div_eq_div_iff ht hd).mpr h.symm

theorem frsh_budget (j N U V E : ℝ) :
    U*V*(j*N*E)*(j*N) = U*V*j^2*N^2*E := by ring

theorem frsh_central :
    (11+5.3-5.14 : ℚ) = 11.16 ∧
    (2*11+5.3 : ℚ) = 27.3 ∧
    (2*2.56 : ℚ) < 5.14 := by norm_num

end B33

#print axioms B33.frsh_det
#print axioms B33.frsh_lock
#print axioms B33.frsh_preserve
#print axioms B33.frsh_phase
#print axioms B33.frsh_kernel
#print axioms B33.frsh_budget
#print axioms B33.frsh_central
