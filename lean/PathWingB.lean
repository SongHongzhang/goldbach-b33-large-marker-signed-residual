import Mathlib

namespace B33

theorem bpathwing_deg (d r s : ℝ) (hd : 0 ≤ d) :
    2*d*r*s ≤ d*(r^2+s^2) := by
  nlinarith [mul_nonneg hd (sq_nonneg (r-s))]

theorem bpathwing_cs (d k q h l b : ℝ)
    (hk : 0 < k) (hq : 0 < q) (hh : 0 < h) (hl : 0 < l)
    (hb : 0 < b) :
    d * (h^2*k^4*l^4/q)/(h*(h*k^3*l^2/(q*b))^2) =
    d*q*b^2/(h*k^2) := by field_simp

theorem bpathwing_low (q h t k l b : ℝ) (hq : 0 < q) (hh : 0 < h)
    (hk : 0 < k) (ht : 0 < t) (hl : 0 < l) (hb : 0 < b) :
    t*h^2*l^4*k/(h*(h*k^3*l^2/(q*b))^2) = t*q^2*b^2/(h*k^5) := by
  field_simp

theorem bpathwing_orient (s f u v : ℝ) (hs : 0 < s) (hf : 0 ≤ f)
    (hu : 0 ≤ u) (hv : v ≤ u) :
    (1+f*v)/(1+u/s) ≤ 1+f*s := by
  rw [div_le_iff₀ (by positivity)]
  field_simp
  nlinarith [mul_nonneg hf (sq_nonneg s), mul_le_mul_of_nonneg_left hv (mul_nonneg (le_of_lt hs) hf)]

theorem bpathwing_budget
    (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let p := 2*s-x-8*a-6*c-2*g
    2*x+2*p-d-5*k < -26.99 := by
  dsimp
  linarith

theorem bpathwing_all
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
    let v := x+2*p-d-2*k
    6*a+4*c+g < 5.1 →
    v-4*l < -30 ∧ v-(d+2*l)/3 < -16.29 ∧
    v-4*l+k-d/2 < -13 ∧ v-(d+2*l)/3+k-d/2 < -1.78 := by
  dsimp
  intro _hr
  repeat' first | constructor | linarith

end B33

#print axioms B33.bpathwing_deg
#print axioms B33.bpathwing_cs
#print axioms B33.bpathwing_low
#print axioms B33.bpathwing_budget
#print axioms B33.bpathwing_orient
#print axioms B33.bpathwing_all
