import Mathlib

namespace B33
open Finset

theorem se_band (s d e g l : ℝ) :
    (0.1381 + d + e + (g+d)/3 < s ∧ s < 0.14805-g-max d e ∧ e < l ↔
      s < 0.14805-g-d ∧ e < min l (min (s-0.1381-d-(g+d)/3) (0.14805-g-s))) ∧
    (0.2006 + max d e + (g+d)/3 < s ∧ s < 0.21055-g-d-e ∧ e < l ↔
      0.2006+d+(g+d)/3 < s ∧ e < min l (min (s-0.2006-(g+d)/3) (0.21055-g-d-s))) := by
  simp only [lt_min_iff]
  rcases le_total d e with h|h
  · rw [max_eq_right h]
    constructor <;> constructor <;> (intro hh; rcases hh with ⟨h₁,h₂⟩; rcases h₂ with ⟨h₂,h₃⟩; try rcases h₃ with ⟨h₃,h₄⟩) <;> repeat' first | constructor | linarith
  · rw [max_eq_left h]
    constructor <;> constructor <;> (intro hh; rcases hh with ⟨h₁,h₂⟩; rcases h₂ with ⟨h₂,h₃⟩; try rcases h₃ with ⟨h₃,h₄⟩) <;> repeat' first | constructor | linarith

theorem se_kernel {L u : ℝ} (hL : 0 < L) (hu : 0 ≤ u) (hm : u ≤ 0.00995*L) :
    0 ≤ 1/(L/16-u) - 16/L ∧ 1/(L/16-u) - 16/L ≤ 305*u/L^2 := by
  have hd : 0 < L/16-u := by linarith
  have h : 1/(L/16-u) - 16/L = (16*u)/(L*(L/16-u)) := by
    generalize ht : L/16-u = t at *
    field_simp
    linarith
  rw [h]
  refine ⟨by positivity, ?_⟩
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  have hi : 16*L ≤ 305*(L/16-u) := by linarith
  convert mul_le_mul_of_nonneg_right hi (show 0 ≤ u*L by positivity) using 1 <;> ring

theorem se_sum {ι : Type*} (s : Finset ι) (g f : ι → ℝ) (m : ℝ)
    (h : ∀ i ∈ s, |f i| ≤ m) :
    |∑ i ∈ s, g i * f i| ≤ (∑ i ∈ s, |g i|) * m := by
  rw [sum_mul]
  apply (abs_sum_le_sum_abs _ _).trans
  apply sum_le_sum
  intro i hi
  rw [abs_mul]
  exact mul_le_mul_of_nonneg_left (h i hi) (abs_nonneg _)

theorem se_positive {x y : ℝ} (hy : 0 ≤ y) (h : 0 < x+y)
    {a b : ℝ} (ha : a ≤ 0.63*x) (hb : b ≤ 0.036*y) :
    0 < (x-a)+(y-b) := by linarith

theorem se_dual {a b c d e t : ℝ}
    (h : |t - (a-c)| ≤ e) (k : |t - (d-b)| ≤ e) :
    |a+b-(c+d)| ≤ 2*e ∧ |2*t - (a-b+d-c)| ≤ 2*e := by
  rw [abs_le] at h k
  constructor <;> rw [abs_le] <;> constructor <;> linarith

end B33

#print axioms B33.se_band
#print axioms B33.se_kernel
#print axioms B33.se_sum
#print axioms B33.se_positive
#print axioms B33.se_dual
