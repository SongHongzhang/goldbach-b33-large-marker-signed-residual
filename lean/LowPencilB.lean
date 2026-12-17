import Mathlib

namespace B33

theorem blowpen_scale {F : Type*} [Field F] (a b s t : F)
    (h : s*a=b) (h' : t*a=b) (ha : a ≠ 0) : s=t :=
  mul_right_cancel₀ ha (h.trans h'.symm)

theorem blowpen_lift {F : Type*} [Field F] (a b x y z : F)
    (hx : x ≠ 0) (hy : y ≠ 0) (hz : z ≠ 0)
    (h : b*(y⁻¹-x⁻¹)=a*(z⁻¹-x⁻¹)) :
    b*x*z-a*x*y=(b-a)*y*z := by
  field_simp at h
  linear_combination h

theorem blowpen_factor (a b x y z : ℤ)
    (h : b*x*z-a*x*y=(b-a)*y*z) :
    ((b-a)*y-b*x)*((b-a)*z+a*x) = -a*b*x^2 := by
  linear_combination (a-b)*h

theorem blowpen_mass (q h k l p : ℝ)
    (hq : 0 < q) (hh : 0 < h) (hk : 0 < k) (hl : 0 < l) (hp : 0 < p) :
    l^12*h*k^5*k^2/(h*k^3*l^2/(p*q))^6 = q^6*p^6/(h^5*k^11) := by
  field_simp

theorem blowpen_window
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
    let v := 6*x+6*p-5*d-11*k
    d+k-x < 6.01 ∧ 35 < 4*k ∧ v+22.8 < -0.13 ∧
    2*k+4.56 < x-0.4 ∧ k+22.8 < 62.9 ∧
    (10:ℝ)*2.28 = 22.8 ∧ (5:ℝ)*4.56 = 22.8 := by
  dsimp
  repeat' first | apply And.intro | linarith

end B33

#print axioms B33.blowpen_scale
#print axioms B33.blowpen_lift
#print axioms B33.blowpen_factor
#print axioms B33.blowpen_mass
#print axioms B33.blowpen_window
