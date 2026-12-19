import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

theorem bgaussgrid_repack (a b c y : ℂ)
    (hb : b ≠ 0) (hc : c ≠ 0) (hy : y ≠ 0) :
    a/y*(y/c) = a/c ∧ y*(c*b/y) = c*b ∧
    a/y/(c*b/y) = a/(c*b) := by
  refine ⟨?_,?_,?_⟩ <;> field_simp

theorem bgaussgrid_disjoint (a b c : ℂ) (hc : c ≠ 0)
    (ha : a ≠ 1) (hb : b ≠ 1) (hs : a/c ≠ 1) (ht : c*b ≠ 1) :
    a ≠ 1 ∧ a ≠ c ∧ c*b ≠ 1 ∧ c*b ≠ c := by
  refine ⟨ha, ?_, ht, ?_⟩
  · exact fun h => hs ((div_eq_one_iff_eq hc).mpr h)
  · exact fun h => hb (mul_left_cancel₀ hc (h.trans (mul_one c).symm))

theorem bgaussgrid_scale (r n : ℝ) (hr : r ≠ 0) :
    n*r^7/(r^2)^4 = n/r := by field_simp

theorem bgaussgrid_cost (q k d r : ℝ) (hq : q ≠ 0) (hd : d ≠ 0) (hr : r ≠ 0) :
    q*(d*q*k^4)*(q^2/r)/(d*q^2)^2 = k^4/(d*r) := by field_simp

theorem bgaussgrid_window (s x y z a c g d k : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z) :
    108.79 < x+k+27/2-27 ∧
    110.92 < x+k+(x-d-0.05)/2-27 ∧ 110.92 < 2*x := by
  refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bgaussgrid_repack
#print axioms B33.bgaussgrid_disjoint
#print axioms B33.bgaussgrid_scale
#print axioms B33.bgaussgrid_cost
#print axioms B33.bgaussgrid_window
