import Mathlib

namespace B33

theorem blrkz_deviation (m c : ℝ) :
    m^2 = (m-c)^2 + 2*c*(m-c) + c^2 := by ring

theorem blrkz_eighth (x y z w : ℝ) :
    4 * (x*y*z*w)^2 ≤ x^8+y^8+z^8+w^8 := by
  nlinarith [sq_nonneg (x^4-y^4), sq_nonneg (z^4-w^4),
    sq_nonneg (x^2*y^2-z^2*w^2)]

theorem blrkz_trace (x y : ℝ) (a b : ℝ) (ha : x ≤ a) (hb : y ≤ b)
    (hx : 0 ≤ x) (hy : 0 ≤ y) : (x+y)^2 ≤ 2*(a^2+b^2) := by
  nlinarith [sq_nonneg (a-b)]

theorem blrkz_dual (p x y : ℝ) (hx : p ≤ x) (hy : p ≤ y) : p ≤ min x y :=
  le_min hx hy

theorem blrkz_budget (s : ℚ) (hs : 54.5 ≤ s) (ht : s ≤ 56) :
    let k := s-16
    let m := 129-2*s
    let p := 4*k-85
    4*k < 2*85 ∧ 44 < p ∧ p ≤ 75 ∧
    m+44+p ≤ 2*p-5 ∧
    4*(k-11)+44=4*k ∧
    2*p+85-44=8*k-85-44 ∧
    p-85 ≤ -10 := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.blrkz_deviation
#print axioms B33.blrkz_eighth
#print axioms B33.blrkz_trace
#print axioms B33.blrkz_dual
#print axioms B33.blrkz_budget
