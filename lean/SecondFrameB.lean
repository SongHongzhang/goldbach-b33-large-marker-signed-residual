import Mathlib

namespace B33

theorem bsecfrm_lift (z y h i a b m : ℤ)
    (hd : m ∣ z*(i*b)-y*(h*a)) (hl : |z*(i*b)-y*(h*a)| < m) :
    z*(i*b) = y*(h*a) := by
  by_contra hn
  have ht : m ∣ |z*(i*b)-y*(h*a)| := by
    rcases le_total 0 (z*(i*b)-y*(h*a)) with hp | hp
    · rwa [abs_of_nonneg hp]
    · rw [abs_of_nonpos hp]
      exact dvd_neg.mpr hd
  exact (not_lt_of_ge (Int.le_of_dvd (abs_pos.mpr (sub_ne_zero.mpr hn)) ht)) hl

theorem bsecfrm_scale (s l t q : ℝ)
    (hs : 0 < s) (hl : 0 < l) (ht : 0 < t) :
    (l^2/s)^3/(l^8*t^8)*l*s*(l*(q*t^4+t^8))=(q/t^4+1)/s^2 := by
  field_simp

theorem bsecfrm_mix (a b c e m : ℝ)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (_he : 0 ≤ e) (_hm : 0 ≤ m)
    (hu : a ≤ e) (hv : b ≤ e*m) (hc : 0 ≤ c) :
    a^2*b*c ≤ e^3*m*c := by
  calc
    _ ≤ e^2*(e*m)*c := by gcongr
    _ = _ := by ring

theorem bsecfrm_norm (h k l q t b : ℝ)
    (hh : 0 < h) (hk : 0 < k) (hl : 0 < l) (hq : 0 < q)
    (ht : 0 < t) (hb : 0 < b) :
    k*t*l^3*(h^2*(k/t)^2/q)/(h^2*k^3*l^4/(q*b))=b/(t*l) := by
  field_simp

theorem bsecfrm_budget (u : ℝ) (_hlow : 161/10 ≤ u) (_hup : u ≤ 216/10)
    (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hh : 6*a+4*c+g < 51/10) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    let e := 2*d+2*k-2*u-x
    d+k-u < x-9 ∧ p-l-u < -7/100 ∧
    4*l-e < -9 ∧ 4*l+x-4*u-e < -15/100 ∧
    4*l+k-u-d/2-e < -9 ∧ 4*l+x-4*u+k-u-d/2-e < -8/10 := by
  dsimp
  repeat' first | constructor | linarith

end B33

#print axioms B33.bsecfrm_lift
#print axioms B33.bsecfrm_scale
#print axioms B33.bsecfrm_mix
#print axioms B33.bsecfrm_norm
#print axioms B33.bsecfrm_budget
