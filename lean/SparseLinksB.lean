import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Basic.Complex.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bsparselinks_directed {ι : Type*} (S : Finset ι) (a : ι → ℝ)
    (A : ι → ι → ℝ) (D E t u : ℝ)
    (hn : ∀ i ∈ S, ∀ j ∈ S, 0 ≤ A i j)
    (ho : ∀ i ∈ S, ∑ j ∈ S, A i j ≤ D)
    (hi : ∀ j ∈ S, ∑ i ∈ S, A i j ≤ E) :
    2*t*u*(∑ i ∈ S, ∑ j ∈ S, A i j*(a i*a j)) ≤
      (t^2*D+u^2*E)*(∑ i ∈ S, (a i)^2) := by
  have hr : ∑ i ∈ S, ∑ j ∈ S, A i j*(a i)^2 ≤ D*∑ i ∈ S, (a i)^2 := by
    rw [mul_sum]
    refine sum_le_sum fun i h => ?_
    rw [← sum_mul]
    exact mul_le_mul_of_nonneg_right (ho i h) (sq_nonneg _)
  have hc : ∑ i ∈ S, ∑ j ∈ S, A i j*(a j)^2 ≤ E*∑ i ∈ S, (a i)^2 := by
    rw [sum_comm, mul_sum]
    refine sum_le_sum fun j h => ?_
    rw [← sum_mul]
    exact mul_le_mul_of_nonneg_right (hi j h) (sq_nonneg _)
  rw [add_mul, mul_assoc (t^2), mul_assoc (u^2)]
  refine le_trans ?_ (add_le_add (mul_le_mul_of_nonneg_left hr (sq_nonneg t))
        (mul_le_mul_of_nonneg_left hc (sq_nonneg u)))
  simp only [mul_sum, ← sum_add_distrib]
  refine sum_le_sum fun i i' => sum_le_sum fun j j' => ?_
  nlinarith [mul_nonneg (hn i i' j j') (sq_nonneg (t*a i-u*a j))]

theorem bsparselinks_shift {ι κ : Type*} (S : Finset ι) (D : Finset κ)
    (f : ι → κ → ℝ) (s : ℝ) (hf : ∀ j ∈ D, ∑ i ∈ S, f i j = s) :
    ((D.card:ℝ)*s)^2 ≤ (S.card:ℝ) * ∑ i ∈ S, (∑ j ∈ D, f i j)^2 := by
  have h := sum_mul_sq_le_sq_mul_sq S (fun _ => (1:ℝ)) (fun i => ∑ j ∈ D, f i j)
  simp only [one_mul, one_pow, sum_const, nsmul_eq_mul, mul_one] at h
  rw [sum_comm, sum_congr rfl hf, sum_const, nsmul_eq_mul] at h
  exact h

theorem bsparselinks_close (x t u : ℝ) (ht : 0 ≤ t)
    (hx : x^2 ≤ u+t*x) (hu : u ≤ t^2) : x ≤ 2*t := by
  by_contra! h
  nlinarith [mul_pos (sub_pos.mpr h) (show 0 < x+t by linarith)]

theorem bsparselinks_center : (85:ℝ)-14.1 = 70.9 ∧
    85-2*14.1 = (56.8:ℝ) ∧ 2*14.1 = (28.2:ℝ) := by norm_num

end B33

#print axioms B33.bsparselinks_directed
#print axioms B33.bsparselinks_shift
#print axioms B33.bsparselinks_close
#print axioms B33.bsparselinks_center
