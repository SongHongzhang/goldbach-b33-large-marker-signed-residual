import Mathlib

namespace B33

open Filter Topology

theorem aa_compose (y z : ℝ) (hy : y ≠ 0) :
    y^2/y^3=1/y ∧ (2-y^2)/y^3/y = 2/(y^2)^2-1/y^2 ∧
    1-(1-z^2)*(1-y^2) = z^2*(1-y^2)+y^2 := by
  refine ⟨?_,?_,?_⟩ <;> field_simp
  ring

theorem aa_rational (x z : ℝ) (hz : 0 < z) :
    (2/(((z^2+x^2)/(1+x^2))^2)-1/((z^2+x^2)/(1+x^2)))/(1+x^2) =
    (2-z^2+x^2)/(z^2+x^2)^2 := by
  field_simp
  ring

theorem aa_arctan (x z : ℝ) (hz : 0 < z) :
    HasDerivAt (fun t => Real.arctan (t/z)/z) (1/(z^2+x^2)) x := by
  convert (((hasDerivAt_id' x).div_const z).arctan.div_const z) using 1
  field_simp

theorem aa_correction (x z : ℝ) (hz : 0 < z) :
    HasDerivAt (fun t => t/(z^2+t^2)) ((z^2-x^2)/(z^2+x^2)^2) x := by
  convert (hasDerivAt_id' x).div (((hasDerivAt_id' x).pow 2).const_add (z^2))
    (by dsimp; positivity) using 1
  dsimp
  ring

theorem aa_primitive (x z : ℝ) (hz : 0 < z) :
    HasDerivAt (fun t => Real.arctan (t/z)/z/z^2+(1/z^2-1)*(t/(z^2+t^2)))
      ((2-z^2+x^2)/(z^2+x^2)^2) x := by
  convert ((aa_arctan x z hz).div_const (z^2)).add
    ((aa_correction x z hz).const_mul (1/z^2-1)) using 1
  field_simp
  ring

theorem aa_final (g : ℝ → ℝ) (x a : ℝ) (hx : 0 < x) (h : HasDerivAt g a x) :
    HasDerivAt (fun z => g z/z^2) ((x*a-2*g x)/x^3) x := by
  convert h.div ((hasDerivAt_id' x).pow 2) (by dsimp; positivity) using 1
  dsimp
  field_simp


theorem aa_integral (X z : ℝ) (hz : 0 < z) :
    (∫ x in (0:ℝ)..X, (2-z^2+x^2)/(z^2+x^2)^2) =
    Real.arctan (X/z)/z/z^2+(1/z^2-1)*(X/(z^2+X^2)) := by
  have h := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (a := (0:ℝ)) (b := X) (fun x _ => aa_primitive x z hz)
    (by
      apply Continuous.intervalIntegrable
      fun_prop (disch := intro x; positivity))
  simpa using h

#print axioms aa_integral
#print axioms aa_compose
#print axioms aa_rational
#print axioms aa_arctan
#print axioms aa_correction
#print axioms aa_primitive
#print axioms aa_final
end B33
