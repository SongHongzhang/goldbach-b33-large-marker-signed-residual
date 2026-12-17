import Mathlib

namespace B33

theorem bmxpz_cs {ι : Type} (s : Finset ι) (x y : ι → ℝ)
    (a b : ℝ) (h : ∑ i ∈ s, (x i)^2 ≤ a) (k : ∑ i ∈ s, (y i)^2 ≤ b) :
    (∑ i ∈ s, x i*y i)^2 ≤ a*b := by
  have hx : 0 ≤ ∑ i ∈ s, (x i)^2 := by positivity
  exact (Finset.sum_mul_sq_le_sq_mul_sq s x y).trans
    (mul_le_mul h k (by positivity) (hx.trans h))

theorem bmxpz_degree (w d v : ℝ) (h : 0 ≤ w) (k : w ≤ d) :
    w^2*v^2 ≤ d*w*v^2 := by
  exact mul_le_mul_of_nonneg_right (by nlinarith) (sq_nonneg v)

theorem bmxpz_mixed (M P A T r : ℝ) (h : A^2 ≤ M*T) :
    (P*A)*(P*r*(M^2*r*A)) ≤ M^3*P^2*r^2*T := by
  have e : 0 ≤ M^2*P^2*r^2 := by positivity
  nlinarith [mul_le_mul_of_nonneg_left h e]

theorem bmxpz_last (M P T r : ℝ) :
    (M*r)^2*(M*P)*(P*T) = M^3*P^2*r^2*T ∧
    (M*r)*(P*r)*M^2*P = M^3*P^2*r^2 := by
  constructor <;> ring

theorem bmxpz_normal {F : Type*} [Field F] (x y z w a b : F) :
    (x-z)*a+(y-w)*b = 0 ↔ x*a+y*b = z*a+w*b := by
  constructor <;> intro h <;> linear_combination h

theorem bmxpz_scale (s u : ℝ) (hi : s ≤ 56) (hu : u < 1) :
    2*(11-u) > 4*(2*s-107) ∧ (33+12+(4*s-149))/2 ≤ 60 := by
  constructor <;> linarith

end B33

#print axioms B33.bmxpz_cs
#print axioms B33.bmxpz_degree
#print axioms B33.bmxpz_mixed
#print axioms B33.bmxpz_last
#print axioms B33.bmxpz_normal
#print axioms B33.bmxpz_scale
