import Mathlib

namespace B33

theorem boddgram_lift (x y a b M : ℤ)
    (hd : M ∣ x*b-y*a) (hs : |x*b-y*a| < M) : x*b = y*a := by
  by_contra h
  have ht : x*b-y*a ≠ 0 := sub_ne_zero.mpr h
  exact (not_le_of_gt hs) (Int.le_of_dvd (abs_pos.mpr ht) (by
    rcases abs_choice (x*b-y*a) with e | e
    · rw [e]
      exact hd
    · rw [e]
      exact dvd_neg.mpr hd))

theorem boddgram_mult (z u v r s : ℤ) (h : z = u*r-v*s)
    (u' v' : ℤ) (h' : z = u'*r-v'*s) :
    (u-u')*r = (v-v')*s := by
  linear_combination h'-h

theorem boddgram_cost (R T S : ℝ) (hr : 0 < R) (ht : 0 < T) (hs : 0 < S) :
    (R*T/S)^2 * S / (R*T)^3 = 1/(R*T*S) := by
  field_simp

theorem boddgram_merge (x u v h g : ℝ) (_hx : 0 ≤ x)
    (hu : 0 ≤ u) (hv : 0 ≤ v)
    (hc : x^2 ≤ u*v) (hd : u ≤ h) (he : v ≤ g) :
    x^2 ≤ h*g := by
  exact hc.trans (mul_le_mul hd he hv (hu.trans hd))

theorem boddgram_budget (j : ℝ) (_hl : 16.6 ≤ j) (hu : j ≤ 17.8) :
    j*5/6-14.88 < -0.04 ∧ 2*j-30 ≤ j*5/6 ∧
    2*j-200+2*40.02 < -1 ∧ (16.6:ℝ)+0.08-16.74 < -0.04 := by
  repeat' first | apply And.intro | linarith

theorem boddgram_window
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
    d+30 < x ∧ d-4*l < 2*16.6 ∧ x-3*k+2*l < -4 := by
  dsimp
  repeat' first | apply And.intro | linarith

end B33

#print axioms B33.boddgram_lift
#print axioms B33.boddgram_mult
#print axioms B33.boddgram_cost
#print axioms B33.boddgram_merge
#print axioms B33.boddgram_budget
#print axioms B33.boddgram_window
