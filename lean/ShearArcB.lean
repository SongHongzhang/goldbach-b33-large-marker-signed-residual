import Mathlib

namespace B33

theorem bsheararc_axis (a b : ℤ) (x : ℝ)
    (h : |x-(a:ℝ)/2| < 1/4) (k : |x-b| < 1/4) : a = 2*b := by
  rw [abs_lt] at h k
  have hl : (2:ℝ)*b - 1 < a := by linarith
  have hr : (a:ℝ) < 2*b+1 := by linarith
  norm_cast at hl hr
  omega

theorem bsheararc_odd (a b t : ℤ)
    (h : (2*t+1)*a = 2*b) : a = 2*(b-t*a) := by
  linear_combination h

theorem bsheararc_band (a c m : ℝ) (ha : a ≤ m) (hb : 5*a/6+c ≤ 8)
    (hc : a/2+c ≤ 6.5) :
    c+2*a-7*m/6 ≤ 8 ∧ c+2*a-3*m/2 ≤ 6.5 ∧
    (4:ℝ)*5/6+4.5 ≤ 8 ∧ (9:ℝ)*5/6+0.5 ≤ 8 := by
  repeat' first | apply And.intro | linarith

theorem bsheararc_small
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
    2*k+i+l-2*u+k+14+6.5 < -0.63 ∧
    2*k+2*i-2*u+k+14+8 < -0.29 ∧
    2*x+4*p-7*k+2*(9.5-l) < -1.98 := by
  dsimp
  rcases le_total ((y-a-c-g)/3) (2*(y-a-c-g)-(x+2*y-2*a-c-g-s+2*(y-a-c-g))/6) with h | h
  · rw [max_eq_right h]
    repeat' first | apply And.intro | linarith
  · rw [max_eq_left h]
    repeat' first | apply And.intro | linarith

theorem bsheararc_input
    (s x y z a c g r : ℝ) (_hr : r ≤ 23.5)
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
    let f := (d+2*l)/6
    let j := 3*d/2+3*k-x
    let t := j-d-2*r
    let e := 2*k+2*l-2*u+2*r
    let o := l+6.5
    e+o+t-2*l < -1.4 ∧ e+o+k/6+5*t/6-f-l < -0.28 ∧
    e+o+t/2-f < -0.88 := by
  dsimp
  repeat' first | apply And.intro | linarith

end B33

#print axioms B33.bsheararc_axis
#print axioms B33.bsheararc_odd
#print axioms B33.bsheararc_band
#print axioms B33.bsheararc_small
#print axioms B33.bsheararc_input
