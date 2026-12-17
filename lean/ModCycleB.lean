import Mathlib

namespace B33

theorem bmodcycl_three (m : ℝ) (hm : 2 ≤ m) :
    (m/2)*(2/m) = 1 ∧ m*(1-(2/m)/2) = m-1 ∧
    1/(m-1)*2 + (1-1/(m-1))*(2*m) = 2*m-2 := by
  have h : 0 < m := by linarith
  have hi : 0 < m-1 := by linarith
  constructor
  · field_simp
  constructor
  · field_simp
  · field_simp
    ring

theorem bmodcycl_scalar (a b c d : ℝ)
    (h : b^2 ≤ a*c) (g : c^2 ≤ a*d) :
    b^4 ≤ a^3*d := by
  calc
    b^4 = (b^2)^2 := by ring
    _ ≤ (a*c)^2 := pow_le_pow_left₀ (sq_nonneg _) h 2
    _ = a^2*c^2 := by ring
    _ ≤ a^2*(a*d) := mul_le_mul_of_nonneg_left g (sq_nonneg _)
    _ = _ := by ring

theorem bmodcycl_mass (m l : ℝ) (hm : 2 ≤ m) :
    l/m + (2*m-2*l)/(2*m) = 1 ∧
    (m-1)*(1/(m-1)) = 1 ∧
    1/(m-1)+(m-2)/(m-1) = 1 := by
  have h : 0 < m := by linarith
  have hi : 0 < m-1 := by linarith
  repeat' first | apply And.intro | (field_simp; ring) | field_simp

theorem bmodcycl_six (f t z e c : ℝ) (ht : 0 < t)
    (hh : t ≤ z+e)
    (h : e^6 ≤ c^6*f*t^5) : t ≤ 2*z ∨ t ≤ 64*c^6*f := by
  by_cases hz : t ≤ 2*z
  · exact Or.inl hz
  right
  have h1 := pow_le_pow_left₀ ht.le (show t ≤ 2*e by linarith) 6
  apply le_of_mul_le_mul_right _ (show 0 < t^5 by positivity)
  linarith only [h1, h]

end B33

#print axioms B33.bmodcycl_three
#print axioms B33.bmodcycl_scalar
#print axioms B33.bmodcycl_mass
#print axioms B33.bmodcycl_six
