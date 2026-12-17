import Mathlib

namespace B33

theorem bdualrow_am (x y : ℝ) : x*y ≤ (x^2+y^2)/2 := by
  nlinarith [sq_nonneg (x-y)]

theorem bdualrow_balance (w m n : ℝ) (hw : 0 < w) (hm : 0 < m) (hn : 0 < n) :
    ((w*m/n) * (m*n)) = w*m^2 := by field_simp

theorem bdualrow_reduce (q h k l : ℝ) (hq : 0 < q) (hh : 0 < h)
    (hk : 0 < k) (hl : 0 < l) :
    (h^2*k^2/q*l)*(k^2*q*l/k^2)/(h^2*k^2/q*l)^2 = (q/(h*k))^2 := by
  field_simp

theorem bdualrow_mom (h k q l t : ℝ) (hh : 0 < h) (hk : 0 < k)
    (hq : 0 < q) (hl : 0 < l) (ht : 0 < t) :
    (h^2*k^2/q*l/t)*(k^2*t*(q*l)/k^2) = (h*k*l)^2 := by field_simp

theorem bdualrow_budget (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    let t := d+3*k+2*l-x-p
    let n := d+2*l
    let f := 2*d+4*k+4*l-x
    let r := d+k-x
    4*(f-l)-3*n-8*t < -23 ∧ 4*(f-r)-3*n-8*t < -6 ∧
    d+l < x-19 := by
  dsimp
  repeat' first | constructor | linarith

end B33

#print axioms B33.bdualrow_am
#print axioms B33.bdualrow_balance
#print axioms B33.bdualrow_reduce
#print axioms B33.bdualrow_mom
#print axioms B33.bdualrow_budget
