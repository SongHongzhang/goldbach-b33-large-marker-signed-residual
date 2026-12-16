import Mathlib

namespace B33
open Finset

theorem first_pattern {ι : Type*} [LinearOrder ι] (s : Finset ι) (h : s.Nonempty)
    (f : ι → ℂ) :
    (∑ i ∈ s, if ∀ j ∈ s, i ≤ j then f i else 0) = f (s.min' h) := by
  rw [sum_eq_single_of_mem _ (min'_mem s h)]
  · exact ite_eq_left (fun i hi => min'_le _ _ hi)
  · intro i hi hne
    exact ite_eq_right fun H => hne (le_antisymm (H _ (min'_mem s h)) (min'_le s _ hi))

theorem pattern_split {ι : Type*} [DecidableEq ι] (p : ι → ℕ) (s v : Finset ι) :
    (∏ i ∈ v ∩ s, p i) * (∏ i ∈ v \ s, p i) = ∏ i ∈ v, p i := by
  have h : Disjoint (v ∩ s) (v \ s) := by
    rw [disjoint_left]
    exact fun _ hi hj => (mem_sdiff.mp hj).2 (mem_inter.mp hi).2
  rw [← prod_union h]
  congr 1
  ext i
  simp only [mem_union, mem_inter, mem_sdiff]
  tauto

theorem pattern_window {l b e x y : ℝ} (hy : 0 ≤ y) (he : y ≤ e)
    (h1 : l+e ≤ x+y) (h2 : x+y ≤ b) : l ≤ x ∧ x ≤ b := by
  constructor <;> linarith

theorem hit_total {ι κ : Type*} (s : Finset ι) (u : Finset κ) (P : ι → κ → Prop)
    [∀ i j, Decidable (P i j)] :
    ((s ×ˢ u).filter (fun v => P v.1 v.2)).card =
      ∑ i ∈ s, (u.filter (P i)).card := by
  simp only [card_eq_sum_ones, sum_filter, sum_product]

theorem hit_bounds {l b x y : ℝ} (hy : 0 < y) :
    l ≤ x*y ∧ x*y ≤ b ↔ l/y ≤ x ∧ x ≤ b/y := by
  rw [div_le_iff₀ hy, le_div_iff₀ hy]

#print axioms first_pattern
#print axioms pattern_split
#print axioms pattern_window
#print axioms hit_total
#print axioms hit_bounds
end B33
