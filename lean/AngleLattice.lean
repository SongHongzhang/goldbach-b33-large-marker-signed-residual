import Mathlib

namespace B33

theorem aglt_area (j q L a b c d x : ℝ) (hq : q ≠ 0)
    (h : a*d-b*c = 1) :
    (j*a/q)*(L*(b*x-d)/q) - (j*b/q)*(L*(a*x-c)/q) = -(j*L/q^2) := by
  field_simp
  linear_combination -j*L*h

theorem aglt_class (a b c d r u h : ℤ) (e : a*d-b*c=1) :
    a*((d+r*b)*u-b*h)+b*(a*h-(c+r*a)*u) = u ∧
    c*((d+r*b)*u-b*h)+d*(a*h-(c+r*a)*u) = h-r*u := by
  constructor
  · linear_combination u*e
  · linear_combination (h-r*u)*e

theorem aglt_lift (a b c d r s t : ℤ) (e : a*d-b*c=1) :
    (d+r*b)*(a*s+b*t)-b*(c*s+d*t+r*(a*s+b*t)) = s ∧
    a*(c*s+d*t+r*(a*s+b*t))-(c+r*a)*(a*s+b*t) = t := by
  constructor
  · linear_combination s*e
  · linear_combination t*e

theorem aglt_angle (a b c d r x s t : ℝ) :
    (a*s+b*t)*(x+r)-(c*s+d*t+r*(a*s+b*t)) =
      (a*x-c)*s+(b*x-d)*t := by ring

theorem aglt_cost (j Q L : ℝ) (hj : j ≠ 0) (hq : Q ≠ 0) (hl : L ≠ 0) :
    j*L^2/Q*(Q^2/(j*L))^2=Q^3/j := by field_simp

theorem aglt_tail (A z : ℝ) (hz : z ≠ 0) :
    A*z^2*(A^2+1/z^2)=A^3*z^2+A := by
  field_simp

theorem aglt_power :
    (2*84.9999 - 11.0001 - 41.7 - 112.0003 : ℚ) > 5.299 ∧
    (5.299/2 - 2.56 : ℚ) > 0.089 ∧
    (2*2.56 : ℚ) > 5.11 ∧
    (2*85.0001 - 10.9999 - 41.7 - 111.9997 : ℚ) < 5.301 := by norm_num

end B33

#print axioms B33.aglt_area
#print axioms B33.aglt_class
#print axioms B33.aglt_lift
#print axioms B33.aglt_angle
#print axioms B33.aglt_cost
#print axioms B33.aglt_tail
#print axioms B33.aglt_power
