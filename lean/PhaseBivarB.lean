import Mathlib

namespace B33

theorem bphbiv_det (x y z t k l w r : ℚ) :
    (w*x^2+k)*(r*t^2+l)*y*z-(r*y^2+k)*(w*z^2+l)*x*t =
    (x*t-y*z)*(x*y*z*t*w*r-k*l)+(l*x*y-k*z*t)*(x*z*w-y*t*r) := by ring

theorem bphbiv_product (u v x y z t k l w r : ℚ)
    (h : u*(x*y*z*t*w*r-k*l)+v*(x*z*w-y*t*r)=0) :
    (u*x*y*z*t*w-v*y*t)*(u*x*y*z*t*r+v*x*z) = x*y*z*t*(k*l*u^2-v^2) := by
  linear_combination u*x*y*z*t*h

theorem bphbiv_square (x y z t k l : ℚ) :
    (l*x*y-k*z*t)^2-k*l*(x*t-y*z)^2=(l*x^2-k*z^2)*(l*y^2-k*t^2) := by ring

theorem bphbiv_ratio (x y z t w r : ℚ) (h : x*t=y*z) (g : x*z*w=y*t*r) :
    z*(x^2*w-y^2*r)=0 := by
  linear_combination x*g+y*r*h

theorem bphbiv_range (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hr : 8*a+6*c+2*g+(56-s)/2 < 96/10) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    2*p-2*k+57/10 < -20 ∧ 2*p-k-2*l+57/10 < -2 ∧
    2*p+268/10-d-30 < -14/100 ∧ 2*p+57/10-d-30 < -21 ∧ 619/100 < l := by
  dsimp
  repeat' first | constructor | linarith

end B33

#print axioms B33.bphbiv_det
#print axioms B33.bphbiv_product
#print axioms B33.bphbiv_square
#print axioms B33.bphbiv_ratio
#print axioms B33.bphbiv_range
