import Mathlib

namespace B33

theorem bspnz_level {F : Type*} [Field F] (x y z a b : F) :
    (x-y)*a+(y-z)*b = 0 ↔ (x-z)*a = (y-z)*(a-b) := by
  constructor <;> intro h <;> linear_combination h

theorem bspnz_max {ι : Type} (s : Finset ι) (f g : ι → ℝ) (L d : ℝ)
    (hl : 0 ≤ L) (h : ∀ i ∈ s, f i ≤ L*g i)
    (k : ∑ i ∈ s, g i ≤ d) :
    ∑ i ∈ s, f i ≤ L*d := by
  apply (Finset.sum_le_sum h).trans
  rw [← Finset.mul_sum]
  exact mul_le_mul_of_nonneg_left k hl

theorem bspnz_sparse (x y a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    2*(x*a)*(y*b) ≤ (x*a)^2+(y*b)^2 ∧ 0 ≤ a*b := by
  exact ⟨by nlinarith [sq_nonneg (x*a-y*b)],mul_nonneg ha hb⟩

theorem bspnz_endpoint (M P r L : ℝ) :
    (M^3*P*r^2)*(M*P*L^2)=(M^2*P*r*L)^2 ∧
    (M*P*L)*(M^3*P*r^2*L)=(M^2*P*r*L)^2 := by
  constructor <;> ring

theorem bspnz_double (M P r L : ℝ) :
    M*r*M*(P*L+M*P^2*r) = M^2*P*r*(L+M*P*r) ∧
    M^2*P*(M*P*r^2)*(M*L^2+M*P*r*M*L) =
      (M^2*P*r)^2*(L^2+M*P*r*L) := by
  constructor <;> ring

theorem bspnz_budget (x r w c : ℝ) (h : x^2 ≤ w+c*r*(x+r)) :
    x^2 ≤ 2*w+(c^2+2*c)*r^2 := by
  nlinarith [sq_nonneg (x-c*r)]

end B33

#print axioms B33.bspnz_level
#print axioms B33.bspnz_max
#print axioms B33.bspnz_sparse
#print axioms B33.bspnz_endpoint
#print axioms B33.bspnz_double
#print axioms B33.bspnz_budget
