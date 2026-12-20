import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem btwosides_split (u v t : ℝ) : (u*t)*(t*v) = u*t^2*v := by ring

theorem btwosides_charge (e b w p q H : ℝ) (he : e ≤ H*p) (hb : b ≤ H*q)
    (hw : w ≤ e*b) (hp : 0 < p) (hq : 0 < q) (hh : 0 ≤ H) (hb0 : 0 ≤ b) :
    w/q ≤ H^2*p := by
  rw [div_le_iff₀ hq]
  calc
    _ ≤ _ := hw
    _ ≤ (H*p)*(H*q) := mul_le_mul he hb hb0 (by positivity)
    _ = _ := by ring

theorem btwosides_stack (a b r s : ℝ) (ha : a^2 ≤ s*r) (hb : b^2 ≤ s*r) :
    a^2+b^2 ≤ 2*s*r := by linarith

theorem btwosides_link (h r u v : ℝ)
    (hu : u^2 ≤ h*r) (hv : v ≤ h+u) (hv0 : 0 ≤ v) :
    v^2 ≤ 2*h^2+2*h*r := by
  have h1 : v^2 ≤ (h+u)^2 := by gcongr
  nlinarith [sq_nonneg (h-u)]

theorem btwosides_center :
    2-6=(-4:ℝ) ∧ 2-6-40=(-44:ℝ) ∧ -44+12.9+4=(-27.1:ℝ) ∧
      -12.9+40=(27.1:ℝ) := by norm_num

end B33

#print axioms B33.btwosides_split
#print axioms B33.btwosides_charge
#print axioms B33.btwosides_stack
#print axioms B33.btwosides_link
#print axioms B33.btwosides_center
