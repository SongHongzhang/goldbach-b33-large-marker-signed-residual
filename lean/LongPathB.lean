import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem blongpath_open_cost {ι : Type*} (s : Finset ι) (u t : ι → ℝ) (C L y : ℝ)
    (hc : 0 ≤ C) (hu : ∀ i ∈ s, (u i)^2 ≤ C*t i)
    (ht : ∑ i ∈ s, t i ≤ L*y^2) :
    ∑ i ∈ s, (u i)^2 ≤ (C*L)*y^2 := by
  rw [mul_assoc]
  exact (sum_le_sum hu).trans (by rw [← mul_sum]; exact mul_le_mul_of_nonneg_left ht hc)

theorem blongpath_close_cost {ι : Type*} (s : Finset ι) (u v : ι → ℝ) (C L z : ℝ)
    (hu : ∑ i ∈ s, (u i)^2 ≤ C*L)
    (hv : ∑ i ∈ s, (v i)^2 ≤ z^2) :
    (∑ i ∈ s, u i * v i)^2 ≤ (C*L)*z^2 := by
  apply (sum_mul_sq_le_sq_mul_sq s u v).trans
  exact mul_le_mul hu hv (sum_nonneg fun i _ => sq_nonneg _) ((sum_nonneg fun i _ => sq_nonneg _).trans hu)

theorem blongpath_interior {ι : Type*} (s : Finset ι) (u v : ι → ℝ) (C : ℝ)
    (h : ∀ i ∈ s, (u i)^2 ≤ C^2*(v i)^2) :
    ∑ i ∈ s, (u i)^2 ≤ C^2*∑ i ∈ s, (v i)^2 := by
  rw [mul_sum]
  exact sum_le_sum h

theorem blongpath_power (C L : ℝ) (p r j : ℕ) :
    L^p * (C*L)^r * C^j = C^(r+j)*L^(p+r) := by
  rw [mul_pow,pow_add,pow_add]
  ring

theorem blongpath_absorb (L c y : ℝ) (m : ℕ) (hc : 0 ≤ c) (hL : 2*c < L)
    (h : L^(m+1) ≤ y + c*L^m) : L^(m+1) ≤ 2*y := by
  have hpos : 0 < L := by linarith
  have hmul := mul_lt_mul_of_pos_right hL (pow_pos hpos m)
  rw [pow_succ] at h ⊢
  linarith

end B33

#print axioms B33.blongpath_open_cost
#print axioms B33.blongpath_close_cost
#print axioms B33.blongpath_interior
#print axioms B33.blongpath_power
#print axioms B33.blongpath_absorb
