import Mathlib

namespace B33

theorem rdy_jac : ((-1/3:ℝ)*(-1)-1*(-1/3)) = 2/3 := by norm_num

theorem rdy_chamber (p y t a b c : ℝ) (hp : p ≠ 0) :
    6 * (2/3) * (2*y*a*((t+y)*b)*((t-y)*c))/(192*p^5) =
      y*(t^2-y^2)*a*b*c/(24*p^5) := by
  field_simp
  ring

theorem rdy_period (M l : ℝ) (hM : M ≠ 0) (hl : l ≠ 0) :
    M / l^2 * (1/M) * l^2 = 1 := by field_simp

theorem rdy_reflection (p w s x a b c : ℂ) (hp : p ≠ 0)
    (hw : w ≠ 0) (hc : c ≠ 0) (hr : x*s*a*b = -p) :
    12*p^2/(24*p^5)*(-x*s)*b^2*2*s *
      (c*(-x*b)/w) * (4*p*a^2/c^2) = 4*b/(w*c) := by
  have e : (x*s*a*b)^2 = p^2 := by rw [hr, neg_sq]
  field_simp
  linear_combination 24*b*e

theorem rdy_recover (p w b c : ℂ) (hp : p ≠ 0) (hc : c ≠ 0) (e : w^2 = p) :
    4*b/(w*c)/4 = (w*b/c)/p := by
  have hw : w ≠ 0 := by intro h; apply hp; rw [← e, h]; norm_num
  field_simp
  grind

theorem rdy_mass (u p M d a b : ℝ) (hu : u ≠ 0) (hp : p ≠ 0)
    (hM : M ≠ 0) (hd : d ≠ 0) :
    4 / (u*p*M*d) * (a/(4*M*d)+b) =
      a / ((M*d)^2*u*p) + 4*b/(u*p*M*d) := by
  field_simp

end B33

#print axioms B33.rdy_jac
#print axioms B33.rdy_chamber
#print axioms B33.rdy_period
#print axioms B33.rdy_reflection
#print axioms B33.rdy_recover
#print axioms B33.rdy_mass
