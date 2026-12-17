import Mathlib

namespace B33

theorem bcarpk_shift {R : Type*} [CommRing R] (h j a b : R)
    (he : h*j = a*j+b*h) : (h-a)*(j-b) = a*b := by
  linear_combination he

theorem bcarpk_strip {F : Type*} [Field F] (u i x y a b v w f : F)
    (hu : u ≠ 0) (hi : i ≠ 0) (hf : f ≠ 0)
    (he : (a+u*x-i*v/f)*(b+i*y+u*w/f) = (i*v/f)*(-u*w/f)) :
    (x+(a-i*v/f)/u)*(y+(b+u*w/f)/i) = -v*w/f^2 := by
  field_simp at he ⊢
  linear_combination he

theorem bcarpk_lift (x y a b d c z q : ℤ)
    (he : d*x*y+a*y+b*x+c = z*q) :
    (d*x+a)*(d*y+b) = a*b-d*c+d*z*q := by
  linear_combination d*he

theorem bcarpk_unit {F : Type*} [Field F] (d p r s : F)
    (hd : d ≠ 0) (hs : s ≠ 0) :
    d*p*(d*r)-d*(d*(p*r-s)) ≠ 0 := by
  convert mul_ne_zero (pow_ne_zero 2 hd) hs using 1
  ring

theorem bcarpk_energy (x d l k t : ℝ) :
    let m := 2*l + (4*(d+t-l)-x)/3
    let e := (m+(2*l+2*d+2*k-x)+(x+2*l-t+2*k))/2
    2*l-x-t+e-(4*(d+k-x)+2*k+8*l)+2*(d+k-x) =
      5*x/6-d/3-11*l/3-2*k-5*t/6 := by
  dsimp
  ring

theorem bcarpk_range (s x y z a c g : ℝ)
    (hx : 8499999/100000 ≤ x)
    (hy : 1099999/100000 ≤ y) (hv : y ≤ 11)
    (hz : z ≤ 1120001/10000) (hw : 1119999/10000 ≤ z)
    (hs : s ≤ 5601/100) (hl : 533/10 ≤ s)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g)
    (hG : 6*a+4*c+g < 51/10) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    4*(d-l)>x ∧ d<x ∧
    2*p+124/10+5*x/6-d/3-11*l/3-2*k < -7/100 ∧
    2*p+124/10-x < -18 ∧
    2*p+124/10-d-(x-k)/2 < -6 ∧
    2*p+124/10-4*l-k < -17 := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bcarpk_shift
#print axioms B33.bcarpk_strip
#print axioms B33.bcarpk_lift
#print axioms B33.bcarpk_unit
#print axioms B33.bcarpk_energy
#print axioms B33.bcarpk_range
