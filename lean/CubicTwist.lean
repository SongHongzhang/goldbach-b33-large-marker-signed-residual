import Mathlib

namespace B33

theorem ct_split (q a b e : ℂ) (hq : q ≠ 1) :
    (q*(a+e*b)-1-e)/2 =
    q*((q-1)*(a+e*b)-(1+e))/(2*(q-1)) + (1+e)/(2*(q-1)) := by
  have h : q-1 ≠ 0 := sub_ne_zero.mpr hq
  field_simp
  ring

theorem ct_nonunit (e : ℂ) : (-1-e)/2 = -(1+e)/2 := by ring

theorem ct_parity (h e : ℂ) (he : e^2 = 1) :
    (1+e*h)*(h-e) = e*(h^2-1) := by
  linear_combination -h * he

theorem ct_induce (a b c y z : ℂ) (h : a+b+c = 0) :
    (-c)*(y+z)-b*y = a*y-c*z := by linear_combination -y * h

theorem ct_roots (s x t : ℂ) :
    (s-x-t/3)-(-t/3-x) = s ∧ (s-x-t/3)-(-t/3+x) = s-2*x ∧
    (s-x-t/3)-2*t/3 = s-x-t := by
  refine ⟨?_, ?_, ?_⟩ <;> ring

theorem ct_phase (s x t m u : ℂ) :
    (1/2-(s-x-t/3))*(m+3*u)-t*u =
    (1/2-s+x)*(m+3*u)+t*m/3 := by ring

end B33

#print axioms B33.ct_split
#print axioms B33.ct_nonunit
#print axioms B33.ct_parity
#print axioms B33.ct_induce
#print axioms B33.ct_roots
#print axioms B33.ct_phase
