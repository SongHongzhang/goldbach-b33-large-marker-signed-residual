import Mathlib

namespace B33

theorem bdstwd_two (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    4*a*b^3 ≤ a^4+3*b^4 := by
  have h : 0 ≤ (a-b)^2*(a^2+2*a*b+3*b^2) := by positivity
  linarith

theorem bdstwd_middle (a b : ℝ) : 2*a^2*b^2 ≤ a^4+b^4 := by
  nlinarith [sq_nonneg (a^2-b^2)]

theorem bdstwd_gauss (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (h : a^3 ≤ 5*b*a^2) : a^3 ≤ 125*b^3 := by
  by_cases h0 : a = 0
  · rw [h0, zero_pow (by decide : (3:ℕ) ≠ 0)]; positivity
  have hl : a ≤ 5*b := by
    apply le_of_mul_le_mul_right _ (sq_pos_of_ne_zero h0)
    linarith
  calc
    a^3 ≤ (5*b)^3 := by gcongr
    _ = _ := by ring

theorem bdstwd_sign {α : Type*} [DecidableEq α] (x y z : α) :
    (if x=z then (1:ℕ) else 0)*(if y=z then 1 else 0) =
    if x=z ∧ y=z then 1 else 0 := by
  split_ifs <;> simp_all

theorem bdstwd_cost (x z w c : ℝ) (hx : 0 ≤ x) (hc : 0 ≤ c)
    (hz : 0 ≤ z) (h : |x^6-w^6| ≤ c*z^2*(x+z)^4)
    (hbig : z ≤ x) (hsmall : 32*c*z^2 ≤ x^2) :
    x^6 ≤ 2*w^6 ∧ w^6 ≤ 2*x^6 := by
  have h1 : (x+z)^4 ≤ (2*x)^4 := by gcongr; linarith
  have h2 : c*z^2*(x+z)^4 ≤ x^6/2 := by
    linarith [mul_le_mul_of_nonneg_left h1 (show 0 ≤ c*z^2 by positivity),
      mul_le_mul_of_nonneg_right hsmall (show 0 ≤ x^4 by positivity)]
  rw [abs_le] at h
  constructor <;> linarith [show 0 ≤ x^6 by positivity]

end B33

#print axioms B33.bdstwd_two
#print axioms B33.bdstwd_middle
#print axioms B33.bdstwd_gauss
#print axioms B33.bdstwd_sign
#print axioms B33.bdstwd_cost
