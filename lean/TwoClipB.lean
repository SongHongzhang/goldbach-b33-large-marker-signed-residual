import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

theorem btwoclip_large (x m : ℝ) (h : 0 ≤ x) (hm : 0 ≤ m) (hx : m ≤ x) :
    m^3*x ≤ x^4 := by
  have a : m^3 ≤ x^3 := by
    have ha : 0 ≤ (x-m)*(x^2+x*m+m^2) :=
      mul_nonneg (sub_nonneg.mpr hx) (add_nonneg (add_nonneg (sq_nonneg _) (mul_nonneg h hm)) (sq_nonneg _))
    nlinarith
  simpa [pow_succ] using mul_le_mul_of_nonneg_right a h

theorem btwoclip_absorb (u v c z : ℝ) (hu : 0 < u) (hc : c^2 ≤ u*v) (h : u ≤ z+4*c) :
    u ≤ 2*z+16*v := by
  have h2 : 8*c ≤ u + 16*v := by
    apply le_of_mul_le_mul_left _ hu
    nlinarith [sq_nonneg (u-4*c)]
  linarith

theorem btwoclip_weight (u v a b : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) :
    (u^2/a+v^2/b)*(a+b)-(u+v)^2 = (b*u-a*v)^2/(a*b) := by
  field_simp
  ring

theorem btwoclip_terms (q k t r : ℝ) (hq : q ≠ 0) (hk : k ≠ 0) (hr : r ≠ 0) :
    q^2*t^2/(q*k^3) = q/k*(t/k)^2 ∧
    (q*t*k)^2*(q*t)/(q*k^3)^2 = q/k*(t/k)^3 ∧
    (q/r*k^2*t)^2*q/(q*k^3)^2 = q/r^2*(t/k)^2 := by
  refine ⟨?_,?_,?_⟩ <;> field_simp

theorem btwoclip_window (s x y z a c g d k : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z) :
    x/2-27-42.51 < -27 ∧ x/2-(x-d-0.05)-38.3 < -27 ∧
    x-k-2*38.3 < -27 ∧ (x-k)/2-3*38.3/2 < -27 ∧
    k-x < -42.51 ∧ 27 < x-d-0.05 ∧ 2*k < x := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.btwoclip_large
#print axioms B33.btwoclip_absorb
#print axioms B33.btwoclip_weight
#print axioms B33.btwoclip_terms
#print axioms B33.btwoclip_window
