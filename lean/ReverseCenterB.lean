import Mathlib

namespace B33

theorem brvcz_var {ι : Type} [Fintype ι] (N : ι → ℝ) (q m : ℝ)
    (hn : (Fintype.card ι : ℝ) = q) (hs : ∑ i, N i = m) (hq : 0 < q) :
    q * ∑ i, (N i - m/q)^2 = q * ∑ i, (N i)^2 - m^2 := by
  simp_rw [sub_sq, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.sum_mul,
    ← Finset.mul_sum]
  rw [hs, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, hn]
  field_simp
  ring

theorem brvcz_bad (c : ℝ) (hc : 74.96 ≤ c) :
    (44+12+c)/2 < c-9 ∧ 2*(44+12+c) < 4*c-33 ∧
    44 - 4*28.99 < (-33 : ℝ) := by
  constructor
  · linarith
  constructor <;> linarith

theorem brvcz_exponents (s : ℝ) (ht : s ≤ 56) :
    let a := 129-2*s
    let c := 4*s-149
    let t := 2*s-107
    4*c+a-4*t-129 = 6*s-168 ∧
    2*c+17 < 6*s-168 ∧
    4*c-33 < 129+6*s-168 ∧ t < 6 := by
  dsimp
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem brvcz_absorb (x A b : ℝ) (h : x^2 ≤ A + b*x) :
    x^2 ≤ 2*A + b^2 := by
  nlinarith [sq_nonneg (x-b)]

theorem brvcz_repeat (m t : ℝ) (hm : 1 ≤ m) :
    6*m*t^2 + 12*m*t + 8*m ≤ 12*m*t^2 + 14*m^2 := by
  nlinarith [mul_nonneg (show 0 ≤ m by linarith) (sq_nonneg (t-1))]

end B33

#print axioms B33.brvcz_var
#print axioms B33.brvcz_bad
#print axioms B33.brvcz_exponents
#print axioms B33.brvcz_absorb
#print axioms B33.brvcz_repeat
