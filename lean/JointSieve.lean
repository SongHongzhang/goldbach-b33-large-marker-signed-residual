import Mathlib

namespace B33

theorem jtsv_window (a b d L : ℝ)
    (h : |a-b| ≤ d*L) : a^2 ≤ 2*b^2 + 2*d^2*L^2 := by
  have t := pow_le_pow_left₀ (abs_nonneg _) h 2
  rw [sq_abs, mul_pow] at t
  nlinarith [sq_nonneg (a-2*b)]

theorem jtsv_product {ι : Type*} (s : Finset ι) (x : ι → ℝ) (z : ℝ)
    (hz : 0 ≤ z) (h : ∀ i ∈ s, z ≤ x i) :
    z^19 * ∑ i ∈ s, x i ≤ ∑ i ∈ s, (x i)^20 := by
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i hi
  rw [show (x i)^20 = (x i)^19 * x i from pow_succ _ _]
  exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ hz (h i hi) 19) (hz.trans (h i hi))

theorem jtsv_row {ι : Type*} (s : Finset ι) (x y : ι → ℝ) (H J : ℝ)
    (h : ∑ i ∈ s, (x i)^2 ≤ H*J)
    (hy : ∀ i ∈ s, y i ≤ J) (hj : 0 ≤ J) :
    ∑ i ∈ s, (x i)^2 * y i ≤ H*J^2 := by
  calc
    _ ≤ ∑ i ∈ s, (x i)^2 * J :=
      Finset.sum_le_sum fun i hi => mul_le_mul_of_nonneg_left (hy i hi) (sq_nonneg _)
    _ ≤ H*J^2 := by rw [← Finset.sum_mul, sq, ← mul_assoc]; exact mul_le_mul_of_nonneg_right h hj

theorem jtsv_length :
    (2*85.0001-10*16.309 : ℚ) < 6.92 ∧
    (11*16.309 : ℚ) > 2*85.0001 ∧
    (21*16.309 : ℚ) > 4*85.0001 ∧
    (32*16.309 : ℚ) > 6*85.0001 ∧
    (42*16.309 : ℚ) > 8*85.0001 := by norm_num

theorem jtsv_mass :
    (19*3.94+6.92 : ℚ) = 81.78 ∧
    (3*16.3105+81.78-2*73.9998 : ℚ) < -17 ∧
    (4*16.3105+81.78-2*73.9998-84.9999/2 : ℚ) < -43 ∧
    (4*16.3105+2*(81.78-73.9998-84.9999/2) : ℚ) < -4.19 := by norm_num

theorem jtsv_cover :
    (73.9998+84.9999/2+3.94 : ℚ) > 120.439 ∧
    (4*16.3105+42*4.08-2*120.439 : ℚ) < -4.27 ∧
    (4*16.3105+64*4.55-3*120.439 : ℚ) < -4.87 ∧
    (4*16.3105+84*4.90-4*120.439 : ℚ) < -4.91 ∧
    (22*4.90-120.439 : ℚ) < -12 ∧
    (42*4.90-2*120.439 : ℚ) < -34 ∧
    (64*4.90-3*120.439 : ℚ) < -47 := by norm_num

end B33

#print axioms B33.jtsv_window
#print axioms B33.jtsv_product
#print axioms B33.jtsv_row
#print axioms B33.jtsv_length
#print axioms B33.jtsv_mass
#print axioms B33.jtsv_cover
