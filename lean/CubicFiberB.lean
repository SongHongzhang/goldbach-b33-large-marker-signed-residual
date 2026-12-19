import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace B33

theorem bcubfib_poly {R : Type*} [CommRing R] (a b c d : R) :
    (a+b+c+d)^2-4*(a*b+a*c+b*c+(a+b+c)*d) =
    d^2-2*(a+b+c)*d+((a+b+c)^2-4*(a*b+a*c+b*c)) := by ring

theorem bcubfib_factor (m r t s u : ℤ) :
    t^3*(1-2*s*m*r^2+u*m^2*r^4)-r^3*(1-2*s*m*t^2+u*m^2*t^4) =
    (r-t)*(u*m^2*(r*t)^3+2*s*m*(r*t)^2-(r^2+r*t+t^2)) := by ring

theorem bcubfib_bezout (r t u v : ℤ) (h : r*u+t*v=1) :
    (r*u^3+t*v^3)*(r^2+r*t+t^2)+
      r*t*(3*r*u^2*v+3*t*v^2*u-(r+t)*(u^3+v^3))=1 := by
  calc
    _ = (r*u+t*v)^3 := by ring
    _ = 1 := by rw [h, one_pow]

theorem bcubfib_divide (a b z x y k : ℤ) (h : x*a+y*b=1)
    (e : z*a=b^2*k) : b^2 ∣ z := by
  refine ⟨x*(1+y*b)*k+z*y^2, ?_⟩
  calc
    z = z*((x*a+y*b)*(1+y*b)-y*b) := by rw [h]; ring
    _ = x*(1+y*b)*(z*a)+z*y^2*b^2 := by ring
    _ = _ := by rw [e]; ring

theorem bcubfib_pos (r t : ℤ) (h : 0 < r) : 0 < r^2+r*t+t^2 := by
  nlinarith [sq_nonneg (r+2*t)]

end B33

#print axioms B33.bcubfib_poly
#print axioms B33.bcubfib_factor
#print axioms B33.bcubfib_bezout
#print axioms B33.bcubfib_divide
#print axioms B33.bcubfib_pos
