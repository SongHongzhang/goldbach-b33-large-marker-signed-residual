import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem binversedensity_reciprocal (m r a b : ℤ) (h : a*r+b*m=1) :
    a*r=1-b*m := by linarith

theorem binversedensity_pair (A C g r s : ℝ)
    (hc : C ≠ 0) (hg : g ≠ 0) (hr : r ≠ 0) (hs : s ≠ 0) :
    A/(C*g*r)-A/(C*g*s)=A*(s-r)/(C*g*r*s) := by
  field_simp

theorem binversedensity_tail (n t j k : ℝ) (hj : 0 < j)
    (hk : 0 ≤ k) (ht : 0 ≤ t) (h : 2*k ≤ j*t) (hn : n ≤ k) :
    k*t ≤ 4*(j*t-n)^2/j := by
  rw [le_div_iff₀ hj]
  have h0 : 0 ≤ j*t := by positivity
  have h1 : j*t ≤ 2*(j*t-n) := by linarith
  have h2 := mul_le_mul_of_nonneg_right (show k ≤ j*t by linarith) h0
  nlinarith [sq_le_sq₀ h0 (show 0 ≤ 2*(j*t-n) by linarith) |>.mpr h1]

theorem binversedensity_phase (C A K Z M a b g : ℝ)
    (hc : 0 < C) (hg : 0 < g) (ha : 0 < a) (hb : 0 < b)
    (hz : 0 < Z) (hm : 0 ≤ M) (ht : 0 ≤ A) (hk : a+b ≤ 2*K) :
    C*g*a*b/Z*(M*A/(C*Z)*(1/(g*a)+1/(g*b))) ≤ 2*M*A*K/Z^2 := by
  field_simp
  nlinarith [mul_le_mul_of_nonneg_left hk (show 0 ≤ M*A by positivity)]

theorem binversedensity_center :
    (2*(85+11)-40-27.1:ℝ)=124.9 ∧ (85+11-2*40:ℝ)=16 ∧
    (85+11-27.1:ℝ)=68.9 ∧ (40-27.1:ℝ)>4.62 := by norm_num

end B33

#print axioms B33.binversedensity_reciprocal
#print axioms B33.binversedensity_pair
#print axioms B33.binversedensity_tail
#print axioms B33.binversedensity_phase
#print axioms B33.binversedensity_center
