import Mathlib

namespace B33

theorem bcycband_gap (n g m : ℝ)
    (hn : 0 < n) (hg : 0 < g)
    : 2*(m/g)/(n/g) = 2*m/n := by
  field_simp

theorem bcycband_split (p t w d e : ℤ) (ht : 0 < t)
    (hs : -t ≤ w-p*t) (hl : w-p*t ≤ t)
    (he : -d*t ≤ w-e*t) (he' : w-e*t ≤ d*t) :
    -(d+1) ≤ e-p ∧ e-p ≤ d+1 := by
  constructor
  · apply le_of_mul_le_mul_right _ ht
    linarith
  · apply le_of_mul_le_mul_right _ ht
    linarith

theorem bcycband_loss (m t x : ℝ) (hm : 2 ≤ m)
    (hx : 0 ≤ x) (h : (2*m)^2*x ≤ t) :
    2*m*x ≤ t/2 := by
  nlinarith [mul_nonneg (show 0 ≤ m*(m-1) by nlinarith) hx]

theorem bcycband_mask (f t z c : ℝ) (ht : 0 < t)
    (h : t/2 ≤ z+c) (hc : c^6 ≤ f*t^5) :
    t ≤ 4*z ∨ t ≤ 4096*f := by
  by_cases hz : t ≤ 4*z
  · exact Or.inl hz
  right
  have hh := pow_le_pow_left₀ ht.le (show t ≤ 4*c by linarith) 6
  apply le_of_mul_le_mul_right _ (show 0 < t^5 by positivity)
  linarith only [hh, hc]

theorem bcycband_cost :
    (3:ℝ)*0.08 < 0.25 ∧ (2:ℝ)*0.12 < 0.25 ∧
    (2:ℝ)*0.0019 < 0.004 ∧ (0.003:ℝ) < 0.004 := by
  norm_num

end B33

#print axioms B33.bcycband_gap
#print axioms B33.bcycband_split
#print axioms B33.bcycband_loss
#print axioms B33.bcycband_mask
#print axioms B33.bcycband_cost
