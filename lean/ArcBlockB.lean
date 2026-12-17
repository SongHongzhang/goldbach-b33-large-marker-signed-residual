import Mathlib

namespace B33

theorem barcblock_peak (y j k : ℝ) (hj : 0 < j)
    (h : y ≤ (1/j)*k) : y*j ≤ k := by
  rw [← le_div_iff₀ hj]
  simpa [div_eq_mul_inv, mul_comm] using h

theorem barcblock_sign (r : ℤ) : 1+2*r ≠ 0 ∧ 1-2*r ≠ 0 := by omega

theorem barcblock_scale (u d p v h : ℝ) (hh : 0 < h) (hp : 0 < p)
    (ha : h*u*d ≤ p*v) : u*d/p ≤ v/h := by
  rw [div_le_div_iff₀ hp hh]
  linarith

theorem barcblock_mix :
    (1:ℝ)/6+2/3+1/6=1 ∧ (1:ℝ)/12+1/12+1/2 < 1 ∧
    2*(14.8:ℝ)-200+2*40.02<0 ∧ (14.8:ℝ)+1.8<16.74 := by
  norm_num

theorem barcblock_window
    (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g)
    (_hm : 6*a+4*c+g < 5.1) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let p := 2*s-x-8*a-6*c-2*g
    let l := y-a-c-g
    let a₀ := x+2*p-d-2*k
    let f := max (-10*l/3) (-(d+2*l)/3)
    let e := max 0 (max (x-3*d/2) (x+11.4-d-k))
    k < 40.02 ∧ a₀+f+e/6 < -14.88 := by
  dsimp
  constructor
  · linarith
  simp only [max_def]
  split_ifs <;> linarith

end B33

#print axioms B33.barcblock_peak
#print axioms B33.barcblock_sign
#print axioms B33.barcblock_scale
#print axioms B33.barcblock_mix
#print axioms B33.barcblock_window
