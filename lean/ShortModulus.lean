import Mathlib

namespace B33
open Finset

theorem sm_project {ν k : ℕ} (b s : ℕ) (h : ν.Coprime s) :
    ν ∣ k * (s * b) ↔ ν ∣ k * b := by
  rw [mul_left_comm]
  exact h.dvd_mul_left

theorem sm_four {x y u v : ℂ} (h : x = y) (g : u = v) :
    x * (star u) - x * (star v) - y * (star u) + y * (star v) = 0 := by
  rw [h, g]
  ring

theorem sm_harmonic {ι : Type*} (I : Finset ι) (a : ι → ℂ) (s b : ι → ℕ)
    (ν k : ℕ) (h : ∀ i ∈ I, ν.Coprime (s i)) :
    (∑ i ∈ I, if ν ∣ k * (s i * b i) then
      a i / ((k : ℂ) * (s i * (b i : ℂ))) else 0) =
    ∑ i ∈ I, if ν ∣ k * b i then
      (a i / (s i : ℂ)) / ((k : ℂ) * b i) else 0 := by
  refine sum_congr rfl fun i hi => ?_
  simp only [sm_project (k := k) (b i) (s i) (h i hi)]
  split
  · simp only [div_eq_mul_inv, mul_inv_rev]
    ring
  · rfl

theorem sm_budget {x b a p d : ℝ} (hx : x ≤ 0.573975) (hb : b ≤ 0.00995)
    (ha : a ≤ 0.0355) (hp : p < 0.5785) (hd : d ≤ 0.0625) :
    x+b < 1-a-0.38 ∧ p+d+b < 0.651 := by
  constructor <;> linarith

theorem sm_groups {s u d : ℝ} (hu : 0.020 < u) (hu' : u < 0.023)
    (hd : 0.05255 < d) (hd' : d ≤ 0.0625) :
    (0.1381 < s ∧ s < 0.14805 → 0.21065 < s+u+d ∧ s+u+d < 0.23355) ∧
    (0.2006 < s ∧ s < 0.21055 → 0.2206 < s+u ∧ s+u < 0.23355) := by
  constructor <;> rintro ⟨_,_⟩ <;> constructor <;> linarith

theorem sm_subtract {P Q M N E F : ℝ} (h : |Q-N| ≤ E) (h' : |M-N| ≤ F) :
    |(P-Q) - (P-M)| ≤ E+F := by
  rw [abs_le] at *
  constructor <;> linarith

end B33

#print axioms B33.sm_project
#print axioms B33.sm_four
#print axioms B33.sm_harmonic
#print axioms B33.sm_budget
#print axioms B33.sm_groups
#print axioms B33.sm_subtract
