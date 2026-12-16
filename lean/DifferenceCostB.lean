import Mathlib

namespace B33

theorem bdcfz_swap (a b c d : ℤ) :
    a - b = c - d ↔ a + d = c + b := by omega

theorem bdcfz_affine (d r m q : ℝ) (hd : d ≤ r) (hr : 0 ≤ r)
    (hm : 0 ≤ m) (h : m ≤ q) :
    min (d*m^2) (q*r*m) = d*m^2 := by
  apply min_eq_left
  nlinarith [mul_le_mul_of_nonneg_right hd (sq_nonneg m),
    mul_le_mul_of_nonneg_right h (mul_nonneg hr hm)]

theorem bdcfz_term (x y z a b c d q : ℝ) (hx : x ≤ d*a*b)
    (hy : x ≤ q*a*c) (hz : a ≤ y) (ht : a ≤ d*z)
    (hd : 0 ≤ d) (hb : 0 ≤ b) (hc : 0 ≤ c) (hq : 0 ≤ q) :
    x ≤ d * min (y*b) (q*z*c) := by
  rw [mul_min_of_nonneg _ _ hd]
  apply le_min
  · nlinarith [mul_le_mul_of_nonneg_right hz (mul_nonneg hd hb)]
  · nlinarith [mul_le_mul_of_nonneg_right ht (mul_nonneg hq hc)]

theorem bdcfz_dual {ι : Type} (s : Finset ι) (x y : ι → ℝ)
    (d m : ℝ) (hd : 0 < d)
    (h : d^2*m ≤ ∑ i ∈ s, x i) (hf : ∀ i ∈ s, x i ≤ d*y i) :
    d*m ≤ ∑ i ∈ s, y i := by
  have e := h.trans (Finset.sum_le_sum hf)
  rw [← Finset.mul_sum] at e
  apply le_of_mul_le_mul_left _ hd
  nlinarith

theorem bdcfz_gap (s : ℝ) (lo : 55.99 ≤ s) (hi : s ≤ 56) :
    let a := 129-2*s
    let c := 4*s-149
    let t := 2*s-107
    25.59 < 2*a ∧ 23.9 < 2*a ∧ 85-c ≥ 10 ∧
    44+(1+c)/2 ≤ 82 ∧
    2*a-(686-12*s) = 4*t ∧ 19.92 ≤ 4*t ∧ 4*t ≤ 20 ∧
    2*a-4*t-(85-c) = 452-8*s := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bdcfz_swap
#print axioms B33.bdcfz_affine
#print axioms B33.bdcfz_term
#print axioms B33.bdcfz_dual
#print axioms B33.bdcfz_gap
