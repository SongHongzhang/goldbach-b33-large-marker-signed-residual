import Mathlib

namespace B33

theorem pc_windows {s u : ℝ} (hu : 0.00995 ≤ u) (hv : u ≤ 0.05255) :
    (0.1381 < s ∧ s < 0.14805 →
      (0.08555 < s-u ∧ s-u < 0.1381) ∧ (0.14805 < s+u ∧ s+u < 0.2006)) ∧
    (0.2006 < s ∧ s < 0.21055 →
      (0.14805 < s-u ∧ s-u < 0.2006) ∧ (0.21055 < s+u ∧ s+u < 0.2631)) := by
  constructor <;> intro h <;> refine ⟨⟨?_,?_⟩,⟨?_,?_⟩⟩ <;> linarith

theorem pc_select {D I H : ℝ} (hd : D ≤ 0.0625) (hi : I ≤ 0.0625)
    (hh : H ≤ 0.08555+D+I) :
    (∀ l : ℝ, 0.08555 < l → l < 0.1381 → H < l+D+I ∧ l+D+I < 0.2631) ∧
    (∀ l : ℝ, 0.14805 < l → l < 0.2006 →
      (H < l+D ∧ l+D < 0.2631) ∧ (H < l+I ∧ l+I < 0.2631)) ∧
    (∀ l : ℝ, 0.21055 < l → l < 0.2631 → H < l ∧ l < 0.2631) := by
  refine ⟨?_,?_,?_⟩
  · intro l hl hr; constructor <;> linarith
  · intro l hl hr; refine ⟨⟨?_,?_⟩,⟨?_,?_⟩⟩ <;> linarith
  · intro l hl hr; constructor <;> linarith

theorem pc_tail {x u : ℝ} (hx : 0.05255 < x) (hu : u ≤ 0.023) :
    0.02955 < x-u ∧ u < x-u := by constructor <;> linarith

theorem pc_density {x u : ℝ} (hx : 0 < x) (hu : 0 < u) (hl : u < x) :
    (1-u/x)/(u*(x-u)) = 1/x*(1/u) := by
  have : x-u ≠ 0 := by linarith
  field_simp


theorem pc_conv {x u w : ℝ} (hx : 0 < x) :
    ((x-u)/x)*w = (1-u/x)*w := by rw [sub_div, div_self hx.ne']

theorem pc_average {ι : Type*} (s : Finset ι) (a : ι → ℝ)
    (M : ℝ) (ha : ∑ i ∈ s, a i = 1) :
    M - ∑ i ∈ s, a i * M = 0 := by rw [← Finset.sum_mul, ha, one_mul, sub_self]

end B33

#print axioms B33.pc_windows
#print axioms B33.pc_select
#print axioms B33.pc_tail
#print axioms B33.pc_density
#print axioms B33.pc_conv
#print axioms B33.pc_average
