import Mathlib

namespace B33

theorem bsqpath_cancel (x y z t : ℝ) :
    (x-y)*t+(y-z)*t=(x-z)*t := by ring

theorem bsqpath_weight (w h p d : ℝ) (hw : 0 < w) (hh : 0 < h)
    (hp : 0 < p) (hd : h*d/w ≤ p) : d/p ≤ w/h := by
  rw [div_le_div_iff₀ hp hh]
  rw [div_le_iff₀ hw] at hd
  nlinarith

theorem bsqpath_mix (a b : ℝ) : 2*a*b ≤ a^2+b^2 := by nlinarith [sq_nonneg (a-b)]

theorem bsqpath_square (h k l q p : ℝ)
    (hh : 0 < h) (hk : 0 < k) (hl : 0 < l) (hq : 0 < q) (hp : 0 < p) :
    let w := h^2*k^2/q
    let u := h*k^3*l^2/(p*q)
    (w/h)^2*l^4*(h^2*l^4*k)/u^4 = q^2*p^4/k^7 ∧
    w^3/h^2*l^8*(h^2*l^4*k)/u^6 = q^3*p^6/k^11 := by
  dsimp
  constructor <;> field_simp

theorem bsqpath_window
    (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g)
    (_hm : 6*a+4*c+g < 5.1) :
    let k := s+x+y-z
    let p := 2*s-x-8*a-6*c-2*g
    2*x+4*p-7*k < -1.98 ∧ 3*x+6*p-11*k < -22.98 ∧
    3*x+6*p-11*k+11.4+x/2-k < -9.08 := by
  dsimp
  repeat' first | apply And.intro | linarith

end B33

#print axioms B33.bsqpath_cancel
#print axioms B33.bsqpath_weight
#print axioms B33.bsqpath_mix
#print axioms B33.bsqpath_square
#print axioms B33.bsqpath_window
