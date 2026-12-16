import Mathlib

namespace B33

theorem blsgz_fiber {F : Type*} [Field F] {a b x y z : F}
    (ha : a ≠ 0) (h : a*x+b*z = a*y+b*z) : x = y :=
  mul_left_cancel₀ ha (add_right_cancel h)

theorem blsgz_pair {F : Type*} [Field F] {x y : F} (hx : x ≠ 0) (hy : y ≠ 0) :
    x⁻¹-y⁻¹ = (y-x)/(x*y) := by
  field_simp

theorem blsgz_occupancy (d m v : ℝ) (hd : 0 < d) (hv : v ≤ m^2/d) :
    d*(2*v+2*m^2/d) ≤ 4*m^2 := by
  have e := (le_div_iff₀ hd).mp hv
  field_simp
  nlinarith

theorem blsgz_main (s : ℝ) (hl : 55.99 ≤ s) (hu : s ≤ 56) :
    let c := 4*s-149
    let t := 2*s-107
    44-c+22 ≤ -8.96 ∧ 5.5-t ≥ 0.5 ∧
    85+37-(107-s)-2*(s-16) ≤ -8.99 ∧ 74-2*(s-16) ≤ -5.98 ∧
    107-s-22 < 37 := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

theorem blsgz_moments (a c : ℝ) :
    ((2*a+(2*a+2*c-22))/2+c)/2 = a+c-5.5 ∧
    (a+(a-22))/2 = a-11 ∧
    (2*a-22+2*a+2*c)/2 = 2*a+c-11 := by
  constructor <;> first | ring1 | (constructor <;> ring)

theorem blsgz_cut (h k : ℝ) (hh : 0 ≤ h) (hk : h ≤ k) :
    h^2 ≤ h*k := by nlinarith

end B33

#print axioms B33.blsgz_fiber
#print axioms B33.blsgz_pair
#print axioms B33.blsgz_occupancy
#print axioms B33.blsgz_main
#print axioms B33.blsgz_moments
#print axioms B33.blsgz_cut
