import Mathlib

namespace B33

open Finset

def bpincr_block {ι α : Type*} [DecidableEq α] (f : ι → α)
    (A : Matrix ι ι ℂ) : Matrix ι ι ℂ :=
  Matrix.of fun i j => if f i = f j then A i j else 0

theorem bpincr_pair {ι α : Type*} [Fintype ι] [DecidableEq α]
    (f : ι → α) (A B : Matrix ι ι ℂ) :
    (bpincr_block f A * B).trace =
    ∑ i, ∑ j, if f i = f j then A i j * B j i else 0 := by
  simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, bpincr_block, ite_mul]

theorem bpincr_swap {ι α : Type*} [Fintype ι] [DecidableEq α]
    (f : ι → α) (A B : Matrix ι ι ℂ) :
    (bpincr_block f A * B).trace = (A * bpincr_block f B).trace := by
  rw [bpincr_pair]
  simp only [Matrix.trace, Matrix.diag_apply, Matrix.mul_apply, bpincr_block, Matrix.of_apply]
  apply sum_congr rfl
  intro i _
  apply sum_congr rfl
  intro j _
  by_cases h : f i = f j
  · simp [h]
  · simp [h, Ne.symm h]

theorem bpincr_paths {ι α : Type*} [Fintype ι] [DecidableEq α]
    (f : ι → α) (A B : Matrix ι ι ℂ) :
    (bpincr_block f (A * B) * (B * A)).trace =
      ∑ i, ∑ j, if f i = f j then
        (∑ k, A i k * B k j) * (∑ l, B j l * A l i) else 0 := by
  simp only [bpincr_pair, Matrix.mul_apply]

theorem bpincr_young (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    3 * a * b^2 ≤ a^3 + 2 * b^3 := by
  nlinarith [mul_nonneg (sq_nonneg (a-b)) (show 0 ≤ a+2*b by positivity)]

theorem bpincr_scale (x t : ℝ) (ht : 0 ≤ t)
    (h : 2*t ≤ x) :
    t^2*x^4 ≤ x^6/4 := by
  nlinarith [mul_le_mul_of_nonneg_right (show (2*t)^2 ≤ x^2 by gcongr)
    (show 0 ≤ x^4 by positivity)]

end B33

#print axioms B33.bpincr_pair
#print axioms B33.bpincr_swap
#print axioms B33.bpincr_paths
#print axioms B33.bpincr_young
#print axioms B33.bpincr_scale
