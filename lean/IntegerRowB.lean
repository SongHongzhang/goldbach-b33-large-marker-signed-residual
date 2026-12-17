import Mathlib

namespace B33

theorem bhwint_norm (q h k l : ℝ) (hh : h ≠ 0) (hk : k ≠ 0) (hl : l ≠ 0) :
    q*k/(h*k^2*l^2)^2 = q/(h*k)/(h*k^2*l^4) := by field_simp

theorem bhwint_pair (x y : ℝ) : 2*x*y ≤ x^2+y^2 := by nlinarith [sq_nonneg (x-y)]

theorem bhwint_split (a c t j : ℤ) :
    (a*t)^2*(c^2*j) = (c*t)^2*(a^2*j) := by ring

theorem bhwint_num (a c u v i r : ℤ) : a*u*r-c*i*v = -(c*v*i-a*r*u) := by ring

theorem bhwint_lift (h h' w w' x y : ℤ) (he : h'*x = h*y) :
    x^2*(h^2*w-h'^2*w') = h^2*(x^2*w-y^2*w') := by
  linear_combination -w'*(h'*x+h*y)*he

theorem bhwint_window (s x y z a c g : ℝ)
    (hx : 8499999/100000 ≤ x) (hy : 1099999/100000 ≤ y)
    (hz : z ≤ 1120001/10000) (hS : s ≤ 5601/100)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g) :
    let p := 2*s-x-8*a-6*c-2*g
    let h := x+2*y-2*a-c-g-s
    let l := y-a-c-g
    let k := s+x+y-z
    p+x-h-k-2*l-g < -97/100 ∧ p+x-h-k+(x-h)/2-k < -198/100 := by
  dsimp
  constructor <;> linarith

end B33

#print axioms B33.bhwint_norm
#print axioms B33.bhwint_pair
#print axioms B33.bhwint_split
#print axioms B33.bhwint_num
#print axioms B33.bhwint_lift
#print axioms B33.bhwint_window
