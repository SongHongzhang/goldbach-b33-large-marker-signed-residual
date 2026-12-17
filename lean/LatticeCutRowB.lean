import Mathlib

namespace B33

theorem bltcro_lift (a b h j w z : ℤ) (ha : a ≠ 0)
    (hx : a*j=b*h) (hw : a^2*w=b^2*z) : h^2*w=j^2*z := by
  apply mul_left_cancel₀ (pow_ne_zero 2 ha)
  linear_combination h^2*hw-z*(a*j+b*h)*hx

theorem bltcro_swap {F : Type*} [Field F] (x y v u h j : F)
    (hh : h ≠ 0) (hj : j ≠ 0)
    (he : h/x-j/y = h/v-j/u) :
    x⁻¹/j-y⁻¹/h = v⁻¹/j-u⁻¹/h := by
  apply mul_left_cancel₀ (mul_ne_zero hh hj)
  have hi : h*h⁻¹ = 1 := mul_inv_cancel₀ hh
  have ji : j*j⁻¹ = 1 := mul_inv_cancel₀ hj
  simp only [div_eq_mul_inv] at *
  linear_combination x⁻¹*h*ji - y⁻¹*j*hi -
    v⁻¹*h*ji + u⁻¹*j*hi + he

theorem bltcro_weight (h k l q m : ℝ)
    (hh : 0 < h) (hk : 0 < k) (hl : 0 < l) (hq : 0 < q) (hm : 0 < m) :
    m^2*k^2*(h/m)/(h^2*k^2/q)/q = m/h ∧
    k^2*((h*k/q)^2*l^8/(h*m))/(h^2*l^4*k/q) = k^3*l^4/(q*h*m) := by
  constructor <;> field_simp

theorem bltcro_slope {F : Type*} [Field F] (a b c d : F)
    (hc : c ≠ 0) (hd : d ≠ 0) (h : a/c = b/d) :
    a*d=b*c := (div_eq_div_iff hc hd).mp h

theorem bltcro_window (s x y z a c g : ℝ)
    (hx : 8499999/100000 ≤ x)
    (hu : x ≤ 8500001/100000) (hy : 1099999/100000 ≤ y) (hv : y ≤ 11)
    (hz : z ≤ 1120001/10000) (hw : 1119999/10000 ≤ z)
    (hs : s ≤ 5601/100) (hl : 533/10 ≤ s)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g)
    (hG : 6*a+4*c+g < 51/10) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    d+30 < x ∧ 30 < d ∧
    p+x/2-3*k/2+(30-d)/2 < -9/10 ∧
    p+4*l-d-30 < -9 ∧
    3*k+4*l-x-d-30 < -19/10 ∧ 4*l-d-30 < -36 := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bltcro_lift
#print axioms B33.bltcro_swap
#print axioms B33.bltcro_weight
#print axioms B33.bltcro_slope
#print axioms B33.bltcro_window
