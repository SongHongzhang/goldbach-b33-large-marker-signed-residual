import Mathlib

namespace B33
open Finset

/-- A point can be covered only once per unit interval after scaling. -/
theorem scaled_packing {ι : Type*} (s : Finset ι) (f : ι → ℝ) (R : ℝ)
    (hr : ∀ i ∈ s, 0 ≤ f i ∧ f i ≤ R)
    (hs : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → 1 ≤ |f i - f j|) :
    s.card ≤ ⌊R⌋₊ + 1 := by
  rw [← card_range (⌊R⌋₊ + 1)]
  apply card_le_card_of_injOn (fun i => ⌊f i⌋₊) (t := range (⌊R⌋₊ + 1))
  · intro i hi
    exact mem_range.mpr (Nat.lt_succ_of_le (Nat.floor_mono (hr i hi).2))
  · intro i hi j hj hij
    by_contra hne
    have h := hs i hi j hj hne
    change ⌊f i⌋₊ = ⌊f j⌋₊ at hij
    have h₁ := Nat.floor_le (hr i hi).1
    have h₂ := Nat.lt_floor_add_one (f i)
    rw [hij] at h₁ h₂
    apply (not_lt_of_ge h)
    rw [abs_lt]
    constructor <;> linarith [Nat.floor_le (hr j hj).1, Nat.lt_floor_add_one (f j)]

/-- Different fractions have a nonzero integer determinant, including
    fractions translated outside the unit interval. -/
theorem fraction_gap (a b : ℤ) (r s : ℕ) (Q : ℝ)
    (hr : 0 < r) (hs : 0 < s) (hrQ : (r : ℝ) ≤ Q) (hsQ : (s : ℝ) ≤ Q)
    (hd : a * s ≠ b * r) :
    1 ≤ Q^2 * |(a : ℝ) / r - (b : ℝ) / s| := by
  have hi : (1 : ℤ) ≤ |a * s - b * r| := by
    have h := abs_pos.mpr (sub_ne_zero.mpr hd)
    omega
  have hQ : 0 ≤ Q := (Nat.cast_nonneg r).trans hrQ
  have hp : 0 < (r : ℝ) := by positivity
  have hq : 0 < (s : ℝ) := by positivity
  calc
    _ ≤ |(a : ℝ) * s - (b : ℝ) * r| := by exact_mod_cast hi
    _ = ((r : ℝ)*s) * |(a : ℝ) / r - (b : ℝ) / s| := by
      rw [← abs_of_pos (mul_pos hp hq), ← abs_mul]
      congr 1
      field_simp
    _ ≤ _ := by
      rw [sq]
      exact mul_le_mul_of_nonneg_right
        (mul_le_mul hrQ hsQ hq.le hQ) (abs_nonneg _)

/-- Covering multiplicity in a single denominator band. -/
theorem band_count {ι : Type*} (s : Finset ι) (f : ι → ℝ) (Q C v : ℝ)
    (hQ : 0 < Q) (hc : ∀ i ∈ s, |f i - v| ≤ 2*C/Q)
    (hs : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → 1 ≤ Q^2 * |f i - f j|) :
    s.card ≤ ⌊4*C*Q⌋₊ + 1 := by
  apply scaled_packing s (fun i => Q^2 * (f i - v) + 2*C*Q)
  · intro i hi
    obtain ⟨h₁, h₂⟩ := abs_le.mp (hc i hi)
    have hlo : -(2*C) ≤ (f i - v) * Q := by
      rw [← div_le_iff₀ hQ, neg_div]
      exact h₁
    have hhi := (le_div_iff₀ hQ).mp h₂
    constructor <;> nlinarith [mul_le_mul_of_nonneg_right hlo hQ.le,
      mul_le_mul_of_nonneg_right hhi hQ.le]
  · intro i hi j hj hne
    rw [add_sub_add_right_eq_sub, ← mul_sub, sub_sub_sub_cancel_right, abs_mul,
      abs_of_nonneg (sq_nonneg Q)]
    exact hs i hi j hj hne

/-- Only the number of outgoing edges at each smaller marker matters. -/
theorem sum_sparse {ι κ : Type*} (s : Finset ι) (t : ι → Finset κ)
    (w : ι → κ → ℂ) (b : ι → ℝ) (D : ℕ)
    (hD : ∀ i ∈ s, (t i).card ≤ D)
    (hb : ∀ i ∈ s, 0 ≤ b i)
    (hw : ∀ i ∈ s, ∀ j ∈ t i, ‖w i j‖ ≤ b i) :
    ‖∑ i ∈ s, ∑ j ∈ t i, w i j‖ ≤ D * ∑ i ∈ s, b i := by
  rw [mul_sum]
  refine (norm_sum_le _ _).trans (sum_le_sum fun i hi => ?_)
  refine (norm_sum_le _ _).trans ?_
  calc
    _ ≤ ∑ _j ∈ t i, b i := sum_le_sum (hw i hi)
    _ = ((t i).card : ℝ) * b i := by rw [sum_const, nsmul_eq_mul]
    _ ≤ _ := mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (hD i hi)) (hb i hi)

end B33

#print axioms B33.scaled_packing
#print axioms B33.fraction_gap
#print axioms B33.band_count
#print axioms B33.sum_sparse
