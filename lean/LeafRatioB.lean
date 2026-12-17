import Mathlib

namespace B33

theorem bleafratio_cross (h j i w x y z : ℤ)
    (h₁ : h^2*w = j^2*x) (h₂ : h^2*y = i^2*z) :
    j^2*(x*y) = i^2*(z*w) := by
  linear_combination w*h₂ - y*h₁

theorem bleafratio_square (a b c d : ℚ) (s : ℚ) (hb : b ≠ 0)
    (hc : c ≠ 0) (h : a/b/(c/d) = s^2) :
    a*b*c*d = (b*c*s)^2 := by
  field_simp at h
  linear_combination b*c*h

theorem bleafratio_count (r s u p h : ℝ) (hr : 0 ≤ r)
    (hu : 0 ≤ u) (hs : 0 ≤ s) (hp : r*s ≤ p) (hh : r*u ≤ h) :
    r^2*(s*u) ≤ p*h := by
  calc
    _ = (r*s)*(r*u) := by ring
    _ ≤ _ := mul_le_mul hp hh (by positivity) ((by positivity : 0 ≤ r*s).trans hp)

theorem bleafratio_mix (x y z : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z) :
    x*(y+z) ≤ (Real.sqrt (x*y)+Real.sqrt (x*z))^2 := by
  rw [add_sq,Real.sq_sqrt (by positivity), Real.sq_sqrt (by positivity)]
  nlinarith [show 0 ≤ Real.sqrt (x*y)*Real.sqrt (x*z) by positivity]

theorem bleafratio_budget
    (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) :
    let d := x+2*y-2*a-c-g-s
    let u := 23.65+(51-d)/4
    6*a+4*c+g < 5.1 →
    22.9 < u ∧ u < 25 ∧ d+u < x-8 ∧ 2*u < x-34 ∧
    3*u/4 < 19 ∧ d+2*u-x < 15 ∧ 3*d/4+3*u-x < 24.21 := by
  dsimp
  intro _hr
  repeat' first | constructor | linarith

end B33

#print axioms B33.bleafratio_cross
#print axioms B33.bleafratio_square
#print axioms B33.bleafratio_count
#print axioms B33.bleafratio_mix
#print axioms B33.bleafratio_budget
