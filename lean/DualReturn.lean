import Mathlib

namespace B33

theorem dr_first (u p M n d R T : ℝ)
    (hu : u ≠ 0) (hp : p ≠ 0) (hM : M ≠ 0) (hn : n ≠ 0)
    (hd : d ≠ 0) (hR : R ≠ 0) (hT : T ≠ 0) :
    u*p/(d*(M*u^3*T/(n*R))) = R/T*(n*p/(M*d*u^2)) := by
  field_simp

theorem dr_radius (y r t b x : ℂ) :
    2*x*(y+r-t)-2*x*(r-t+b) = 2*x*(y-b) ∧
    2*x*(y+r-t)+2*x*(r-t+b) = 2*x*(y+b+2*r-2*t) := by
  constructor <;> ring

theorem dr_sign (a b c d e f : ℂ) :
    (a+e*b)*(c+f*d) = a*c + e*b*c + f*a*d+e*f*b*d := by ring

theorem dr_one (x t z : ℂ) (h : 1-2*x ≠ 0) :
    -(1-2*x)*(z/((1-2*x)*(1-x-t))) = -z/(1-x-t) := by
  rw [div_mul_eq_div_div]
  rw [neg_mul, ← mul_div_assoc, mul_div_cancel₀ _ h, neg_div]

theorem dr_both (x t : ℂ) :
    (1-x-t)*(1-x+t) = (1-x)^2-t^2 := by ring

theorem dr_abel (s : ℂ) (h : s+1 ≠ 0) :
    2-s/(s+1) = (2+s)/(1+s) := by
  rw [add_comm 1 s]
  field_simp
  ring

theorem dr_limit (x : ℂ) : (2+(-2*x))*(1-2*x) = (1+(-2*x))*(2-2*x) := by ring

end B33

#print axioms B33.dr_first
#print axioms B33.dr_radius
#print axioms B33.dr_sign
#print axioms B33.dr_one
#print axioms B33.dr_both
#print axioms B33.dr_abel
#print axioms B33.dr_limit
