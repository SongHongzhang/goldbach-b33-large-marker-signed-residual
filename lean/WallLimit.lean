import Mathlib

namespace B33

theorem wl_disc (x y z : ℂ) :
    let t := x+y+z
    let a := -(x*y+y*z+z*x)
    let b := -x*y*z
    (x-y)^2*(x-z)^2*(y-z)^2 =
    t^2*a^2+4*t^3*b+4*a^3+18*t*a*b-27*b^2 := by
  dsimp
  ring

theorem wl_scaled (p q t : ℝ) (h : t ≠ 0) :
    (t^2*(t*p)^2+4*t^3*(t*q)+4*(t*p)^3+18*t*(t*p)*(t*q)-27*(t*q)^2)/t^4 =
    p^2+4*q+(4*p^3+18*p*q)/t-27*q^2/t^2 := by
  field_simp
  ring

theorem wl_wave (x y : ℂ) :
    (-Complex.I*(x-y))^2+4*(-x*y) = -(x+y)^2 := by
  rw [mul_pow, neg_sq, Complex.I_sq]
  ring

theorem wl_pair (x y z : ℂ) :
    let a := x+Complex.I*y
    let b := x-Complex.I*y
    (a-b)^2*(a-z)^2*(b-z)^2 =
    -4*y^2*((x-z)^2+y^2)^2 := by
  dsimp
  have h : (x+Complex.I*y-z)*(x-Complex.I*y-z) = (x-z)^2+y^2 := by
    linear_combination -y^2 * Complex.I_sq
  rw [mul_assoc, ← mul_pow, h]
  have g : (x+Complex.I*y-(x-Complex.I*y))^2 = -4*y^2 := by
    linear_combination 4*y^2 * Complex.I_sq
  rw [g]

theorem wl_wr (a b c u v r : ℝ) :
    (r-c*u)*a+v*b-(v*b+u*(1-c*a))=r*a-u := by ring

theorem wl_kernel (x : ℝ) :
    Real.cosh x - 1 ≤ x * Real.sinh x := by
  rw [Real.cosh_eq, Real.sinh_eq]
  have h := mul_le_mul_of_nonneg_right (Real.add_one_le_exp (-x)) (Real.exp_pos x).le
  have g := mul_le_mul_of_nonneg_right (Real.add_one_le_exp x) (Real.exp_pos (-x)).le
  rw [← Real.exp_add, neg_add_cancel, Real.exp_zero] at h
  rw [← Real.exp_add, add_neg_cancel, Real.exp_zero] at g
  linarith

theorem wl_short (u v a b : ℝ) (hu : u ≠ 0) (hv : v ≠ 0) (ha : a ≠ 0) (hb : b ≠ 0) :
    (a*u/v)/(u*v^2/a*b) = a^2/(v^3*b) := by
  field_simp

end B33

#print axioms B33.wl_disc
#print axioms B33.wl_scaled
#print axioms B33.wl_wave
#print axioms B33.wl_pair
#print axioms B33.wl_wr
#print axioms B33.wl_kernel
#print axioms B33.wl_short
