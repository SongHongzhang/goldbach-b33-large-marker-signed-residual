import Mathlib

namespace B33

theorem bsplitarc_odd (r : ℤ) : 2*r+1 ≠ 0 := by omega

theorem bsplitarc_coeff (a b : ℝ) (ha : 3/4 ≤ a) (hb : 3/4 ≤ b) :
    1 ≤ (1-(-1:ℝ))*a*b := by
  nlinarith [mul_nonneg (sub_nonneg.mpr ha) (sub_nonneg.mpr hb)]

theorem bsplitarc_sign (a b c : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hd : a*b = 0) : |(a-b)*c| = (a+b)*c := by
  rw [abs_mul,abs_of_nonneg hc]
  rcases mul_eq_zero.mp hd with h | h
  · simp [h, abs_of_nonneg hb]
  · simp [h, abs_of_nonneg ha]

theorem bsplitarc_cost : (0.9:ℝ)+7.1=8 ∧
    (8:ℝ)-8.29 < -0.28 ∧ (8:ℝ)+8-16.74 < -0.7 ∧
    (8:ℝ)+7.1-200+2*40.02 < -1 ∧ (1:ℝ)/2+1/12 ≤ 1 := by norm_num

theorem bsplitarc_window
    (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g)
    (_hm : 6*a+4*c+g < 5.1) :
    let _d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let p := 2*s-x-8*a-6*c-2*g
    let l := y-a-c-g
    let t := 2*x+4*p-7*k
    t+2*0.9 < -0.18 ∧ t+2*0.9+2*(7.1-l) < -0.18 := by
  dsimp
  constructor <;> linarith

theorem bsplitarc_input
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
    (∀ o : ℝ, o ≤ max (l/3+8) (2*l-f+8) →
    e+o+t-2*l < -3.61 ∧ e+o+k/6+5*t/6-f-l < -0.37 ∧
    e+o+t/2-f < -0.54) := by
  dsimp
  intro o ho
  rcases le_max_iff.mp ho with h | h <;>
    repeat' first | apply And.intro | linarith

end B33

#print axioms B33.bsplitarc_odd
#print axioms B33.bsplitarc_coeff
#print axioms B33.bsplitarc_sign
#print axioms B33.bsplitarc_cost
#print axioms B33.bsplitarc_window
#print axioms B33.bsplitarc_input
