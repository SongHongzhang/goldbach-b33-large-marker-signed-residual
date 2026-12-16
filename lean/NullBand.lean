import Mathlib

namespace B33

theorem nb_null (x y s : ℝ) (hs : s^2=1) :
    y^2-x^2 = -(x+s*y)*(x-s*y) := by
  linear_combination -y^2 * hs

theorem nb_split (r y w d s : ℝ) (hs : s^2=1) (hd : d ≠ 0) :
    r*d+y*w = d*(r+s*y)-s*y*(d-s*w) ∧
    r*w/d+y = w/d*(r+s*y)+y*(d-s*w)/d := by
  constructor
  · linear_combination -(y*w) * hs
  · field_simp
    ring

theorem nb_gap (w d y : ℝ) (h : d^2=1+y^2+w^2) :
    (d-|w|)*(d+|w|)=1+y^2 := by
  rw [mul_comm, ← sq_sub_sq, sq_abs, h]
  ring

theorem nb_signs (u v a b d w s t r q : ℝ) (hd : d^2=1+w^2)
    (hs : s^2=1) (ht : t^2=1) :
    d^2*(s*u*w+t*r*v+b)^2 - (s*u*d^2+b*w+q*a)^2 =
    d^2*((r*v)^2-u^2-2*s*q*a*u+2*t*r*b*v+2*s*t*r*u*v*w)+b^2-(q*a)^2-2*q*a*b*w := by
  rw [hd]
  ring_nf
  simp only [hs,ht]
  ring

theorem nb_product (r q x y u v a b : ℝ) :
    (u*x)*(r*v*y)*(q*a)*(b*x)=r*q*((u*x)*(v*y)*a*(b*x)) := by ring

theorem nb_norm (r t : ℝ) (h : 0 < r) (m : ℕ) :
    (t/r)^m*r^m=t^m := by
  rw [← mul_pow, div_mul_cancel₀ _ h.ne']

theorem nb_cost :
    (16.311:ℚ)-10.3 < 10.4 ∧ (16.311:ℚ)+10.4 < 27 ∧
    (27:ℚ)-(16.311+10.4) > 0.28 ∧
    (27:ℚ)-(10.4-17/2) = 25.1 ∧
    (176:ℚ)-175.93 = 0.07 := by norm_num

end B33

#print axioms B33.nb_null
#print axioms B33.nb_split
#print axioms B33.nb_gap
#print axioms B33.nb_signs
#print axioms B33.nb_product
#print axioms B33.nb_norm
#print axioms B33.nb_cost
