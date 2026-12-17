import Mathlib

namespace B33

theorem bblockrep_cap (m d a : ℝ) (hm : 0 < m) (hd : 0 < d) (ha : 0 ≤ a) :
    a/(1+m*a/d) ≤ d/m := by
  rw [div_le_div_iff₀ (by positivity) hm]
  field_simp
  nlinarith

theorem bblockrep_trace (q r s t d m n : ℝ) (ht : 0 ≤ t)
    (hr : r ≤ d^2/m) (hs : s ≤ d^2/n) :
    q+r+s-t ≤ max 0 q + d^2/m + d^2/n := by
  linarith [le_max_right (0 : ℝ) q]

theorem bblockrep_dim (m n h : ℝ) (hm : 0 < m) (hn : 0 < n)
    (ha : m ≤ h) (hb : n ≤ h) :
    (m*n)^2*(1/m+1/n) ≤ 2*h^2*n := by
  have hh : 0 < h := by linarith
  calc
    _ = m*n*(m+n) := by field_simp; ring
    _ ≤ h*n*(2*h) := mul_le_mul (by gcongr) (by linarith)
      (by positivity) (by positivity)
    _ = _ := by ring

theorem bblockrep_layer (u x : ℝ) (hu : 0 < u) (hx : u ≤ x) :
    x^2*(u^3/x^3) ≤ u^2 := by
  have : 0 < x := by linarith
  field_simp
  exact hx

theorem bblockrep_budget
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
    let w := z₀ + 2*l - 2*n/3
    w - 2*9.2 < -0.009 ∧ w-l - 2*3.7 < -0.009 ∧ w-2*l < -3.6 := by
  dsimp
  repeat' first | constructor | linarith

end B33

#print axioms B33.bblockrep_cap
#print axioms B33.bblockrep_trace
#print axioms B33.bblockrep_dim
#print axioms B33.bblockrep_layer
#print axioms B33.bblockrep_budget
