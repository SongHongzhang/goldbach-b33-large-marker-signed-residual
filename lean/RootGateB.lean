import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

theorem brootgate_square (x y : ℝ) :
    (x+y)^2 ≤ 2*x^2+2*y^2 := by nlinarith [sq_nonneg (x-y)]

theorem brootgate_off (e x r u j : ℝ) :
    4*j*((2-1/4)*e + x/4 + r/2-3*x/2-r+27) + 2*(u-x-e)
    = (7*j-2)*e - (5*j+2)*x-2*j*r+108*j+2*u := by ring

theorem brootgate_peak (q k m l : ℝ) (hq : q ≠ 0) (hk : k ≠ 0) :
    q*(k^4*(m/q)*l^2)/(q*k^3)^2 = m*l^2/(q^2*k^2) := by
  field_simp

theorem brootgate_moment (x k e : ℝ) :
    e-x+2*(3*e/4+x/4+k)-2*x = (5*e+4*k-5*x)/2 := by ring

theorem brootgate_window (s x y z a c g d k : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z) :
    40*51.39-32*x-12*27+108*6+4*x < 0 ∧
    33*52.34-27*x-10*(x-d-0.05)+108*5+4*x < 0 ∧
    33*52.34-27*x+108*5 < 0 ∧
    5*52.34+4*k < 5*x ∧ 52.34+4*k < 3*x ∧
    3*48.99 < 3*x-108 ∧ x > 52.34 ∧ x-d-0.05 > 27 := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.brootgate_square
#print axioms B33.brootgate_off
#print axioms B33.brootgate_peak
#print axioms B33.brootgate_moment
#print axioms B33.brootgate_window
