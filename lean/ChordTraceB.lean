import Mathlib

namespace B33

theorem bchordtr_fibre {K : Type*} [Field K] (a b x y : K)
    (hx : x ≠ 0) (hy : y ≠ 0)
    (h : a*x+b/x = a*y+b/y) : x = y ∨ a*x*y = b := by
  field_simp at h
  have hp : (x-y)*(a*x*y-b) = 0 := by linear_combination h
  simpa only [mul_eq_zero, sub_eq_zero] using hp

theorem bchordtr_slope {K : Type*} [Field K] (x y : K)
    (hx : x ≠ 0) (hy : y ≠ 0) (hne : x ≠ y) :
    (x⁻¹-y⁻¹)/(x-y) = -1/(x*y) := by
  have h := sub_ne_zero.mpr hne
  field_simp
  ring

theorem bchordtr_phase {K : Type*} [Field K] (x y k r : K)
    (hx : x ≠ 0) (hy : y ≠ 0) (hk : k ≠ 0) (hr : r ≠ 0) :
    (x-y)/k+(x⁻¹-y⁻¹)/r = (x-y)*(r*x*y-k)/(k*r*x*y) := by
  field_simp
  ring

theorem bchordtr_scale (l h w q p : ℝ)
    (hl : 0 < l) (hh : 0 < h) (hw : 0 < w) (hq : 0 < q) (hp : 0 < p) :
    l^12*(h^2*w^2/q)^3/(h*w^3*l^2/(p*q))^6 = q^3*p^6/w^12 := by
  field_simp

theorem bchordtr_rank (r s : ℝ) (hr : r ≤ 4*s) (hs : 1 ≤ s) :
    12*0.0008*r*(6/s) ≤ 0.2304 := by
  rw [← mul_div_assoc, div_le_iff₀ (by linarith : 0 < s)]
  linarith

theorem bchordtr_window
    (s x y z a c g t : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g)
    (_hm : 6*a+4*c+g < 5.1) (_ht : 0 ≤ t) (_ht' : t ≤ 11.4) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    let v := 3*x+6*p-12*k
    d+2*l < x-9 ∧ k < 40.02 ∧ v+62.9 < -0.09 ∧
    0.25-(0.2304:ℝ) > 0.019 := by
  dsimp
  repeat' first | apply And.intro | linarith

end B33

#print axioms B33.bchordtr_fibre
#print axioms B33.bchordtr_slope
#print axioms B33.bchordtr_phase
#print axioms B33.bchordtr_scale
#print axioms B33.bchordtr_rank
#print axioms B33.bchordtr_window
