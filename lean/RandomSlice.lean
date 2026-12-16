import Mathlib

namespace B33

theorem rnsl_gauss (x y : ℝ) (r s : ℕ) :
    |x^r * y^s| ≤ |x|^(r+s) + |y|^(r+s) := by
  rw [abs_mul, abs_pow, abs_pow]
  rcases le_total |x| |y| with h|h
  · apply le_add_of_nonneg_of_le (by positivity)
    rw [pow_add]
    exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (abs_nonneg _) h _) (by positivity)
  · apply le_add_of_le_of_nonneg _ (by positivity)
    rw [pow_add]
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (abs_nonneg _) h _) (by positivity)

theorem rnsl_rank (x y : ℝ) (hx : 0 ≤ x) (hxy : x ≤ y) :
    x^2 ≤ y*x := by rw [sq]; exact mul_le_mul_of_nonneg_right hxy hx

theorem rnsl_recursion (d b : ℝ) (hb : 0 ≤ b)
    (h : d^2 ≤ b^2 * (1+d)) : d ≤ b+b^2 := by
  by_contra! hn
  have h1 := mul_pos (sub_pos.mpr hn) (show 0 < d+b by nlinarith)
  nlinarith [sq_nonneg b, mul_nonneg (sq_nonneg b) hb]

theorem rnsl_unweight (s t r e : ℝ) (h : |s-t| ≤ e*(t+r)) :
    (1-e)*t-e*r ≤ s ∧ s ≤ (1+e)*t+e*r := by
  rcases abs_le.mp h with ⟨h₁,h₂⟩
  constructor <;> linarith

theorem rnsl_count (s t r e : ℝ) (he : 0 ≤ e) (ht : r ≤ t)
    (h : (1-e)*t-e*r ≤ s) : (1-2*e)*t ≤ s := by
  nlinarith [mul_le_mul_of_nonneg_left ht he]

theorem rnsl_cost :
    (41.9+27.0004-73.9998+5.07 : ℚ) < -2*0.014 ∧
    (2*5.07 : ℚ) = 10.14 ∧ (41.9+74.0002 : ℚ) < 116 := by norm_num

end B33

#print axioms B33.rnsl_gauss
#print axioms B33.rnsl_rank
#print axioms B33.rnsl_recursion
#print axioms B33.rnsl_unweight
#print axioms B33.rnsl_count
#print axioms B33.rnsl_cost
