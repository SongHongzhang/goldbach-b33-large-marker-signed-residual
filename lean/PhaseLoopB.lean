import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

theorem bphaseloop_match (x y z w : ℂ) :
    (x*y)*(z*w) = (x*z)*(y*w) := by ring

theorem bphaseloop_lift (x r t d : ℂ) (hx : x ≠ 0) (hr : r ≠ 0) (ht : t ≠ 0) :
    x*(r/x) = r ∧ x*(t/x) = t ∧
    (t/x)*(d*x/(r*t)) = d/r ∧ (r/x)*(d*x/(r*t)) = d/t := by
  refine ⟨?_,?_,?_,?_⟩ <;> field_simp

theorem bphaseloop_quotient (x y z w : ℂ) (hx : x ≠ 0) (hw : w ≠ 0) :
    (x*y)/(x*z) = y/z ∧ (y*w)/(z*w) = y/z := by
  by_cases hz : z = 0
  · simp [hz]
  · constructor <;> field_simp

theorem bphaseloop_cost (q k r e : ℝ) (hq : q ≠ 0) (hk : k ≠ 0) (hr : r ≠ 0) :
    (q*e)*(q/r)*(q*k^2)/q^2/(q*k^3) = e/(r*k) ∧
    q*(q*k)^2/q^2/(q*k^3) = 1/k ∧
    (q*k)^2*q/q/q^2*q/(q*k^3) = 1/k := by
  refine ⟨?_,?_,?_⟩ <;> field_simp

theorem bphaseloop_window (s x y z a c g d k : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z) :
    37.29 < k ∧ 41.54 < k+(x-d-0.05)-27 ∧ 27 < k ∧ 2*k < x := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bphaseloop_match
#print axioms B33.bphaseloop_lift
#print axioms B33.bphaseloop_quotient
#print axioms B33.bphaseloop_cost
#print axioms B33.bphaseloop_window
