import Mathlib

namespace B33

theorem brltz_basis {R : Type*} [CommRing R] (a b c d x y : R) :
    d*(a*x+c*y)-c*(b*x+d*y) = (a*d-b*c)*x ∧
    a*(b*x+d*y)-b*(a*x+c*y) = (a*d-b*c)*y := by
  constructor <;> ring

theorem brltz_row {F : Type*} [Field F] (a b c d x y : F)
    (ha : a ≠ 0) (hd : a*d-b*c=0) :
    d = b*(c/a) ∧ a*x+c*y = a*(x+(c/a)*y) := by
  constructor
  · field_simp
    linear_combination hd
  · field_simp

theorem brltz_pole {F : Type*} [Field F] (x y u v : F) (hy : y ≠ 0)
    (h : x*v-y*u ≠ 0) : u+v*(-x/y) ≠ 0 := by
  intro hz
  apply h
  field_simp at hz
  linear_combination -hz

open Polynomial in
theorem brltz_roots {F : Type*} [Field F] [DecidableEq F] (p : F[X]) :
    p.roots.toFinset.card ≤ p.natDegree :=
  le_trans (Multiset.toFinset_card_le _) (Polynomial.card_roots' p)

theorem brltz_clear {F : Type*} [Field F] (a b c d : F)
    (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0) (hd : d ≠ 0) :
    1/a+1/b=1/c+1/d ↔ (a+b)*c*d=(c+d)*a*b := by
  field_simp
  constructor <;> intro e <;> linear_combination e

theorem brltz_scales (s : ℚ) (hs : 54.5 ≤ s) (ht : s ≤ 56) :
    let m := 2*(107-s)-85
    let k := s-16
    17 ≤ m ∧ m ≤ 20 ∧ 3*m < 85 ∧ 5*(107-s-37) < 85 ∧
    (2*m+(4*k-85)-85)/4 = 6 ∧
    (3*m+(4*k-85)-85)/6 ≥ 41/6 := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.brltz_basis
#print axioms B33.brltz_row
#print axioms B33.brltz_pole
#print axioms B33.brltz_roots
#print axioms B33.brltz_clear
#print axioms B33.brltz_scales
