import Mathlib

namespace B33
open Finset

/-- Pieces at one level share a common energy budget for each a. -/
theorem partition_energy {ι κ : Type*} (I : Finset ι) (J : Finset κ)
    (x : ι → κ → ℂ) (m : ι → ℝ) (h : ∀ i ∈ I, ∑ j ∈ J, ‖x i j‖ ≤ m i) :
    ∑ j ∈ J, ∑ i ∈ I, ‖x i j‖^2 ≤ ∑ i ∈ I, (m i)^2 := by
  rw [sum_comm]
  refine sum_le_sum fun i hi => ?_
  have hn : ∀ j ∈ J, 0 ≤ ‖x i j‖ := fun _ _ => norm_nonneg _
  calc
    _ ≤ ∑ j ∈ J, m i * ‖x i j‖ := by
      refine sum_le_sum fun j hj => ?_
      rw [sq]
      exact mul_le_mul_of_nonneg_right ((single_le_sum hn hj).trans (h i hi)) (norm_nonneg _)
    _ ≤ _ := by
      rw [← mul_sum, sq]
      exact mul_le_mul_of_nonneg_left (h i hi) ((sum_nonneg hn).trans (h i hi))

/-- A common inner exponential sum after the left Cauchy step. -/
theorem shared_inner {ι κ : Type*} (I : Finset ι) (J : Finset κ)
    (x : ι → κ → ℂ) (m : ι → ℝ) (y : κ → ι → ℂ)
    (h : ∀ i ∈ I, ∑ j ∈ J, ‖x i j‖ ≤ m i)
    {Y : ℝ} (hY : 0 ≤ Y) (hy : ∀ j ∈ J, ∑ i ∈ I, ‖y j i‖^2 ≤ Y) :
    ∑ j ∈ J, ‖∑ i ∈ I, x i j * y j i‖^2 ≤ (∑ i ∈ I, (m i)^2) * Y := by
  calc
    _ ≤ ∑ j ∈ J, (∑ i ∈ I, ‖x i j‖^2) * Y := by
      refine sum_le_sum fun j hj => ?_
      have hb := norm_sum_le I (fun i => x i j * y j i)
      simp only [norm_mul] at hb
      refine (pow_le_pow_left₀ (norm_nonneg _) hb 2).trans ?_
      refine (sum_mul_sq_le_sq_mul_sq I (fun i => ‖x i j‖) (fun i => ‖y j i‖)).trans ?_
      exact mul_le_mul_of_nonneg_left (hy j hj) (sum_nonneg fun _ _ => sq_nonneg _)
    _ ≤ _ := by
      rw [← sum_mul]
      exact mul_le_mul_of_nonneg_right (partition_energy I J x m h) hY

/-- Sum over all pairs of pieces after Bessel. -/
theorem box_bessel {ι κ ν : Type*} (I : Finset ι) (J : Finset κ) (S : Finset ν)
    (f : ν → ι → κ → ℂ) (x : ι → ℝ) (y : κ → ℝ)
    (h : ∀ i ∈ I, ∀ j ∈ J, ∑ n ∈ S, ‖f n i j‖^2 ≤ x i * y j) :
    ∑ n ∈ S, ∑ i ∈ I, ∑ j ∈ J, ‖f n i j‖^2 ≤ (∑ i ∈ I, x i) * ∑ j ∈ J, y j := by
  rw [sum_comm, sum_mul_sum]
  refine sum_le_sum fun i hi => ?_
  rw [sum_comm]
  exact sum_le_sum (h i hi)

end B33

#print axioms B33.partition_energy
#print axioms B33.shared_inner
#print axioms B33.box_bessel
