import Mathlib

namespace B33

open Finset

open scoped ComplexConjugate InnerProductSpace

theorem gram_align (z : ℂ) :
    ‖conj z / (‖z‖ : ℂ)‖ ≤ 1 ∧
    conj z / (‖z‖ : ℂ) * z = (‖z‖ : ℂ) := by
  by_cases hz : z = 0
  · simp [hz]
  have hn : (‖z‖ : ℂ) ≠ 0 := by exact_mod_cast norm_ne_zero_iff.mpr hz
  constructor
  · rw [norm_div, RCLike.norm_conj, Complex.norm_real, Real.norm_eq_abs,
      abs_of_nonneg (norm_nonneg _), div_self (norm_ne_zero_iff.mpr hz)]
  · rw [div_mul_eq_mul_div, mul_comm (conj z), Complex.mul_conj,
      Complex.normSq_eq_norm_sq, Complex.ofReal_pow]
    field_simp

theorem gram_row {ι E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    (s : Finset ι) (v : ι → E) (w : E) {c : ℝ}
    (h : ∀ a : ι → ℂ, (∀ i ∈ s, ‖a i‖ ≤ 1) → ‖∑ i ∈ s, a i • v i‖ ≤ c) :
    ∑ i ∈ s, ‖⟪w, v i⟫_ℂ‖ ≤ ‖w‖ * c := by
  let a := fun i => conj ⟪w, v i⟫_ℂ / (‖⟪w, v i⟫_ℂ‖ : ℂ)
  have hh := (norm_inner_le_norm (𝕜 := ℂ) w (∑ i ∈ s, a i • v i)).trans
    (mul_le_mul_of_nonneg_left (h a (fun i _ => (gram_align _).1)) (norm_nonneg w))
  rw [inner_sum] at hh
  have hf (i : ι) : ⟪w, a i • v i⟫_ℂ = (‖⟪w, v i⟫_ℂ‖ : ℂ) := by
    rw [inner_smul_right]; exact (gram_align _).2
  simp_rw [hf] at hh
  rw [← Complex.ofReal_sum, Complex.norm_real, Real.norm_eq_abs,
    abs_of_nonneg (by positivity)] at hh
  exact hh

theorem gram_compare {ι : Type*} (s : Finset ι) (a : ι → ℝ)
    (h : ∀ i ∈ s, 0 ≤ a i) {u : ℝ} (hu : ∀ i ∈ s, a i ≤ u) :
    (∑ i ∈ s, a i)^2 ≤ (s.card : ℝ) * ∑ i ∈ s, (a i)^2 ∧
    ∑ i ∈ s, (a i)^2 ≤ u * ∑ i ∈ s, a i := by
  constructor
  · simpa using sum_mul_sq_le_sq_mul_sq s (fun _ => (1 : ℝ)) a
  · rw [mul_sum]
    apply sum_le_sum
    intro i hi
    rw [sq]
    exact mul_le_mul_of_nonneg_right (hu i hi) (h i hi)

theorem gram_center {m n q j r : ℝ}
    (hm : |m-80| ≤ r) (hn : |n-32| ≤ r)
    (hq : |q-85| ≤ r) (hj : |j-11| ≤ r) :
    max (m+n) (2*n+(q+j)/2) - (2*q+2*j-m) ≤ 7*r := by
  simp only [abs_le] at *
  rw [sub_le_iff_le_add]
  exact max_le (by linarith) (by linarith)

#print axioms gram_align
#print axioms gram_row
#print axioms gram_compare
#print axioms gram_center
end B33
