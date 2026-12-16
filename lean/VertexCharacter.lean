import Mathlib

namespace B33

theorem vrch_moment {ι : Type*} (s : Finset ι) (r : ι → ℝ)
    (M : ℝ) (hr : ∀ i ∈ s, 0 ≤ r i) (hm : ∀ i ∈ s, r i ≤ M) :
    ∑ i ∈ s, (r i)^2 ≤ M * ∑ i ∈ s, r i := by
  rw [Finset.mul_sum]
  exact Finset.sum_le_sum fun i hi => by
    rw [sq]
    exact mul_le_mul_of_nonneg_right (hm i hi) (hr i hi)

theorem vrch_tail {ι : Type*} (s : Finset ι) (r : ι → ℝ)
    (t : ℝ) (ht : 0 ≤ t) (hr : ∀ i ∈ s, t ≤ r i) :
    (s.card : ℝ) * t^22 ≤ ∑ i ∈ s, (r i)^22 := by
  simpa using (Finset.sum_le_sum (s := s) fun i hi =>
    pow_le_pow_left₀ ht (hr i hi) 22)

theorem vrch_pair {ι : Type*} (s : Finset ι) (a b : ι → ℝ)
    (X : ℝ) (ha : ∑ i ∈ s, (a i)^2 ≤ X) (hb : ∑ i ∈ s, (b i)^2 ≤ X) :
    ∑ i ∈ s, |a i * b i| ≤ X := by
  have h : ∑ i ∈ s, 2 * |a i*b i| ≤ ∑ i ∈ s, ((a i)^2 + (b i)^2) := by
    apply Finset.sum_le_sum
    intro i _
    rw [abs_mul]
    nlinarith [sq_nonneg (|a i|-|b i|), sq_abs (a i), sq_abs (b i)]
  rw [← Finset.mul_sum, Finset.sum_add_distrib] at h
  linarith

theorem vrch_match (a c x y : ℤ)
    (hx : x^2 = 1) (hy : y^2 = 1)
    (hac : x*a = y*c) : a^2 = c^2 := by
  have h := congrArg (fun t : ℤ => t^2) hac
  rw [mul_pow, mul_pow, hx, hy, one_mul, one_mul] at h
  exact h

theorem vrch_cost :
    (11*16.299-2*85.0001 : ℚ) > 9 ∧
    (4*16.3105-84.9999 : ℚ) < -19.75 ∧
    (3*16.3105-84.9999+22*1.45 : ℚ) < -4.16 ∧
    (3.5*16.3105-1.5*84.9999+44*1.45 : ℚ) < -6.6 ∧
    (4*16.3105-2*84.9999+66*1.45 : ℚ) < -9.05 ∧
    (16.299-4*5.07 : ℚ) > -3.99 := by norm_num

end B33

#print axioms B33.vrch_moment
#print axioms B33.vrch_tail
#print axioms B33.vrch_pair
#print axioms B33.vrch_match
#print axioms B33.vrch_cost
