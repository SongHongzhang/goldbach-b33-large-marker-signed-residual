import Mathlib

namespace B33

theorem rmo_pair (a b A C : ℂ) :
    (a-b)*(A+C) + ((a-b)*A+(b-a)*C) = 2*(a-b)*A ∧
    (a-b)*(A+C) - ((a-b)*A+(b-a)*C) = 2*(a-b)*C := by
  constructor <;> ring

theorem rmo_norm (d A C : ℂ) :
    2*‖d‖*‖A‖ ≤ ‖d‖*‖A+C‖ + ‖d*A-d*C‖ := by
  have h := norm_add_le (d*(A+C)) (d*A-d*C)
  rw [show d*(A+C)+(d*A-d*C) = 2*d*A by ring, norm_mul, norm_mul,
    norm_mul, Complex.norm_ofNat] at h
  exact h

theorem rmo_column (x y z h t a b c : ℝ) :
    a*(x*z)+b*z = (b+x*a)*z ∧ a*t+b*y+c = c+y*b+t*a ∧
    a*(z*h) = h*z*a := by
  constructor
  · ring
  constructor <;> ring

theorem rmo_product (S : Finset ℂ) (a x : ℂ) :
    (∏ s ∈ S, (x-s)/(a-s)) = if x ∈ S then 0 else ∏ s ∈ S, (x-s)/(a-s) := by
  split
  next h => exact Finset.prod_eq_zero h (by simp)
  next => rfl


theorem rmo_one (S : Finset ℂ) (a : ℂ) (ha : a ∉ S) :
    (∏ s ∈ S, (a-s)/(a-s)) = 1 := by
  apply Finset.prod_eq_one
  intro s hs
  apply div_self
  exact sub_ne_zero.mpr (by rintro rfl; contradiction)

theorem rmo_gap (x : ℝ) (j : ℕ) (hx : x ≤ 1) (hj : 0 < j) :
    1 ≤ |x - 2*j| := by
  have : (1:ℝ) ≤ j := by exact_mod_cast hj
  linarith [neg_le_abs (x-2*j)]

theorem rmo_budget :
    3*(187:ℚ)/2 + 27 + 5/2 < 311 ∧
    (85.0001:ℚ)+74.0002/2+311+11+60 < 510 ∧
    13*(6.2:ℚ) > 3*(27-1.9) - 0.21 := by
  norm_num

end B33

#print axioms B33.rmo_pair
#print axioms B33.rmo_norm
#print axioms B33.rmo_column
#print axioms B33.rmo_product
#print axioms B33.rmo_one
#print axioms B33.rmo_gap
#print axioms B33.rmo_budget
