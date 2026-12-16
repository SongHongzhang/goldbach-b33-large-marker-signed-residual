import Mathlib

namespace B33

theorem bcmspz_coeff (a b c d z zi : ℂ) (h : z*zi = 1) :
    (z*a+b)*(zi*c+d)/4 = (a*c+b*d+z*(a*d)+zi*(b*c))/4 := by
  linear_combination (a*c/4)*h

theorem bcmspz_iso (a b c : ℂ) (w : ℂ) (hw : 1+w+w^2 = 0) (ht : w^3 = 1) :
    let F := fun z : ℂ => a+z*b+z^2*c
    (F 1+w^2*F w+w*F (w^2))/3 = b := by
  dsimp
  linear_combination ((a+c)/3)*hw + ((2*b+(w+w^2)*c)/3)*ht

theorem bcmspz_cost (s : ℝ) (hs : 55.99 ≤ s) (ht : s ≤ 56) :
    let a := 129-2*s
    let c := 4*s-149
    let t := 2*s-107
    4*c-129-(6*s-168) ≥ 2.9 ∧ a-11.9 ≥ t+0.1 ∧
      4*c-85 < 129+6*s-168-80 := by
  dsimp
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem bcmspz_ratio {F : Type*} [Field F] {x y t u : F}
    (hx : x ≠ 0) (ht : t ≠ 0) (hu : u ≠ 0)
    (h : x/t = y) (k : x/u = y) : t = u := by
  have e := (div_eq_div_iff ht hu).mp (h.trans k.symm)
  exact (mul_left_cancel₀ hx e).symm

theorem bcmspz_tail (a b c d : ℝ) (h : a ≤ b+c) (hb : b ≤ d) :
    a ≤ d+c := by
  linarith

end B33

#print axioms B33.bcmspz_coeff
#print axioms B33.bcmspz_iso
#print axioms B33.bcmspz_cost
#print axioms B33.bcmspz_ratio
#print axioms B33.bcmspz_tail
