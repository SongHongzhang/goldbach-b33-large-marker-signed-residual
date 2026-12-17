import Mathlib

namespace B33

theorem bkgauss_pair (a b : ℝ) :
    3*a^4+b^4-4*a^3*b=(a-b)^2*((a+b)^2+2*a^2) ∧
    2*a^4+2*b^4-4*a^2*b^2=2*(a^2-b^2)^2 := by
  constructor <;> ring

theorem bkgauss_bound (a b : ℝ) :
    4*a^3*b ≤ 3*a^4+b^4 ∧ 4*a^2*b^2 ≤ 2*a^4+2*b^4 := by
  obtain ⟨h,g⟩ := bkgauss_pair a b
  constructor
  · have t : 0 ≤ (a-b)^2*((a+b)^2+2*a^2) := by positivity
    linarith
  · linarith [sq_nonneg (a^2-b^2)]

theorem bkgauss_sum {ι : Type*} (s : Finset ι) (f : ι → ℝ) :
    (∑ i ∈ s, f i)^2 ≤ (s.card : ℝ)*(∑ i ∈ s, f i ^ 2) := by
  simpa using Finset.sum_mul_sq_le_sq_mul_sq s (fun _ => (1:ℝ)) f

theorem bkgauss_absorb (x y : ℝ) (h : 0 ≤ x) (h' : 0 ≤ y)
    (he : x^3 ≤ 5*y*x^2) : x^3 ≤ 125*y^3 := by
  have ht : x ≤ 5*y := by
    rcases h.eq_or_lt with e | e
    · linarith
    · apply le_of_mul_le_mul_right _ (sq_pos_of_pos e)
      linarith
  calc
    x^3 ≤ (5*y)^3 := by gcongr
    _ = _ := by ring

theorem bkgauss_cost (r : ℝ) (hr : 2 ≤ r) :
    12*12*0.0008/r + 0.87/2 - 1.98/4 ≤ -0.0024 := by
  have h : 12*12*0.0008/r ≤ (0.0576:ℝ) :=
    (div_le_iff₀ (by linarith : 0 < r)).2 (by linarith)
  linarith

end B33

#print axioms B33.bkgauss_pair
#print axioms B33.bkgauss_bound
#print axioms B33.bkgauss_sum
#print axioms B33.bkgauss_absorb
#print axioms B33.bkgauss_cost
