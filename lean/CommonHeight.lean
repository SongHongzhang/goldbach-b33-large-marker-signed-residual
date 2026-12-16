import Mathlib

namespace B33

theorem ch_measure (n r : ℝ) (hr : 0 < r) :
    ((n*r)*r)*r/r^3 = n := by field_simp

theorem ch_log (n r y v : ℝ) (hn : 0 < n) (hr : 0 < r) (hy : 0 < y) (hv : 0 < v) :
    Real.log (n*r) + Real.log (y/(r*v)) = Real.log n + Real.log (y/v) := by
  rw [Real.log_mul hn.ne' hr.ne', Real.log_div hy.ne' (mul_pos hr hv).ne',
    Real.log_mul hr.ne' hv.ne', Real.log_div hy.ne' hv.ne']
  ring

theorem ch_center (a n k c z N : ℝ) :
    ((a-1)*n-k)*c-(n+k)*(-c+z/N)=a*n*c-n*z/N-k*(z/N) := by ring

theorem ch_character (u c a b X Z : ℝ) (h : a*c-b*u=1) :
    u*(a*Z+b*X)-a*(u*Z+c*X) = -X := by
  linear_combination -X*h

theorem ch_inversion (a b c u x y : ℝ) (h : a*c-b*u=1) :
    u*((a*x+b)*(u*x+c)+a*u*y^2) =
    a*((u*x+c)^2+(u*y)^2)-(u*x+c) := by
  linear_combination -(u*x+c)*h

theorem ch_height (u c t H x : ℝ) (hu : u ≠ 0) (hx : x = -c/u + H*t) :
    (u*x+c)^2 + (u*H)^2 = (u*H)^2*(1+t^2) := by
  rw [hx]
  field_simp
  ring

theorem ch_modes (u a y T V : ℝ) (hu : u ≠ 0) :
    (V*(a-u*(a/u-T)))^2 + (u*V*y)^2 =
    (u*V)^2*(T^2+y^2) := by
  field_simp
  ring

theorem ch_length (y u v d t : ℝ) (hd : d ≠ 0) (h : d^2 = (u*v)^2*(1+t^2)) :
    (u*(y*d))^2*((t*(v/d^2))^2+(v/d^2)^2) = y^2 := by
  field_simp
  linear_combination -y^2*h

end B33

#print axioms B33.ch_measure
#print axioms B33.ch_log
#print axioms B33.ch_center
#print axioms B33.ch_character
#print axioms B33.ch_inversion
#print axioms B33.ch_height
#print axioms B33.ch_modes
#print axioms B33.ch_length
