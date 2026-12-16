import Mathlib

namespace B33

theorem bcla_uniform {ι : Type} (s : Finset ι) (x y : ι → ℝ) (a b : ℝ)
    (hx : ∑ i ∈ s, x i = 0) (hy : ∑ i ∈ s, y i = 0) :
    (∑ i ∈ s, (a+x i)*(b+y i)) = (s.card : ℝ)*a*b + ∑ i ∈ s, x i*y i := by
  simp only [add_mul, mul_add, Finset.sum_add_distrib, ← Finset.mul_sum,
    ← Finset.sum_mul, hx, hy, Finset.sum_const, nsmul_eq_mul]
  ring

theorem bcla_cross {ι : Type} (s : Finset ι) (x y : ι → ℝ)
    (u v : ℝ) (hx : ∑ i ∈ s, x i^2 ≤ u) (hy : ∑ i ∈ s, y i^2 ≤ v) :
    (∑ i ∈ s, x i*y i)^2 ≤ u*v := by
  have h : 0 ≤ ∑ i ∈ s, x i^2 := Finset.sum_nonneg fun i _ => sq_nonneg _
  exact (Finset.sum_mul_sq_le_sq_mul_sq s x y).trans
    (mul_le_mul hx hy (Finset.sum_nonneg fun i _ => sq_nonneg _) (h.trans hx))

theorem bcla_gram (w l : ℝ) (h : w^2 = l-1) : 1+w^2 = l := by linarith

theorem bcla_balance (q j t : ℝ) (hj : 0 < j) (ht : 0 < t) :
    q*(t*(q*j^3/t)/j) = (q*j)^2 := by field_simp

theorem bcla_range :
    (85+3*11-112 : ℚ) = 6 ∧ (6 : ℚ) > 11/2 ∧
    (11-(112+6)/2 : ℚ) < -85/2 ∧ (2*11 : ℚ) < 40 ∧
    (40 : ℚ) > 26 ∧ (32 : ℚ) > 26 := by norm_num

end B33

#print axioms B33.bcla_uniform
#print axioms B33.bcla_cross
#print axioms B33.bcla_gram
#print axioms B33.bcla_balance
#print axioms B33.bcla_range
