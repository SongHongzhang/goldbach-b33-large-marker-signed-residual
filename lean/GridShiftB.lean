import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Basic.Complex.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Units.Equiv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bgridshift_chain (d : ℝ) (hd : 0 ≤ d) (f : ℕ → ℝ)
    (h : ∀ i, d * |f (i+1)| ≤ |f i|) (n : ℕ) :
    d^n * |f n| ≤ |f 0| := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, mul_assoc]
    exact le_trans (mul_le_mul_of_nonneg_left (h n) (pow_nonneg hd n)) ih

theorem bgridshift_tail (n : ℕ) :
    (∑ j ∈ range n, (1/4 : ℝ)^(j+1)) ≤ 1/3 := by
  have h : (∑ j ∈ range n, (1/4 : ℝ)^(j+1)) = (1 - (1/4 : ℝ)^n)/3 := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [sum_range_succ, ih, pow_succ]
      ring
  rw [h]
  linarith [pow_nonneg (show (0:ℝ) ≤ 1/4 by linarith) n]

theorem bgridshift_sign (a b : ℝ) (ha : a ≠ 0) (h : |b-a| ≤ |a|/3) :
    0 < a*b := by
  rcases lt_or_gt_of_ne ha with hneg | hpos
  · rw [abs_of_neg hneg] at h
    exact mul_pos_of_neg_of_neg hneg (by linarith [(abs_le.mp h).2])
  · rw [abs_of_pos hpos] at h
    exact mul_pos hpos (by linarith [(abs_le.mp h).1])

theorem bgridshift_ratio (a b : ℝ) (ha : a ≠ 0) (h : |b-a| ≤ |a|/3) :
    |b/a-1| ≤ 1/3 := by
  rw [div_sub_one ha, abs_div, div_le_iff₀ (abs_pos.mpr ha)]
  linarith

theorem bgridshift_translate (x y u : ℤ) (h : x + u = y) :
    y - u = x ∧ y - x = u := by
  subst y
  simp

theorem bgridshift_average {I : Type*} [Fintype I] (p e : I → ℝ) (b : ℝ)
    (hp : ∀ i, 0 ≤ p i) (hs : (∑ i, p i) = 1) (he : ∀ i, e i ≤ b) :
    (∑ i, p i * e i) ≤ b := by
  calc
    _ ≤ ∑ i, p i * b := sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (he i) (hp i)
    _ = b := by rw [← sum_mul, hs, one_mul]

end B33

#print axioms B33.bgridshift_chain
#print axioms B33.bgridshift_tail
#print axioms B33.bgridshift_sign
#print axioms B33.bgridshift_ratio
#print axioms B33.bgridshift_translate
#print axioms B33.bgridshift_average
