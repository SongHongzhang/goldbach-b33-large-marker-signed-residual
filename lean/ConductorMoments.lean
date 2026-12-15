import Mathlib

namespace B33
open Finset

theorem gram_row {ι : Type*} (s : Finset ι) (a : ι → ℝ) (C : ι → ι → ℝ)
    (hC : ∀ i ∈ s, ∀ j ∈ s, 0 ≤ C i j)
    (hs : ∀ i ∈ s, ∀ j ∈ s, C i j = C j i)
    (L : ℝ) (hL : ∀ i ∈ s, ∑ j ∈ s, C i j ≤ L) :
    ∑ i ∈ s, ∑ j ∈ s, C i j * (a i * a j) ≤ L * ∑ i ∈ s, (a i)^2 := by
  have h : ∑ i ∈ s, ∑ j ∈ s, C i j * (a i * a j) ≤
      ∑ i ∈ s, ∑ j ∈ s, (C i j * (a i)^2 / 2 + C j i * (a j)^2 / 2) := by
    refine sum_le_sum fun i hi => sum_le_sum fun j hj => ?_
    rw [← hs i hi j hj]
    nlinarith [mul_nonneg (hC i hi j hj) (sq_nonneg (a i - a j))]
  refine h.trans ?_
  simp_rw [sum_add_distrib]
  rw [sum_comm (f := fun i j => C j i * a j ^ 2 / 2)]
  simp_rw [← sum_div, ← sum_mul]
  have hsum : ∑ i ∈ s, (∑ j ∈ s, C i j) * a i ^ 2 ≤ L * ∑ i ∈ s, a i ^ 2 := by
    rw [mul_sum]
    exact sum_le_sum fun i hi => mul_le_mul_of_nonneg_right (hL i hi) (sq_nonneg _)
  linarith

theorem gram_diagonal {c x : ℝ} (hc : c < 13/16) (hx : x ≤ 35/48) :
    x+c/3 < 1 := by linarith

theorem gram_small {c x w : ℝ} (hc : c < 13/16) (hx : x ≤ 35/48)
    (hw : w ≤ 3/16) : max c x + w < 1 := by
  rw [max_def]
  split_ifs <;> linarith

theorem gram_moment {c x : ℝ} (hc : c ≤ 13/16) (hx : x ≤ 65/96) :
    max (c+6*x) (6*c) ≤ 12*(13/32) := by
  rw [max_def]
  split_ifs <;> linarith

theorem gram_short {c w r : ℝ} (hc : c ≤ 13/16) (hw : 3/16 ≤ w)
    (hr : r+2*w ≤ c) :
    w+11*r/12+13/32 ≤ 191/192 := by linarith

theorem gram_long {c x k w r : ℝ} (hc : c < 13/16) (hx : 65/96 ≤ x)
    (hk : x+k ≤ 1) (hw : 3/16 ≤ w) (hr : r+3*w ≤ max c (3*k)) :
    w+r+c/2 < 1 := by
  rw [max_def] at hr
  split_ifs at hr <;> linarith

theorem gram_dual {f h d X : ℝ} (hx : 0 < X) (hm : h*d ≤ f) :
    h/(X/d) ≤ f/X := by
  rw [div_div_eq_mul_div]
  exact div_le_div_of_nonneg_right hm hx.le

end B33

#print axioms B33.gram_row
#print axioms B33.gram_diagonal
#print axioms B33.gram_small
#print axioms B33.gram_moment
#print axioms B33.gram_short
#print axioms B33.gram_long
#print axioms B33.gram_dual
