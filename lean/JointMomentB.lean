import Mathlib

namespace B33

theorem bjcmz_real (a c z : ℝ) (hc : 0 ≤ c) (ht : c ≤ 129) :
    min (c*z) (a/2-(129-c)*z) ≤ a*c/258 := by
  rcases le_total z (a/258) with e|e
  · apply min_le_of_left_le
    nlinarith
  · apply min_le_of_right_le
    nlinarith [mul_nonneg (sub_nonneg.mpr ht) (sub_nonneg.mpr e)]

theorem bjcmz_even (a c z : ℝ) (hb : a ≤ 17.02)
    (hc : 74.96 ≤ c) (hd : c ≤ 75)
    (hz : z ≤ 1/16 ∨ 1/14 ≤ z) :
    min (c*z) (a/2-(129-c)*z) ≤ c/16 := by
  rcases hz with h|h
  · apply min_le_of_left_le
    nlinarith
  · apply min_le_of_right_le
    nlinarith [mul_nonneg (show 0 ≤ 129-c by linarith) (sub_nonneg.mpr h)]

theorem bjcmz_reverse (a c z : ℝ) (ha : 17 ≤ a) (hb : a ≤ 17.02)
    (hc : c ≤ 75) (hz : z ≤ 1/4 ∨ z = 1/2) :
    min (a*z) (c/2-(129-a)*z) ≤ a/4 := by
  rcases hz with h|h
  · apply min_le_of_left_le
    nlinarith
  · apply min_le_of_right_le
    rw [h]
    linarith

theorem bjcmz_opt (a c : ℝ) (ha : 17 ≤ a) (hb : a ≤ 17.02)
    (hc : 74.96 ≤ c) :
    min (c/16) (a/2-(129-c)/16) = c/16 ∧
    min (a/4) (c/2-(129-a)/4) = a/4 ∧ a/4 < c/16 := by
  refine ⟨min_eq_left ?_, min_eq_left ?_, ?_⟩ <;> linarith

theorem bjcmz_edge (s : ℝ) (hs : 55.99 ≤ s) :
    (129-2*s)*(4*s-149)/258 < 4.946 ∧
    2*s-107-(4*s-149)/16 ≥ 0.295 ∧
    129-2*s-4*(2*s-107) = 557-10*s := by
  refine ⟨?_, ?_, ?_⟩ <;> nlinarith [mul_nonneg (sub_nonneg.mpr hs)
    (show 0 ≤ 8*s-368.08 by linarith)]

theorem bjcmz_center (g m e : ℝ) (hg : 0 < g) :
    g * (e - (m^2)^2/g) = g*e - m^4 := by
  field_simp

end B33

#print axioms B33.bjcmz_real
#print axioms B33.bjcmz_even
#print axioms B33.bjcmz_reverse
#print axioms B33.bjcmz_opt
#print axioms B33.bjcmz_edge
#print axioms B33.bjcmz_center
