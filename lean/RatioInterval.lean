import Mathlib

namespace B33

theorem ri_cover {B w : ℝ} (hb : 0 ≤ B) (hw : 0.057525 < w)
    (hu : B+w ≤ 1/16) :
    B ≤ 0.005 ∧ 11/12*(1/16-B) < w ∧ w ≤ 1/16-B := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem ri_floor {B w : ℝ} (hb : B ≤ 0.005)
    (hw : 11/12*(1/16-B) < w) (hu : w ≤ 1/16-B) :
    0.05255 < w ∧ w+B ≤ 1/16 ∧ 0.0575 ≤ 1/16-B := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem ri_powers (B w : ℝ) :
    11/12*(1/16-B) < w ↔ 11/16 < 12*w+11*B := by
  constructor <;> intro h <;> linarith

theorem ri_ratio {B : ℝ} (hb : B ≤ 0.005) :
    Real.log ((1/16-B)/(11/12*(1/16-B))) = Real.log (12/11) := by
  have hp : 0 < 1/16-B := by linarith
  congr 1
  exact (div_eq_div_iff (by positivity) (by norm_num)).mpr (by ring)

theorem ri_window {S V W A B : ℝ}
    (hs : 0.1381 < S ∧ S < 0.14805 ∨ 0.2006 < S ∧ S < 0.21055)
    (hv : 0.05255 < V ∧ V ≤ 1/16) (hw : 0.05255 < W ∧ W ≤ 1/16)
    (ha : 0 ≤ A ∧ A ≤ 0.000015) (hb : 0 ≤ B ∧ B ≤ 0.005) :
    (if S < 0.15 then S+max V W+A+B else S+A+B) ≤ 0.215565 ∧
    0.2432 < (if S < 0.15 then S+V+W else S+min V W) := by
  rcases hs with h|h
  · rw [ite_eq_left (by linarith : S < 0.15), ite_eq_left (by linarith : S < 0.15)]
    have hm : max V W ≤ 1/16 := max_le hv.2 hw.2
    constructor <;> linarith
  · simp only [ite_eq_right (by linarith : ¬ S < 0.15)]
    have hm : 0.05255 < min V W := lt_min hv.1 hw.1
    constructor <;> linarith

theorem ri_constant {ι : Type} (s : Finset ι) (a h : ι → ℝ) (c : ℝ) :
    ∑ i ∈ s, a i * h i =
      c*(∑ i ∈ s, a i) + ∑ i ∈ s, a i*(h i-c) := by
  simp only [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul]
  ring

theorem ri_divisor {w b h : ℕ} (ht : w ∣ h) :
    b ∣ h / w ↔ b*w ∣ h := by
  rw [mul_comm b w]
  exact Nat.dvd_div_iff_mul_dvd ht

end B33
#print axioms B33.ri_cover
#print axioms B33.ri_floor
#print axioms B33.ri_powers
#print axioms B33.ri_ratio
#print axioms B33.ri_window
#print axioms B33.ri_constant
#print axioms B33.ri_divisor
