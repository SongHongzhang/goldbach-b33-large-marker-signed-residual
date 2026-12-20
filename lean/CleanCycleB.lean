import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bcleancycle_couple (q r x y : ℝ) (hq : 0 ≤ q)
    (hx : x ≤ q) (hy : y ≤ r) (hy0 : 0 ≤ y) :
    x*y ≤ q*r := by
  have := mul_le_mul hx hy hy0 hq
  exact this

theorem bcleancycle_budget (x y z : ℝ) (hx : 0 ≤ x)
    (h : x ≤ y+z) : x^2 ≤ 2*y^2+2*z^2 := by
  have h1 : x^2 ≤ (y+z)^2 := by gcongr
  nlinarith [sq_nonneg (y-z)]

theorem bcleancycle_stack (m : ℕ) (h : 2 ≤ m) (y : ℝ)
    (hy : 0 ≤ y) (hy1 : y ≤ 1) :
    2*(m-1)+2=2*m ∧ y^(m-1) ≤ y := by
  refine ⟨by omega, ?_⟩
  simpa using pow_le_pow_of_le_one hy hy1 (show 1 ≤ m-1 by omega)

theorem bcleancycle_ratio (u v : ℝ) (m : ℕ) (hu : 0 < u) (hv : 0 ≤ v)
    (hc : v ≤ u) :
    v*(u+v)^(m-1) ≤ v*(2*u)^(m-1) := by gcongr; linarith

theorem bcleancycle_local (z h j : ℝ) (m : ℕ) (hm : 0 < m) :
    (j*z)*(z^2)^(m-1)*h = j*z^(2*m-1)*h := by
  rw [← pow_mul, mul_assoc j z, ← pow_succ', show 2*(m-1)+1=2*m-1 by omega]

theorem bcleancycle_threshold (u y c d : ℝ) (m : ℕ) (hu : 0 < u)
    (hh : 2*c*d < u)
    (h : u^(2*m+2) ≤ y+c*d*u^(2*m+1)) :
    u^(2*m+2) ≤ 2*y := by
  have h1 := mul_lt_mul_of_pos_right hh (pow_pos hu (2*m+1))
  rw [show 2*m+2 = 2*m+1+1 by omega, pow_succ u (2*m+1)] at h ⊢
  linarith

theorem bcleancycle_center :
    40+(-12.9)=(27.1:ℝ) ∧ 27.1/128=(0.21171875:ℝ) := by norm_num

end B33

#print axioms B33.bcleancycle_couple
#print axioms B33.bcleancycle_budget
#print axioms B33.bcleancycle_stack
#print axioms B33.bcleancycle_ratio
#print axioms B33.bcleancycle_local
#print axioms B33.bcleancycle_threshold
#print axioms B33.bcleancycle_center
