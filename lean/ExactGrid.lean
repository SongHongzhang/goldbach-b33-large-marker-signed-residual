import Mathlib

namespace B33
open Finset

theorem eg_partition {α β : Type*} [Fintype β] [DecidableEq β]
    (s : Finset α) (d : α → β) (w : α → ℂ) :
    ∑ b : β, ‖∑ i ∈ s, if d i = b then w i else 0‖ ≤ ∑ i ∈ s, ‖w i‖ := by
  calc
    _ ≤ ∑ b : β, ∑ i ∈ s, ‖if d i = b then w i else 0‖ :=
      sum_le_sum fun _ _ => norm_sum_le _ _
    _ = _ := by rw [sum_comm]; simp [apply_ite norm]

theorem eg_pair {u v : ℂ} (h : ‖u‖ = ‖v‖) : ‖u*v‖ = ‖u‖^2 := by
  rw [norm_mul, ← h, sq]

theorem eg_synth {α β : Type*} (s : Finset α) (t : Finset β)
    (a : α → ℂ) (F : α → β → ℂ) {B : ℝ}
    (h : ∀ i ∈ s, ∑ j ∈ t, ‖F i j‖ ≤ B) :
    ∑ j ∈ t, ‖∑ i ∈ s, a i * F i j‖ ≤ (∑ i ∈ s, ‖a i‖) * B := by
  calc
    _ ≤ ∑ j ∈ t, ∑ i ∈ s, ‖a i * F i j‖ := sum_le_sum fun _ _ => norm_sum_le _ _
    _ ≤ _ := by
      rw [sum_comm, sum_mul]
      simp only [norm_mul, ← mul_sum]
      exact sum_le_sum fun i hi => mul_le_mul_of_nonneg_left (h i hi) (norm_nonneg _)

theorem eg_zero {u d w c r : ℂ} (h : u = d + w + r) :
    u*c - d*c = w*c + r*c := by rw [h]; ring

theorem eg_spacing {l r M : ℕ} {h : ℤ}
    (a : (M : ℤ) ∣ (l : ℤ)-h) (b : (M : ℤ) ∣ (r : ℤ)-h)
    (hlt : l < r) : l + M ≤ r := by
  have ht := dvd_sub b a
  have : (M : ℤ) ≤ (r : ℤ)-h-((l : ℤ)-h) := Int.le_of_dvd (by omega) ht
  omega

theorem eg_cost {n N d : ℝ} (hd : 0 < d) (he : d ≤ N) (h : n ≤ N) :
    d * (1 + 4*n/d) ≤ 5*N := by
  field_simp
  nlinarith

end B33

#print axioms B33.eg_partition
#print axioms B33.eg_pair
#print axioms B33.eg_synth
#print axioms B33.eg_zero
#print axioms B33.eg_spacing
#print axioms B33.eg_cost
