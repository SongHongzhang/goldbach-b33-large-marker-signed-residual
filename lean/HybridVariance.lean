import Mathlib

namespace B33

theorem bhyvz_product (r u v a b c l : ℝ)
    (hu : u ≠ 0) (hv : v ≠ 0) (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0)
    (hl : l^3 = a*b*c) :
    let x := l*r*u/a
    let y := l*r*v/b
    let z := l*r/(c*u*v)
    x*y*z = r^3 ∧ a*x+b*y+c*z = l*r*(u+v+1/(u*v)) := by
  dsimp
  constructor
  · field_simp
    grind
  · field_simp

theorem bhyvz_hessian (u v a b : ℝ) (hu : 0 < u) (hv : 0 < v) :
    0 ≤ 2*a^2/(u^3*v)+2*a*b/(u^2*v^2)+2*b^2/(u*v^3) ∧
    2*a^2/(u^3*v)+2*a*b/(u^2*v^2)+2*b^2/(u*v^3) =
    ((a*v+b*u)^2+(a*v)^2+(b*u)^2)/(u^3*v^3) := by
  have h : 2*a^2/(u^3*v)+2*a*b/(u^2*v^2)+2*b^2/(u*v^3) =
      ((a*v+b*u)^2+(a*v)^2+(b*u)^2)/(u^3*v^3) := by
    field_simp
    ring
  exact ⟨h.symm ▸ (by positivity : 0 ≤ ((a*v+b*u)^2+(a*v)^2+(b*u)^2)/(u^3*v^3)), h⟩

theorem bhyvz_spacing (l m Z P f : ℝ) (hl : 0 ≤ l) (hm : l ≤ m) (hz : m ≤ Z)
    (hf : 0 < f) (h : P/f^2 ≤ m^3-l^3) :
    P ≤ 3*Z^2*(m-l)*f^2 := by
  have h1 : m^2+m*l+l^2 ≤ 3*Z^2 := by nlinarith
  have h2 : m^3-l^3 ≤ 3*Z^2*(m-l) := by
    nlinarith [mul_le_mul_of_nonneg_right h1 (sub_nonneg.mpr hm)]
  exact (div_le_iff₀ (by positivity : 0 < f^2)).mp (h.trans h2)

theorem bhyvz_cost (f P Z : ℝ) (hf : f ≠ 0) (hp : P ≠ 0) (hz : Z ≠ 0) :
    P^2/f^3*f*(Z^3*f^3/P)/Z^2*(1+Z^2*f^2/P) = f*Z*(P+Z^2*f^2) := by
  field_simp

theorem bhyvz_window (d z t : ℚ) (hd : 0 ≤ d) (ht : 111.9999 ≤ t)
    (ha : d+z ≤ 58.69) (hb : 4*d+3*z ≤ 218.95) :
    d+z+53.3 < t ∧ 4*d+3*z-t < 106.96 ∧
    d+1.5*z-t < -23.96 ∧ d+z-47.99999-23.96 < -13 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem bhyvz_dirichlet (d : ℚ) (hd : d ≤ 50.95) :
    2*d+(56-d) ≤ 106.96 ∧ 4*d+3*(56-d) ≤ 218.95 ∧ d+(56-d) ≤ 58.69 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bhyvz_product
#print axioms B33.bhyvz_hessian
#print axioms B33.bhyvz_spacing
#print axioms B33.bhyvz_cost
#print axioms B33.bhyvz_window
#print axioms B33.bhyvz_dirichlet
