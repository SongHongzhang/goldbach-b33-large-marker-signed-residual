import Mathlib

namespace B33
open Finset

/-- Subtract the two geometric sums before summing over pieces. -/
theorem band_kernel {ι κ : Type*} (I : Finset ι) (J : Finset κ)
    (a : ι → κ → ℂ) (f : ι → ℂ) (b : ι → ℝ)
    (ha : ∀ i ∈ I, ∑ j ∈ J, ‖a i j‖ ≤ b i) :
    ∑ j ∈ J, ‖∑ i ∈ I, a i j * f i‖ ≤ ∑ i ∈ I, b i * ‖f i‖ := by
  refine (sum_le_sum fun j _ => norm_sum_le I (fun i => a i j * f i)).trans ?_
  simp only [norm_mul]
  rw [sum_comm]
  refine sum_le_sum fun i hi => ?_
  rw [← sum_mul]
  exact mul_le_mul_of_nonneg_right (ha i hi) (norm_nonneg _)

/-- At one frequency, the right blocks share an absolute budget. -/
theorem band_square {ι κ : Type*} (I : Finset ι) (J : Finset κ)
    (f : ι → ℂ) (g : κ → ℂ) {M : ℝ} (h : ∑ j ∈ J, ‖g j‖ ≤ M) :
    ∑ i ∈ I, ∑ j ∈ J, ‖f i * g j‖^2 ≤ (∑ i ∈ I, ‖f i‖^2) * M^2 := by
  simp only [norm_mul, mul_pow, ← mul_sum, ← sum_mul]
  refine mul_le_mul_of_nonneg_left ?_ (by positivity)
  have hn : ∀ j ∈ J, 0 ≤ ‖g j‖ := fun j _ => norm_nonneg _
  have hp := (sum_nonneg hn).trans h
  calc
    _ ≤ ∑ j ∈ J, M * ‖g j‖ := by
      refine sum_le_sum fun j hj => ?_
      rw [sq]
      exact mul_le_mul_of_nonneg_right ((single_le_sum hn hj).trans h) (norm_nonneg _)
    _ ≤ _ := by rw [← mul_sum, sq]; exact mul_le_mul_of_nonneg_left h hp

theorem band_residue (A B I c : ℂ) :
    A - c * B = (A - c * I) - c * (B - I) := by ring

theorem band_turn {b r X k : ℝ} (hb : 0 < b) (hr : 0 < r) (hx : 0 < X)
    (hk : 0 < k) :
    (X/b)^k < r ↔ X < b * r^(1/k) := by
  rw [← div_lt_iff₀' hb, ← Real.rpow_lt_rpow_iff (div_pos hx hb).le
    (Real.rpow_nonneg hr.le (1/k)) hk, ← Real.rpow_mul hr.le, one_div,
    inv_mul_cancel₀ hk.ne', Real.rpow_one]

theorem band_count {s : ℝ} (hs : 1/2 ≤ s) (ht : s ≤ 0.510) :
    1-7/16 ≤ s+1/16 ∧ 1+2*(s+1/16)-2 ≤ 0.145 ∧ s+1/3 < 0.844 := by
  constructor
  · linarith
  constructor <;> linarith

#print axioms band_kernel
#print axioms band_square
#print axioms band_residue
#print axioms band_turn
#print axioms band_count
end B33
