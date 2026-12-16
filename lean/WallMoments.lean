import Mathlib

namespace B33

theorem wm_shift (R z Y : ℝ) (hR : 0 < R) :
    (1+R*z)^2*Y=(z+1/R)^2*(R^2*Y) := by
  field_simp
  ring

theorem wm_p (x y u v t : ℂ) (ht : t ≠ 0) :
    (u+v-x^2+x*y-y^2-Complex.I*t*(x-y))/t =
    -Complex.I*(x-y)+(u+v-x^2+x*y-y^2)/t := by
  field_simp
  ring

theorem wm_q (x y u v t : ℂ) (ht : t ≠ 0) :
    (u*y-v*x+x*y*(y-x)-Complex.I*t*x*y)/(Complex.I*t) =
    -x*y+(u*y-v*x+x*y*(y-x))/(Complex.I*t) := by
  field_simp
  ring

theorem wm_symbol (x y : ℂ) :
    -Complex.I*(Complex.I*x-Complex.I*y) = x-y ∧
    -(Complex.I*x)*(Complex.I*y) = x*y := by
  constructor
  · linear_combination (y-x) * Complex.I_sq
  · linear_combination -(x*y) * Complex.I_sq

theorem wm_disc (x y : ℝ) :
    (x-y)^2+4*(x*y)=(x+y)^2 ∧ (x-y)+(-x)+y=0 := by
  constructor <;> ring

theorem wm_order (p q a b e : ℂ) :
    (p+e*a)*(q+e*b)=p*q+e*(a*q+p*b)+e^2*(a*b) := by ring

theorem wm_transfer :
    2*(6.2:ℚ)>11.28 ∧ (27:ℚ)-2*10.4>5.1 ∧
    176+74.0002-(74.6997:ℚ)-2*84.9999-0.21-6.2 < -1.1 := by norm_num

end B33

#print axioms B33.wm_shift
#print axioms B33.wm_p
#print axioms B33.wm_q
#print axioms B33.wm_symbol
#print axioms B33.wm_disc
#print axioms B33.wm_order
#print axioms B33.wm_transfer
