import Mathlib

namespace B33

theorem bshcb_reverse {α : Type*} (x y a b : α) (h : a ≠ b)
    (ha : a=x ∨ a=y) (hb : b=x ∨ b=y) :
    (a=x ∧ b=y) ∨ (a=y ∧ b=x) := by
  rcases ha with h₁|h₁ <;> rcases hb with h₂|h₂ <;> grind

theorem bshcb_cov (a b : ℝ) :
    (a+b)^2 ≤ 2*(a^2+b^2) := by nlinarith [sq_nonneg (a-b)]

theorem bshcb_center {I : Type*} [Fintype I] (f : I → ℝ) (u : ℝ)
    (h : ∑ i, f i = Fintype.card I * u) :
    ∑ i, (f i-u)^2 ≤ ∑ i, (f i)^2 := by
  simp_rw [sub_sq]
  rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.sum_mul,
    ← Finset.mul_sum, h, Finset.sum_const, nsmul_eq_mul, Finset.card_univ]
  nlinarith [mul_nonneg (Nat.cast_nonneg (α := ℝ) (Fintype.card I)) (sq_nonneg u)]

theorem bshcb_real (a b : ℂ) :
    (a * star b + star a * b).re = 2 * (a.re*b.re + a.im*b.im) := by
  simp [Complex.mul_re]
  ring

theorem bshcb_ranges (s : ℝ) (hs : 5599/100 ≤ s) (ht : s ≤ 56) :
    let p := 4*s-149
    85/2-p ≤ -3246/100 ∧
    85/2-p+4*(2*s-107) ≤ -25/2 ∧
    3*(129-2*s)+2*p-4*(2*s-107)=517-6*s := by
  dsimp
  refine ⟨?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bshcb_reverse
#print axioms B33.bshcb_cov
#print axioms B33.bshcb_center
#print axioms B33.bshcb_real
#print axioms B33.bshcb_ranges
