import Mathlib

namespace B33

theorem bedgenrg_diag (x y : ℝ) : 2*x*y ≤ x^2+y^2 := by nlinarith [sq_nonneg (x-y)]

theorem bedgenrg_mom (R S q k : ℝ)
    (hr : 0 < R) (hs : 0 < S) (hk : 0 < k) :
    (R/S)/R^2*S*R*(q*k^2+k^4)/k^4=q/k^2+1 ∧
    (R/S)^5/R^6*S*R*(q*k^6+k^12)/k^12=(q/k^6+1)/S^4 := by
  constructor <;> field_simp

theorem bedgenrg_holder (d x y : ℝ) :
    (d^2)^4*d^4*(x^2)^3*(y^6) = d^12*(x*y)^6 := by ring

theorem bedgenrg_norm (e j d x y : ℝ) (he : 0 < e) :
    (e*j)^4*e^4*(d*x)^3*(d*y)/e^12 = (d*j/e)^4*x^3*y := by
  field_simp

theorem bedgenrg_budget (u : ℝ) (_hlow : 142/10 ≤ u)
    (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    let f := x-2*d-k+u
    let w := x-5*d/2
    d+2*l < x-9 ∧ 2*k < x-4 ∧ x-6*u < -1/10 ∧ p-u-2*l < -9 ∧
    p-u+f/3+(x-2*k)/4 < -14/100 ∧ p-u+w/3+(x-2*k)/4 < -8/100 := by
  dsimp
  repeat' first | constructor | linarith

end B33

#print axioms B33.bedgenrg_diag
#print axioms B33.bedgenrg_mom
#print axioms B33.bedgenrg_holder
#print axioms B33.bedgenrg_norm
#print axioms B33.bedgenrg_budget
