import Mathlib

namespace B33

theorem bscalband_ratio (h k l q b : ℝ)
    (hh : 0 < h) (hk : 0 < k) (hl : 0 < l) (hq : 0 < q) (hb : 0 < b) :
    (h^2*k^4/q)^2/(h*(h*k^3*l^2/(q*b))^4) = q^2*b^4/(h*k^4*l^8) := by
  field_simp

theorem bscalband_repeat (a r s : ℝ) (ha : 0 ≤ a) (h : a ≤ r) (hs : 0 ≤ s) :
    a^2*s ≤ r*a*s := by
  rw [sq]
  gcongr

theorem bscalband_mix (x y : ℝ) :
    2*x*y ≤ x^2+y^2 := by nlinarith [sq_nonneg (x-y)]

theorem bscalband_both (r s x y : ℝ) (hs : 0 ≤ s) (hx : 0 ≤ x)
    (ha : x ≤ r) (hb : y ≤ s) :
    x*y ≤ r*s := by
  exact (mul_le_mul_of_nonneg_left hb hx).trans (mul_le_mul_of_nonneg_right ha hs)

theorem bscalband_budget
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
    let v := 2*x+4*p-d-4*k-8*l
    v+2*(10.4+11*a+7.5*c-g/2) < -0.14 ∧
    v+2*(4*l-(d+2*l)/3) < 18.4 := by
  dsimp
  repeat' first | constructor | linarith

end B33

#print axioms B33.bscalband_ratio
#print axioms B33.bscalband_repeat
#print axioms B33.bscalband_mix
#print axioms B33.bscalband_both
#print axioms B33.bscalband_budget
