import Mathlib

namespace B33

theorem bfourcols_square (a b c d r : ℚ)
    (hb : b ≠ 0) (hc : c ≠ 0) (h : (a/b)/(c/d) = r^2) :
    a*b*c*d = (b*c*r)^2 := by
  field_simp at h
  linear_combination b*c*h

theorem bfourcols_scale (x k q f : ℝ)
    (hx : 0 < x) (hk : 0 < k) (hq : 0 < q) :
    (x^3*f/q)/(x^4*k^2/q) = f/(x*k^2) := by
  field_simp

theorem bfourcols_group (I : Type*) [Fintype I] (m : I → ℝ) (k : ℝ)
    (hm : ∀ i, 0 ≤ m i) (hk : ∀ i, m i ≤ k) :
    ∑ i, (m i)^2 ≤ k*∑ i, m i := by
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i _
  rw [sq]
  exact mul_le_mul_of_nonneg_right (hk i) (hm i)

theorem bfourcols_pair (u v w : ℝ) (hu : 0 ≤ u) (hv : 0 ≤ v)
    (hw : w^2 ≤ u*v) : 2*|w| ≤ u+v := by
  nlinarith [sq_nonneg (u-v), sq_abs w, abs_nonneg w]

theorem bfourcols_budget (u v : ℝ) (hu : u < -16.29) (hv : v < -1.78) :
    u+16.2 < -0.09 ∧ v+1.7 < -0.08 := by
  constructor <;> linarith

end B33

#print axioms B33.bfourcols_square
#print axioms B33.bfourcols_scale
#print axioms B33.bfourcols_group
#print axioms B33.bfourcols_pair
#print axioms B33.bfourcols_budget
