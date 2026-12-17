import Mathlib

namespace B33

theorem bdiflat_elim {R : Type*} [CommRing R] (a b h t w u : R)
    (hr : a*t = b*h) (he : h^2*w = t^2*u) :
    h^2*(a^2*w-b^2*u) = 0 := by
  linear_combination a^2*he + u*(a*t+b*h)*hr

theorem bdiflat_line (a b h t w u : ℤ)
    (hr : a*t = b*h) (he : a^2*w = b^2*u) (ha : a ≠ 0) :
    h^2*w = t^2*u := by
  apply mul_left_cancel₀ (pow_ne_zero 2 ha)
  linear_combination h^2*he - u*(a*t+b*h)*hr

theorem bdiflat_pairs (x y : ℝ) :
    x*y ≤ (x^2+y^2)/2 := by
  nlinarith [sq_nonneg (x-y)]

theorem bdiflat_scale (h k q : ℝ) (hh : 0 < h) (hk : 0 < k) (hq : 0 < q)
    (t : ℝ) (ht : 0 < t) :
    k^2/q^2*(h^2/q+h/t)/(h*k/q)^2 = 1/q + 1/(h*t) := by
  field_simp

theorem bdiflat_budget (s x y z a c g : ℝ)
    (hx : 8499999/100000 ≤ x)
    (hy : 1099999/100000 ≤ y) (hv : y ≤ 11)
    (hz : z ≤ 1120001/10000) (hw : 1119999/10000 ≤ z)
    (hs : s ≤ 5601/100) (hl : 533/10 ≤ s)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g)
    (hG : 6*a+4*c+g < 51/10) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    d+(x-k)/2 < x ∧ 2*d > x ∧ 6*l < x ∧
    6*l < d+(x-k)/2 ∧ 2*l < k ∧
    2*p+74/10-4*l+x/2-3*k/2 < -7/100 ∧
    2*p+74/10-d-(x-k)/2 < -11 ∧
    2*p+74/10-x < -20 ∧ 2*p+74/10-4*l-k < -20 := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bdiflat_elim
#print axioms B33.bdiflat_line
#print axioms B33.bdiflat_pairs
#print axioms B33.bdiflat_scale
#print axioms B33.bdiflat_budget
