import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

namespace B33

open Finset

theorem bblockpair_mixed (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) (k l : ℕ)
    (h : k+l=6) : x^(k+1)*y^(l+1) ≤ x^7*y + x*y^7 := by
  rw [pow_succ, pow_succ]
  rcases le_total x y with hxy|hyx
  · calc
      _ ≤ y^k*x*(y^l*y) := by gcongr
      _ = x*y^7 := by rw [show (7:ℕ)=k+l+1 by omega,pow_succ,pow_add]; ring
      _ ≤ _ := le_add_of_nonneg_left (by positivity)
  · calc
      _ ≤ x^k*x*(x^l*y) := by gcongr
      _ = x^7*y := by rw [show (7:ℕ)=k+l+1 by omega,pow_succ,pow_add]; ring
      _ ≤ _ := le_add_of_nonneg_right (by positivity)

theorem bblockpair_row {ι : Type*} (s : Finset ι) (x c : ι → ℝ) (z C : ℝ)
    (hz : 0 ≤ z) (hs : ∑ j ∈ s, c j * x j ≤ C) :
    ∑ j ∈ s, c j * (z^7*x j) ≤ C*z^7 := by
  calc
    _ = (∑ j ∈ s, c j*x j)*z^7 := by
      rw [sum_mul]
      exact sum_congr rfl fun _ _ => by ring
    _ ≤ _ := mul_le_mul_of_nonneg_right hs (pow_nonneg hz 7)

theorem bblockpair_step (p q : ℝ) :
    (p+2*q)/3 + 2*((p-q)/3) = p ∧ 2*((p-q)/3) = (2*p+2*(-q))/3 ∧
      (p+2*q)/3+(p-q)/3 = (2*p-(-q))/3 := by
  refine ⟨?_,?_,?_⟩ <;> ring

theorem bblockpair_counts :
    let d := fun k : ℕ => ((2:ℝ)^k+2*(-1)^k)/3
    2^8 + (2:ℝ)*(-1)^8 = 258 ∧ 3*d 2*d 6=132 ∧ 3*d 3*d 5=60 ∧
      3*d 4*d 4=108 := by norm_num

theorem bblockpair_center :
    14.1+13+4=(31.1:ℝ) ∧ -40-4=(-44:ℝ) ∧ 31.1-44=(-12.9:ℝ) ∧
      14.1+13=(27.1:ℝ) := by norm_num

end B33

#print axioms B33.bblockpair_mixed
#print axioms B33.bblockpair_row
#print axioms B33.bblockpair_step
#print axioms B33.bblockpair_counts
#print axioms B33.bblockpair_center
