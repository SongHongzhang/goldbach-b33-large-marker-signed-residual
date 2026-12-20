import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bmovingbands_ratio (u v w x y : ℤ)
    (h : (v-u)*x=v*w) (k : (v-u)*y=v*w) (hne : v-u ≠ 0) :
    x=y := by
  exact mul_left_cancel₀ hne (h.trans k.symm)

theorem bmovingbands_injective (u v w t : ℝ) (hu : u ≠ 0)
    (h : (v-u)*t=v) (k : (w-u)*t=w) : v=w := by
  have hn : t-1 ≠ 0 := by
    intro he
    have ht : t=1 := by linarith
    rw [ht,mul_one] at h
    exact hu (by linarith)
  apply mul_right_cancel₀ hn
  linarith

theorem bmovingbands_balance (R P K : ℝ) (hp : R^2=P) (hr : 0 < R) :
    R*K+P*(K/R)=2*R*K := by
  rw [← hp]
  field_simp
  ring

theorem bmovingbands_list (f k e p : ℝ) (hp : 0 < p) (he : 0 < e)
    (h : f*k*e^3 ≤ p) : f*k*e^2/p ≤ 1/e := by
  rw [div_le_div_iff₀ hp he]
  linarith

theorem bmovingbands_margin (x k m y p : ℝ)
    (hx : 84.99 ≤ x) (_hk : k ≤ 40.02) (he : m-k ≤ -12.8)
    (hm : m ≤ 27.13) (hy : 17 ≤ y) (hp : 10 ≤ p) :
    k+3*(m-k) < p/2 ∧ 2*m-(x+y)/2 < p/2 := by
  constructor <;> linarith

theorem bmovingbands_center :
    (40-2*12.9:ℝ)=14.2 ∧ (20.1-4:ℝ)>14.2 ∧
    (40-2*12.9-20.1/2:ℝ)=4.15 := by norm_num

end B33

#print axioms B33.bmovingbands_ratio
#print axioms B33.bmovingbands_injective
#print axioms B33.bmovingbands_balance
#print axioms B33.bmovingbands_list
#print axioms B33.bmovingbands_margin
#print axioms B33.bmovingbands_center
