import Mathlib

namespace B33

theorem bsampjoint_self (x a m : ℝ) (ha : 0 ≤ a) (hm : 0 ≤ m)
    (h : x^2 ≤ a^2 + m*x) : x ≤ a + m := by
  by_contra! hh
  nlinarith [mul_pos (show 0 < x by linarith) (show 0 < x-m-a by linarith)]

theorem bsampjoint_four (x m : ℝ) (h : x^2 ≤ m^2) :
    x^4 ≤ m^2*x^2 := by
  rw [show x^4 = x^2*x^2 by ring]
  exact mul_le_mul_of_nonneg_right h (sq_nonneg _)

theorem bsampjoint_mean (a j : ℝ) (hj : j ≠ 0) :
    (1/j)*(j*a) = a ∧ (1/j)*(j*a)^2 = j*a^2 := by
  constructor <;> field_simp

theorem bsampjoint_window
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
    let u := d+3*k+2*l-p-x
    35.3+23.5+2*l-u < -0.19 ∧ (35.3-36.21:ℝ)/2 < -0.45 ∧ d/2+2*k-x-2 > 11.89 := by
  dsimp
  refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem bsampjoint_energy
    (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g)
    (_hm : 6*a+4*c+g < 5.1) (r : ℝ) (_hr : r ≤ 23.5) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let p := 2*s-x-8*a-6*c-2*g
    let l := y-a-c-g
    let u := d+3*k+2*l-p-x
    let t := d/2+3*k-x-2*r
    let e := k+4*l-2*u+2*r
    let f := (d+2*l)/6
    e+t-2*l < -39.46 ∧ e+k/6+5*t/6-f-l < -36.21 ∧ e+t/2-f < -36.39 := by
  dsimp
  refine ⟨?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bsampjoint_self
#print axioms B33.bsampjoint_four
#print axioms B33.bsampjoint_mean
#print axioms B33.bsampjoint_window
#print axioms B33.bsampjoint_energy
