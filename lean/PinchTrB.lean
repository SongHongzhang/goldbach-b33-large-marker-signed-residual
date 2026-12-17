import Mathlib

namespace B33

theorem bpinchtr_split (r a b x y : ℝ)
    (hab : a+b=r) (ha : (r-2)*x=a-2) (hb : (r-2)*y=b-2) :
    (r-2)*(x+y)=r-4 ∧ 2*(1-x)+r*x=a ∧ 2*(1-y)+r*y=b := by
  constructor
  · linear_combination ha+hb+hab
  constructor <;> linarith

theorem bpinchtr_absorb (X Z F c : ℝ) (hx : 0 < X)
    (h : X^5 ≤ Z+c*F*X^4) :
    X^5 ≤ 2*Z ∨ X ≤ 2*c*F := by
  by_cases ht : X ≤ 2*c*F
  · exact Or.inr ht
  have h' := mul_lt_mul_of_pos_right (lt_of_not_ge ht) (pow_pos hx 4)
  left
  linarith

theorem bpinchtr_powers (I : Type*) [Fintype I] (s : I → ℝ)
    (R : ℝ) (h : ∀ i, (s i)^2 ≤ R) :
    ∑ i, (s i)^12 ≤ R^5*∑ i, (s i)^2 := by
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i _
  have h' := mul_le_mul_of_nonneg_right
    (pow_le_pow_left₀ (sq_nonneg (s i)) (h i) 5) (sq_nonneg (s i))
  simpa only [← pow_mul, ← pow_add] using h'

theorem bpinchtr_gram (l t : ℝ) (hl : 0 < l) (ht : 0 < t) :
    (l^2+l^4*t)/(1+l^4*t) ≤ 1+1/(l^2*t) := by
  rw [div_le_iff₀ (by positivity)]
  field_simp
  nlinarith [mul_pos (sq_pos_of_pos hl) ht]

theorem bpinchtr_budget (x d l : ℝ) (hx : x ≤ 85.00001)
    (hd : d ≤ 53.701) (hl : 5.8 ≤ l) :
    d+6*(-16.29+(x-d)/6) < -12.73 ∧
    d+6*(-16.29+(x-d)/6)+(d-4*l)/3 < -2.57 := by
  constructor <;> linarith

end B33

#print axioms B33.bpinchtr_split
#print axioms B33.bpinchtr_absorb
#print axioms B33.bpinchtr_powers
#print axioms B33.bpinchtr_gram
#print axioms B33.bpinchtr_budget
