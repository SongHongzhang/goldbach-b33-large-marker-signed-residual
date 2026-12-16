import Mathlib

namespace B33

theorem bbkvz_trim (x μ L : ℝ) (hm : 0 ≤ μ) (h : 2*μ ≤ x) (hx : L ≤ x) :
    L*x ≤ 4*(x-μ)^2 := by
  nlinarith [mul_nonneg (sub_nonneg.mpr hx) (show 0 ≤ x by linarith),
    mul_nonneg (sub_nonneg.mpr h) (show 0 ≤ 3*x-2*μ by linarith)]

theorem bbkvz_six (x y z : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z) :
    3*x*y*z ≤ x^3 + y^3 + z^3 := by
  nlinarith [mul_nonneg (show 0 ≤ x+y+z by linarith)
    (show 0 ≤ (x-y)^2+(y-z)^2+(z-x)^2 by positivity)]

theorem bbkvz_merge (v x m : ℝ) (hv : 0 ≤ v) (hx : 0 ≤ x)
    (h : x ≤ m) : x^2*v ≤ m*x*v := by
  nlinarith [mul_nonneg (sub_nonneg.mpr h) (mul_nonneg hx hv)]

theorem bbkvz_absorb (x z : ℝ) :
    z^2*x^2 ≤ x^4/4+z^4 ∧ z^3*x ≤ x^4/4+3*z^4/4 := by
  constructor
  · nlinarith [sq_nonneg (x^2-2*z^2)]
  · nlinarith [sq_nonneg (x^2-z^2), sq_nonneg (z*(x-z))]

theorem bbkvz_powers (s : ℝ) (hs : 55.99 ≤ s) (ht : s ≤ 56) :
    let c := 4*s-149
    let f := 3*(s-27)-85
    let r := 3*(s-16)-85-22
    0 < f ∧ 12 < r ∧ r ≤ 13 ∧
    c+r+(c+f) ≤ 6*s-168-3 ∧
    (4/3)*(c+26) < 6*s-168-3 ∧ c+39 < 6*s-168-3 := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bbkvz_trim
#print axioms B33.bbkvz_six
#print axioms B33.bbkvz_merge
#print axioms B33.bbkvz_absorb
#print axioms B33.bbkvz_powers
