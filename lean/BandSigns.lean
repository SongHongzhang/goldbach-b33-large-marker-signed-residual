import Mathlib

namespace B33

theorem band_atom {s w k l : ℝ} (hs : s ≤ 0.001) (hw : 0.061 < w)
    (hk : k ≤ 0.96936) (hl : 0.001915 ≤ l) (hb : 0 ≤ k) :
    0 ≤ s → s ≤ l ∧ k*(1/16-s) < w := by
  intro h
  have : 0 ≤ k*s := mul_nonneg hb h
  constructor <;> linarith

theorem band_mixture {ι : Type*} (I : Finset ι) (a t : ι → ℝ) {x : ℝ}
    (ha : ∑ i ∈ I, a i = 1) (ht : ∀ i ∈ I, t i = x) :
    ∑ i ∈ I, a i * t i = x := by
  calc
    _ = ∑ i ∈ I, a i * x := Finset.sum_congr rfl fun i hi => by rw [ht i hi]
    _ = x := by rw [← Finset.sum_mul, ha, one_mul]

theorem band_level {a b c r : ℝ} (hr : 0 ≤ r) (hc : 1 ≤ c)
    (h : b ≤ min a (a-r*c)) :
    b+r ≤ a := by
  have hu := (le_min_iff.mp h).2
  nlinarith

theorem band_cells {x y z c j : ℝ} (hc : 1 ≤ c)
    (ha : j ≤ z-c*x) (hb : z-c*y < j+1) : x-y < 1 := by
  by_contra! h
  nlinarith

theorem band_triangle {ι : Type*} (s : Finset ι) (a f : ι → ℝ) (e : ℝ)
    (he : |e| = 1) :
    max (e * ∑ i ∈ s, a i * f i) 0 ≤ ∑ i ∈ s, |a i| * |f i| := by
  have h : |∑ i ∈ s, a i * f i| ≤ ∑ i ∈ s, |a i| * |f i| := by
    simpa only [abs_mul] using Finset.abs_sum_le_sum_abs (fun i => a i * f i) s
  refine max_le ?_ (le_trans (abs_nonneg _) h)
  apply le_trans (le_abs_self _)
  rw [abs_mul, he, one_mul]
  exact h

#print axioms band_atom
#print axioms band_mixture
#print axioms band_level
#print axioms band_cells
#print axioms band_triangle
end B33
