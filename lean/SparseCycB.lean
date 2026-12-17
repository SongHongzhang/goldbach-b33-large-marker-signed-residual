import Mathlib

namespace B33

theorem bspcycle_interp (s p u v x : ℝ) (hs : 0 < s)
    (h : x^3 ≤ s*p*u*v) : x^3/s ≤ p*u*v := by
  rw [div_le_iff₀ hs]
  linarith

theorem bspcycle_sparse (l s p : ℝ) (hs : 0 < s) :
    (l^2/s)^6*(l^4*s*p)^2*(l^4/s) = l^24*p^2/s^5 := by
  field_simp

theorem bspcycle_weight (a b c d : ℝ) :
    4*a*b*c*d ≤ a^4+b^4+c^4+d^4 := by
  nlinarith only [sq_nonneg (a*b-c*d), sq_nonneg (a^2-b^2), sq_nonneg (c^2-d^2)]

theorem bspcycle_fejer (r l b : ℝ) (h : 0 ≤ b) (hh : b ≤ 12)
    (hl : 2*l ≥ r+4.8) (h2 : 2*l ≥ 2*r+2.4)
    (hl' : 4*l ≥ 3*r+12) :
    min (2*l) (r+4*b/5) + min (2*l) (2*r+3*b/5) - b ≥ 3*r := by
  rw [min_def, min_def]
  split_ifs <;> linarith

theorem bspcycle_budget
    (s x y z a c g t : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g)
    (_hm : 6*a+4*c+g < 5.1) (_ht : 10.6 ≤ t) (_ht' : t ≤ 11.4) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    let v := x+2*p-d-2*k
    let r := d/2+v-(d+2*l)/3+0.05
    d+k-t < x-4 ∧ r < 9.3 ∧ r+4.8 < 2*l ∧ 2*r+2.4 < 2*l ∧ 3*r+12 < 4*l ∧
    10*r < 2*d+2*k-2*t-x+(10*t-x) ∧ 10*r < 2*d+2*k-2*t-x+2*l ∧
    10*r < 5*d/2+k-t-x+(10*t-x) ∧ 10*r < 5*d/2+k-t-x+2*l := by
  dsimp
  repeat' first | apply And.intro | linarith

end B33

#print axioms B33.bspcycle_interp
#print axioms B33.bspcycle_sparse
#print axioms B33.bspcycle_weight
#print axioms B33.bspcycle_fejer
#print axioms B33.bspcycle_budget
