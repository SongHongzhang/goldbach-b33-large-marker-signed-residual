import Mathlib

namespace B33
open Finset
noncomputable section

def Lower (f : ℕ → ℂ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n : ℕ, N ≤ n → Even n → -(ε * (n : ℝ)) ≤ (f n).re

def Small (f : ℕ → ℂ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n : ℕ, N ≤ n → Even n → |(f n).re| ≤ ε * (n : ℝ)

theorem transfer {f g r : ℕ → ℂ} (he : ∀ n, g n + r n = f n) (hr : Small r) :
    Lower g ↔ Lower f := by
  constructor
  · intro hg ε hε
    obtain ⟨A,hA⟩ := hg (ε/2) (half_pos hε)
    obtain ⟨B,hB⟩ := hr (ε/2) (half_pos hε)
    refine ⟨max A B, fun n hn hen => ?_⟩
    obtain ⟨ha,hb⟩ := max_le_iff.mp hn
    rw [← he, Complex.add_re]
    linarith only [hA n ha hen, (abs_le.mp (hB n hb hen)).1]
  · intro hf ε hε
    obtain ⟨A,hA⟩ := hf (ε/2) (half_pos hε)
    obtain ⟨B,hB⟩ := hr (ε/2) (half_pos hε)
    refine ⟨max A B, fun n hn hen => ?_⟩
    obtain ⟨ha,hb⟩ := max_le_iff.mp hn
    have h := hA n ha hen
    rw [← he, Complex.add_re] at h
    linarith only [h, (abs_le.mp (hB n hb hen)).2]

theorem split_rows {ι : Type*} (s : ℕ → Finset ι) (k : ℕ → ι → ι → ℂ)
    (keep : ℕ → ι → ι → Prop) [∀ n i j, Decidable (keep n i j)]
    (hr : Small (fun n => ∑ i ∈ s n, ∑ j ∈ s n, if keep n i j then 0 else k n i j)) :
    Lower (fun n => ∑ i ∈ s n, ∑ j ∈ s n, if keep n i j then k n i j else 0) ↔
      Lower (fun n => ∑ i ∈ s n, ∑ j ∈ s n, k n i j) := by
  apply transfer _ hr
  intro n
  simp only [← sum_add_distrib]
  refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
  by_cases h : keep n i j <;> simp [h]

end
end B33

#print axioms B33.transfer
#print axioms B33.split_rows
