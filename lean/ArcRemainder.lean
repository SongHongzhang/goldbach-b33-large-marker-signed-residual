import Mathlib

namespace B33

theorem barez_peak :
    (11+2*53-112 : ℚ) = 5 ∧ (112-11 : ℚ)/2-53 = -2.5 ∧
    (4*5-11/2-4*2.5 : ℚ) = 4.5 ∧
    (112+11+0.01 : ℚ)/2-85+10 < 0 := by norm_num

theorem barez_trunc (x a b : ℝ) (hx : 0 < x)
    (h : a*x^4 ≤ b) : a*x^2 ≤ b/x^2 := by
  rw [le_div_iff₀ (by positivity)]
  convert h using 1
  ring

theorem barez_mark (a b m t : ℝ) (ha : a ≤ b) (hm : b ≤ m*t)
    (ht : 0 < t) : a/t ≤ m := (div_le_iff₀ ht).mpr (ha.trans hm)

theorem barez_keep (s t : ℝ) (h : 2*t ≤ s) : s/2 ≤ s-t := by linarith

theorem barez_end :
    (4.5:ℚ)/2-2.30 < -0.04 ∧
    (2.5-2.30-0.03 : ℚ) > 0.16 ∧
    (11+85 : ℚ) < 176 ∧
    (53+53+0.04 : ℚ) < 112 := by norm_num

end B33

#print axioms B33.barez_peak
#print axioms B33.barez_trunc
#print axioms B33.barez_mark
#print axioms B33.barez_keep
#print axioms B33.barez_end
