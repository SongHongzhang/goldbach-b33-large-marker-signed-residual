import Mathlib

namespace B33

theorem bbandstrip_absorb (e d m a : ℝ) (ha : 0 ≤ a) (h : e ≤ d/m) :
    e*a ≤ d*a/m := by
  rw [mul_div_right_comm]
  exact mul_le_mul_of_nonneg_right h ha

theorem bbandstrip_low (u x : ℝ) (hu : 0 < u) (hx : u ≤ x) :
    x*(u/x)^3 ≤ u := by
  have hh : 0 < x := by linarith
  field_simp
  gcongr

theorem bbandstrip_high (u x y : ℝ) (hu : 0 < u) (hx : u ≤ x) (hy : 0 < y) :
    x^2 * min 1 ((x/y)^2) * (u/x)^3 ≤ u^2*(u/y) := by
  have hh : 0 < x := by linarith
  have ha : min 1 ((x/y)^2) ≤ x/y := by
    by_cases h : 1 ≤ x/y
    · exact (min_le_left _ _).trans h
    · exact (min_le_right 1 ((x/y)^2)).trans (by nlinarith [show 0 < x/y by positivity])
  calc
    _ ≤ x^2 * (x/y) * (u/x)^3 := by gcongr
    _ = _ := by field_simp

theorem bbandstrip_exponents (W r b v : ℝ) :
    min (W-2*r) (min (W-2*r+2*b-v) (W-2*r+v-2*b)) =
      W-2*r-|2*b-v| := by
  rw [abs_eq_max_neg]
  rcases le_total v (2*b) with h|h
  · rw [min_eq_right (by linarith : W-2*r+v-2*b ≤ W-2*r+2*b-v),
        min_eq_right (by linarith), max_eq_left (by linarith)]
    ring
  · rw [min_eq_left (by linarith : W-2*r+2*b-v ≤ W-2*r+v-2*b),
        min_eq_right (by linarith), max_eq_right (by linarith)]
    ring

theorem bbandstrip_budget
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
    let v := 4*l-n/3
    w-v+2*0.6 < -0.07 ∧ w+v-2*19.1 < -0.13 ∧
    w+v-l-2*13.6 < -0.13 := by
  dsimp
  repeat' first | constructor | linarith

end B33

#print axioms B33.bbandstrip_absorb
#print axioms B33.bbandstrip_low
#print axioms B33.bbandstrip_high
#print axioms B33.bbandstrip_exponents
#print axioms B33.bbandstrip_budget
