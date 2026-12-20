import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Basic.Complex.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bcleanwalk_step {A : Type*} [Ring A] (X Y : A) (n : ℕ) :
    X^(n+1)-Y^(n+1) = (X-Y)*X^n+Y*(X^n-Y^n) := by
  rw [pow_succ' X, pow_succ' Y, sub_mul, mul_sub]
  simp [sub_eq_add_neg, add_assoc, add_left_comm]

theorem bcleanwalk_trace (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (a b : ℕ) :
    x^a*y^b ≤ x^(a+b)+y^(a+b) := by
  rw [pow_add, pow_add]
  rcases le_total x y with h|h
  · exact (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ hx h a) (pow_nonneg hy b)).trans
      (le_add_of_nonneg_left (mul_nonneg (pow_nonneg hx a) (pow_nonneg hx b)))
  · exact (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hy h b) (pow_nonneg hx a)).trans
      (le_add_of_nonneg_right (mul_nonneg (pow_nonneg hy a) (pow_nonneg hy b)))

theorem bcleanwalk_eighth (m₂ m₄ m₆ m₈ v : ℝ) (hv : 0 ≤ v)
    (h₁ : m₄ ≤ 6*v*m₂) (h₂ : m₆ ≤ 10*v*m₄)
    (h₃ : m₈ ≤ 14*v*m₆) :
    m₈ ≤ 840*v^3*m₂ := by
  have h₄ : m₆ ≤ 60*v^2*m₂ := by nlinarith [mul_le_mul_of_nonneg_left h₁ hv]
  nlinarith [mul_le_mul_of_nonneg_left h₄ hv]

theorem bcleanwalk_scale (m k : ℝ) (hk : 0 < k) :
    (m/k)^3*(m/k*m) = m^5/k^4 := by field_simp

theorem bcleanwalk_center :
    5*27.1-4*40=(-24.5:ℝ) ∧ 4*27.1-3*40=(-11.6:ℝ) := by norm_num

end B33

#print axioms B33.bcleanwalk_step
#print axioms B33.bcleanwalk_trace
#print axioms B33.bcleanwalk_eighth
#print axioms B33.bcleanwalk_scale
#print axioms B33.bcleanwalk_center
