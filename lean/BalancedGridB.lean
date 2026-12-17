import Mathlib

namespace B33

theorem bbalgrid_lift (q r s u v : ℤ)
    (h : q ∣ r*v-s*u) (hl : |r*v-s*u| < q) : r*v = s*u := by
  by_contra hn
  have hh : |q| ≤ |r*v-s*u| := Int.le_of_dvd (abs_pos.mpr (sub_ne_zero.mpr hn))
    (by simpa using h)
  linarith [le_abs_self q]

theorem bbalgrid_strip (h m q : ℝ) (hm : 0 < m) (hq : 0 < q)
    (hb : m ≤ h) (he : q ≤ h*m) :
    (1+h*m/q)*(1+h/m) ≤ 4*h^2/q := by
  have hh : 0 < h := by linarith
  calc
    _ ≤ (2*h*m/q)*(2*h/m) := by
      apply mul_le_mul _ _ (by positivity) (by positivity)
      · field_simp
        linarith
      · field_simp
        linarith
    _ = _ := by field_simp; norm_num

theorem bbalgrid_count (h a q t : ℝ)
    (hh : 0 < h) (ha : 0 < a) (hq : 0 < q) :
    (a^2*t*(h^2/q))/(h^2*a^2/q) = t := by
  field_simp

theorem bbalgrid_window
    (s x y z a c g t : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g)
    (_hm : 6*a+4*c+g < 5.1) (_ht : 0 ≤ t) (_ht' : t ≤ 11.4) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let p := 2*s-x-8*a-6*c-2*g
    let e := x+2*p-3*k
    e + 2*(x-2*d+7.4) < -0.13 ∧ 2*d > x+6.7 ∧
    e - 19.1 < -0.08 ∧ e + 2*(x-2*d+7.4) - 3.7 < -3.8 ∧
    2*(k-t)-19.1 > 32.6 := by
  dsimp
  repeat' first | apply And.intro | linarith

end B33

#print axioms B33.bbalgrid_lift
#print axioms B33.bbalgrid_strip
#print axioms B33.bbalgrid_count
#print axioms B33.bbalgrid_window
