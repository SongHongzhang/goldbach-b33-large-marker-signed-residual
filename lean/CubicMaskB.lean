import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace B33

theorem bcubmask_pair (x y : ℝ) (r s : ℕ) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    x^r*y^s+y^r*x^s ≤ x^(r+s)+y^(r+s) := by
  have h : 0 ≤ (x^r-y^r)*(x^s-y^s) := by
    rcases le_total x y with hxy|hyx
    · exact mul_nonneg_of_nonpos_of_nonpos
        (sub_nonpos.mpr (pow_le_pow_left₀ hx hxy r))
        (sub_nonpos.mpr (pow_le_pow_left₀ hx hxy s))
    · exact mul_nonneg
        (sub_nonneg.mpr (pow_le_pow_left₀ hy hyx r))
        (sub_nonneg.mpr (pow_le_pow_left₀ hy hyx s))
  rw [pow_add, pow_add]
  linarith

theorem bcubmask_moment (v s : ℝ) :
    (v^3*s)*(v^4*s)=v^7*s^2 := by ring

theorem bcubmask_absorb (a b c u v : ℝ) (hv : 0 ≤ v)
    (h : a ≤ b+c*u^2*v^7) (ha : a=v^9) (hb : 2*c*u^2 ≤ v^2) :
    a ≤ 2*b := by
  have e := mul_le_mul_of_nonneg_right hb (pow_nonneg hv 7)
  nlinarith

theorem bcubmask_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001) (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    p+x/2-3*k/2-l+(4*k-x-d+7*(1.5-0.8)/2)/18 < -0.021 := by
  linarith

end B33

#print axioms B33.bcubmask_pair
#print axioms B33.bcubmask_moment
#print axioms B33.bcubmask_absorb
#print axioms B33.bcubmask_window
