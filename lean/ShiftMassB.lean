import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bshiftmass_translate {ι : Type*} [Fintype ι] (e : Equiv.Perm ι) (f : ι → ℝ) :
    (∑ i, f i * f (e i)) ≤ ∑ i, (f i)^2 := by
  have h : ∑ i, 2*(f i*f (e i)) ≤ ∑ i, ((f i)^2 + (f (e i))^2) := by
    refine sum_le_sum fun i _ => ?_
    nlinarith [sq_nonneg (f i - f (e i))]
  have k : (∑ i, (f (e i))^2) = ∑ i, (f i)^2 := Equiv.sum_comp e (fun i => (f i)^2)
  rw [← mul_sum, sum_add_distrib, k] at h
  linarith

theorem bshiftmass_factor (x r h z l : ℤ)
    (e : (x-r)*l*z=(x-z)*h*r) : z ∣ x*h*r := by
  refine ⟨(x-r)*l+h*r, ?_⟩
  linarith

theorem bshiftmass_unique (x r z l j : ℤ)
    (hx : x ≠ r) (hz : z ≠ 0)
    (e : (x-r)*l*z = (x-r)*j*z) : l=j :=
  mul_left_cancel₀ (sub_ne_zero.mpr hx) (mul_right_cancel₀ hz e)

theorem bshiftmass_budget (H K Q : ℝ) (hh : 0 < H) (hk : 0 < K)
    (h : Q ≤ H*K) : Q*(H*K^2) ≤ H^2*K^3 := by
  calc
    _ ≤ H*K*(H*K^2) := mul_le_mul_of_nonneg_right h (by positivity)
    _ = _ := by ring

theorem bshiftmass_center :
    (2*51+3*40:ℝ)=222 ∧ (85+51+2*40:ℝ)=216 ∧
    (2*51+3*40-85:ℝ)=137 ∧ (193/12:ℝ)>16 := by norm_num

end B33

#print axioms B33.bshiftmass_translate
#print axioms B33.bshiftmass_factor
#print axioms B33.bshiftmass_unique
#print axioms B33.bshiftmass_budget
#print axioms B33.bshiftmass_center
