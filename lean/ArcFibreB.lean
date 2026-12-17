import Mathlib

namespace B33

theorem barcfib_scale (x n D H p : ℝ) (h : 0 < H) (hd : 0 < D)
    (hp : 0 < p) (ht : H*x*n/D ≤ p) : n*x/p ≤ D/H := by
  rw [div_le_iff₀ hd] at ht
  rw [div_le_div_iff₀ hp h]
  nlinarith

theorem barcfib_band (r : ℝ) (hr : r ≤ 12) :
    2*r-5*r/6 ≤ 14 ∧ (r ≤ 7 → 2*r ≤ 14) := by
  constructor
  · linarith
  · intro h
    linarith

theorem barcfib_freq (m : ℝ) (hm : 9 ≤ m) :
    18-7*m/6 ≤ 7.5 ∧ 18-3*m/2 ≤ 4.5 ∧ (18:ℝ)-30 < 0 ∧
    (9:ℝ)+7-16.74 < -0.72 ∧ (1:ℝ)/12+1/12+1/2 ≤ 1 := by
  repeat' first | apply And.intro | linarith

theorem barcfib_row
    (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g)
    (_hm : 6*a+4*c+g < 5.1) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let _p := 2*s-x-8*a-6*c-2*g
    let l := y-a-c-g
    let _u := d+3*k+2*l-_p-x
    d+k-x+(x-3*d/2)/6 < 8 ∧ d+k-x+(x+11.4-d-k)/6 < 8 ∧
    d+k-x < 8 ∧ d+30 < x := by
  dsimp
  repeat' first | apply And.intro | linarith

theorem barcfib_window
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
    let i := max (l/3) (2*l-(d+2*l)/6)
    2*k+2*i-2*u+k+14+7.5 < -0.79 ∧
    2*k+i+l-2*u+k+14+4.5 < -2.63 := by
  dsimp
  rcases le_total ((y-a-c-g)/3) (2*(y-a-c-g)-(x+2*y-2*a-c-g-s+2*(y-a-c-g))/6) with h | h
  · rw [max_eq_right h]
    constructor <;> linarith
  · rw [max_eq_left h]
    constructor <;> linarith

end B33

#print axioms B33.barcfib_scale
#print axioms B33.barcfib_band
#print axioms B33.barcfib_freq
#print axioms B33.barcfib_row
#print axioms B33.barcfib_window
