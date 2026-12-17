import Mathlib

namespace B33

theorem bpband_contraction (x y z : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : y ≤ z) :
    x*y ≤ x*z ∧ 0 ≤ x*y := ⟨mul_le_mul_of_nonneg_left hz hx, mul_nonneg hx hy⟩

theorem bpband_tail (a b t : ℝ) (ha : 0 ≤ a) (hb : 0 < b) (ht : b/2 ≤ t) :
    a*t ≤ (2*a/b)*t^2 := by
  field_simp
  nlinarith [mul_le_mul_of_nonneg_left ht (mul_nonneg ha (show 0 ≤ t by linarith))]

theorem bpband_mix (d x y : ℝ) :
    (d^2)^5*d^14*(x^3)^4*y^12=d^24*(x*y)^12 := by ring

theorem bpband_norm (e j d a b : ℝ) (he : 0 < e) :
    (e*j)^5*e^14*(d*a)^4*b/e^24=(d*j*a/e)^4*(j*b/e) := by field_simp

theorem bpband_budget (u : ℝ) (_hlow : 55/10 ≤ u) (_hup : u ≤ 114/10)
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
    let cost := fun v : ℝ => p-88/10-l+(v-2*l)/12
    p-2*l-51/10 < -7/100 ∧ p-88/10-2*l < -3 ∧
    (88/10 ≤ u →
    d+k-u < x-2 ∧ cost f-l/2 < -3 ∧ cost w-l/2 < -3 ∧
    cost f+(f-k+u-2*l)/48 < -8/100 ∧ cost w+(w-k+u-2*l)/48 < -8/100 ∧
    cost f+(f-k+u+x-12*u)/48 < -8/100 ∧
    cost w+(w-k+u+x-12*u)/48 < -8/100) := by
  dsimp
  repeat' first | constructor | (intro _h8) | linarith

end B33

#print axioms B33.bpband_contraction
#print axioms B33.bpband_tail
#print axioms B33.bpband_mix
#print axioms B33.bpband_norm
#print axioms B33.bpband_budget
