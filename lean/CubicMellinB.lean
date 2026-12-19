import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

namespace B33

variable {R : Type*} [CommRing R]

theorem bcubmel_shift (s t : R) :
    s*((s-1)^2-(s-1)^2*t)=s*(s-1)^2*(1-t) := by ring

theorem bcubmel_ratio (t y z : R) (h : z*(1-y)=1-t*y) :
    (z-t)*y=z-1 := by
  linear_combination -h

theorem bcubmel_quadratic (q e : R) :
    (-e)*(-1)+(q-1)*e=q*e := by ring

theorem bcubmel_parseval (q d r : R) :
    q^2*((q-1)*d-1-r)+1+q*r =
    (q-1)*(q^2*d-(q+1)-q*r) := by ring

theorem bcubmel_four (w z u : R) (h : w^2*z=u) :
    w*w*z=u := by rw [← pow_two, h]

end B33

#print axioms B33.bcubmel_shift
#print axioms B33.bcubmel_ratio
#print axioms B33.bcubmel_quadratic
#print axioms B33.bcubmel_parseval
#print axioms B33.bcubmel_four
