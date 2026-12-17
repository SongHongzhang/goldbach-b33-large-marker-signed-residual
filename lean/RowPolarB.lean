import Mathlib

namespace B33

theorem brpolar_tail (x y : ℝ) (hx : 2 ≤ x) (hy : y ≤ 1) :
    2*x ≤ x^2 ∧ x^2 ≤ 4*(x-y)^2 := by
  constructor
  · nlinarith
  · have ha : x ≤ 2*(x-y) := by linarith
    nlinarith [mul_nonneg (sub_nonneg.mpr ha) (show 0 ≤ 2*(x-y)+x by linarith)]

theorem brpolar_split (a b c : ℝ) : (a+b+c)^2 ≤ 3*(a^2+b^2+c^2) := by
  nlinarith [sq_nonneg (a-b),sq_nonneg (a-c),sq_nonneg (b-c)]

theorem brpolar_absorb (e a b : ℝ) (_he : 0 ≤ e) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (h : e^2 ≤ a*b) : 2*e ≤ a+b := by nlinarith [sq_nonneg (a-b)]

theorem brpolar_norm (h k l t q b : ℝ)
    (hh : 0 < h) (hk : 0 < k) (hl : 0 < l) (hq : 0 < q)
    (ht : 0 < t) (hb : 0 < b) :
    (h^2*k^2/q)*(k*l^2/t)/(h^2*k^3*l^4/(q*b))=b/(t*l^2) := by
  field_simp

theorem brpolar_budget (u : ℝ) (_hlow : 55/10 ≤ u)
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
    let f := 2*d+4*k+4*l-x
    let n := d+2*l
    let t := d+3*k+2*l-x-p
    let z₀ := 2*f-n-4*t
    p-u-2*l < -4/10 ∧ z₀-4*l < 11/10 ∧
    z₀-4*l-2 < -9/10 ∧ z₀-d+1 < -4 := by
  dsimp
  repeat' first | constructor | linarith

end B33

#print axioms B33.brpolar_tail
#print axioms B33.brpolar_split
#print axioms B33.brpolar_absorb
#print axioms B33.brpolar_norm
#print axioms B33.brpolar_budget
