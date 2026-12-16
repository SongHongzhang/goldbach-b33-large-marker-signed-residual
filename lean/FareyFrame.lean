import Mathlib

namespace B33

theorem fry_coords (a b c d u h : ℤ) (e : b*c-a*d=1) :
    c*(b*u-d*h)+d*(c*h-a*u)=u ∧ a*(b*u-d*h)+b*(c*h-a*u)=h := by
  constructor
  · linear_combination u*e
  · linear_combination h*e

theorem fry_inverse (a b c d s t : ℤ) (e : b*c-a*d=1) :
    b*(c*s+d*t)-d*(a*s+b*t)=s ∧ c*(a*s+b*t)-a*(c*s+d*t)=t := by
  constructor
  · linear_combination s*e
  · linear_combination t*e

theorem fry_det (a b c d s t v w : ℤ) (e : b*c-a*d=1) :
    (a*s+b*t)*(c*v+d*w)-(a*v+b*w)*(c*s+d*t) = t*v-w*s := by
  linear_combination (t*v-w*s)*e

theorem fry_divisor (a c h k u j v : ℤ) :
    j*v*(c*h-a*u)-c*(h*(u+j*v)-k*u)=u*(c*(k-h)-a*j*v) := by ring

theorem fry_angle (a b c d s t x : ℝ) (e : b*c-a*d=1) :
    ((1-x)*a*d+x*b*c)*(c*s+d*t)-c*d*(a*s+b*t) =
      x*c*s-(1-x)*d*t := by
  linear_combination (x*c*s-(1-x)*d*t)*e

theorem fry_area (q j c : ℝ) (hq : q ≠ 0) (hj : j ≠ 0) (hc : c ≠ 0) :
    c*(q/c)*(q/j)*(q^2/c^2)*(c^2/q) = q^3/j := by
  field_simp

theorem fry_budget :
    (2*84.9999 - 112.0003 - 41.7 - 11.0001 : ℚ) > 5.29 ∧
    (112.0003 - 84.9999 - 2*10.9999 : ℚ) < 5.001 ∧
    ((112.0003+41.7)/2-84.9999 : ℚ) < -8.14 ∧
    (85.0001-(111.9997+41.7)/2+5.18 : ℚ) < 13.34 := by norm_num

end B33

#print axioms B33.fry_coords
#print axioms B33.fry_inverse
#print axioms B33.fry_det
#print axioms B33.fry_divisor
#print axioms B33.fry_angle
#print axioms B33.fry_area
#print axioms B33.fry_budget
