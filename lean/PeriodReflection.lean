import Mathlib

namespace B33
open Finset

theorem pr_fold {α β : Type*} [Fintype β] [DecidableEq β]
    (s : Finset α) (f g : α → β) (A B : α → ℝ) :
    (∑ b : β, (∑ i ∈ s, if f i = b then A i else 0) *
       (∑ j ∈ s, if g j = b then B j else 0)) =
    ∑ i ∈ s, ∑ j ∈ s, if f i = g j then A i * B j else 0 := by
  simp only [sum_mul]
  simp only [mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun i _ => ?_
  rw [sum_comm]
  refine sum_congr rfl fun j _ => ?_
  simp [ite_mul, mul_ite, eq_comm]

theorem pr_split {α : Type*} [DecidableEq α] (s : Finset α)
    (w : α → α → ℝ) :
    (∑ i ∈ s, ∑ j ∈ s, w i j) =
    (∑ i ∈ s, w i i) + ∑ i ∈ s, ∑ j ∈ s.erase i, w i j := by
  rw [← sum_add_distrib]
  exact sum_congr rfl fun i hi => (add_sum_erase _ _ hi).symm

theorem pr_zero {m k : ℤ} (hm : 0 < m) (hk : 0 < k) :
    m+k ≠ 0 ∧ (m-k = 0 ↔ m = k) := by omega

theorem pr_diff_window {m z n : ℤ} :
    (0 < m ∧ m < n ∧ 0 < m-z ∧ m-z < n) ↔
    max 0 z < m ∧ m < min n (n+z) := by omega

theorem pr_sum_window {m z n : ℤ} :
    (0 < m ∧ m < n ∧ 0 < z-m ∧ z-m < n) ↔
    max 0 (z-n) < m ∧ m < min n z := by omega

theorem pr_budget {a y u b : ℝ} (ha : a ≤ 0.573975) (hy : y ≤ 0.573975)
    (hu : 0.19065 ≤ u) (hv : u ≤ 0.21055) (hb : 0 ≤ b) (ht : b ≤ 1) :
    a+y-1-u ≤ -0.0427 ∧ 2*(a+y-1)-y ≤ -0.278075 ∧
    (max a y+y)/2 + 1.5*u - 1 + 7*b/128 + max 0 (b/2-2*u)/4 +
      7*(1-b)/64 ≤ -0.000825 := by
  have hm := max_le ha hy
  constructor
  · linarith
  constructor
  · linarith
  rcases max_choice (0 : ℝ) (b/2-2*u) with h | h <;> rw [h] <;> linarith

end B33

#print axioms B33.pr_fold
#print axioms B33.pr_split
#print axioms B33.pr_zero
#print axioms B33.pr_diff_window
#print axioms B33.pr_sum_window
#print axioms B33.pr_budget
