import Mathlib

namespace B33

theorem cw_twist {K : Type*} [Field K] (a b x y : K) (hx : x ≠ 0)
    (hy : x+y ≠ 0) :
    a*((x+y)⁻¹^2-x⁻¹^2)+b*x =
      (b*x^3*(x+y)^2-a*y*(2*x+y))/(x^2*(x+y)^2) := by
  field_simp
  ring

theorem cw_pole {K : Type*} [Field K] {a y : K} (ha : a ≠ 0) (hy : y ≠ 0) :
    a*y*(2*0+y) ≠ 0 := by
  simpa using mul_ne_zero (mul_ne_zero ha hy) hy

theorem cw_zero {K : Type*} [Field K] {a y : K} (ha : a ≠ 0) (hy : y ≠ 0) :
    a*y*(2*(-y)+y) ≠ 0 := by
  rw [show 2*(-y)+y = -y by ring]
  exact mul_ne_zero (mul_ne_zero ha hy) (neg_ne_zero.mpr hy)

theorem cw_length {p q b k e h c : ℝ}
    (hp : 3*p ≤ c) (hc : c < 6/7) (hq : q ≤ 2/3)
    (hb : b ≤ 1/16) (hu : 1 ≤ e+q+b+k) (hk : k ≤ p+h) :
    13/48 ≤ p+e+h ∧ 1/21 < b+e+h ∧
    73/112 < q+e+h ∧ 13/48 ≤ k+e := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem cw_range {p r k : ℝ} (hp : 1/4 < p) (hr : 3*p+r ≤ 6/7)
    (hk : p ≤ k) : r < 3/28 ∧ r-k < -1/7 ∧ p/2-k < -1/8 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem cw_square (x y : ℂ) :
    ‖x+y‖^2 ≤ 2*‖x‖^2 + 2*‖y‖^2 := by
  nlinarith [sq_nonneg (‖x‖ - ‖y‖), norm_add_le x y, norm_nonneg (x+y)]

theorem cw_logs {a : ℝ} (ha : 0 < a) :
    let t := a+24
    let j := 4*t
    2*t+1+9-2*j ≤ -a ∧
    2*t+1+9-4*j ≤ -a ∧ 2*t+1+9 ≤ 2*j-a := by
  dsimp
  refine ⟨?_,?_,?_⟩ <;> linarith

end B33
#print axioms B33.cw_twist
#print axioms B33.cw_pole
#print axioms B33.cw_zero
#print axioms B33.cw_length
#print axioms B33.cw_range
#print axioms B33.cw_square
#print axioms B33.cw_logs
