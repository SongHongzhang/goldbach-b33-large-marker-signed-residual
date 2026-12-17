import Mathlib

namespace B33

theorem bdivre_union (a b c d : ℝ) :
    1-(1-a)*(1-b)*(1-c)*(1-d) =
    a+(1-a)*b+(1-a)*(1-b)*c+(1-a)*(1-b)*(1-c)*d := by ring

theorem bdivre_sign {I J : Type*} [Fintype I] [Fintype J] [DecidableEq I]
    (s : J → I → ℝ) (a b : I → ℝ)
    (h : ∀ i k, ∑ j, s j i*s j k = if i=k then (Fintype.card J : ℝ) else 0) :
    ∑ j, (∑ i, a i*s j i)*(∑ k, b k*s j k) =
      (Fintype.card J : ℝ)*∑ i, a i*b i := by
  simp_rw [Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.sum_comm]
  simp_rw [show ∀ j k, a i*s j i*(b k*s j k) = a i*b k*(s j i*s j k) from
    fun j k => by ring, ← Finset.mul_sum, h]
  simp [mul_ite]
  ring

theorem bdivre_cost (x y d : ℝ) (hd : 0 ≤ d) :
    2*d*x*y ≤ d*x^2+d*y^2 := by
  nlinarith [mul_nonneg hd (sq_nonneg (x-y))]

theorem bdivre_threshold (s e : ℝ) (hs : s ≤ 56) (he : 0 < e) :
    -28+(11-(10+e)) < 85-2*s ∧
    -28+(11-(2*s-102+e))=85-2*s-e := by
  constructor <;> linarith

end B33

#print axioms B33.bdivre_union
#print axioms B33.bdivre_sign
#print axioms B33.bdivre_cost
#print axioms B33.bdivre_threshold
