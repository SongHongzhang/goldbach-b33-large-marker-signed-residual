import Mathlib

namespace B33

theorem bamcz_forward (z : ℝ)  :
    min (83.6*z-340*z^2) (8.51-35.44*z) ≤ 17.02*24.78/85 := by
  by_cases e : z ≤ 8.51/85
  · apply min_le_of_left_le
    nlinarith [mul_nonneg (sub_nonneg.mpr e)
      (show 0 ≤ 83.6-340*(8.51/85+z) by linarith)]
  · apply min_le_of_right_le
    linarith

theorem bamcz_reverse (z : ℝ) :
    min (17.02*z) (41.8*z-85*z^2) ≤ 17.02*24.78/85 := by
  by_cases e : z ≤ 24.78/85
  · apply min_le_of_left_le
    linarith
  · apply min_le_of_right_le
    nlinarith [mul_nonneg (show 0 ≤ z-24.78/85 by linarith)
      (show 0 ≤ 85*(z+24.78/85)-41.8 by linarith)]

theorem bamcz_mix (z t : ℝ) (hz : 0 ≤ z) (ht : z ≤ 1/4) :
    83.6*z+(1-4*z)*t-max (85*z) t ≤ 83.6*z-340*z^2 ∧
    41.8*z+(1-z)*t-max (85*z) t ≤ 41.8*z-85*z^2 := by
  rcases le_total t (85*z) with e|e
  · rw [max_eq_left e]
    constructor
    · nlinarith [mul_nonneg (show 0 ≤ 1-4*z by linarith) (sub_nonneg.mpr e)]
    · nlinarith [mul_nonneg (show 0 ≤ 1-z by linarith) (sub_nonneg.mpr e)]
  · rw [max_eq_right e]
    constructor <;> nlinarith [mul_le_mul_of_nonneg_left e hz]

theorem bamcz_mix_rev (z t : ℝ) (hz : 0 ≤ z) (ht : z ≤ 1) :
    41.8*z+(1-z)*t-max (85*z) t ≤ 41.8*z-85*z^2 := by
  rcases le_total t (85*z) with e|e
  · rw [max_eq_left e]
    nlinarith [mul_nonneg (sub_nonneg.mpr ht) (sub_nonneg.mpr e)]
  · rw [max_eq_right e]
    nlinarith [mul_le_mul_of_nonneg_left e hz]

theorem bamcz_small (z : ℝ) (hz : 1/4 ≤ z) :
    (4*z-1)*37.5+(2-4*z)*20.9 < 85*z := by
  linarith

theorem bamcz_edge (s : ℝ) (hs : 55.99 ≤ s) :
    17.02*24.78/85 < (4.962 : ℝ) ∧ 2*s-85-22-17.02*24.78/85 > 0.018 := by
  constructor <;> linarith

end B33

#print axioms B33.bamcz_forward
#print axioms B33.bamcz_reverse
#print axioms B33.bamcz_mix
#print axioms B33.bamcz_mix_rev
#print axioms B33.bamcz_small
#print axioms B33.bamcz_edge
