import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bcenterbands_shift (u v r x z d : ℤ) :
    u*z*(x-r)-v*r*(x-z)-d*r*x*z =
    (u-d*r)*x*z+(v-u)*r*z-v*r*x := by ring

theorem bcenterbands_hyperbola (a b c x z m j : ℤ)
    (h : a*x*z+b*z+c*x=m*j) :
    (a*x+b)*(a*z+c)=a*m*j+b*c := by
  rw [mul_assoc a m j,← h]
  ring

theorem bcenterbands_nonzero (a b c q u j : ℤ) (h : ¬q ∣ b*c) :
    a*(q*u)*j+b*c ≠ 0 := by
  intro he
  exact h ⟨-a*u*j,by linarith⟩

theorem bcenterbands_box (K X M : ℝ) (_hk : 0 < K)
    (hx : 0 < X) (hm : 0 < M) (h : X^3*M=K^4) :
    (K^2/X)*(K/X)*K/M=X := by
  field_simp
  linarith

theorem bcenterbands_window (k x l : ℝ) (h : k ≤ 40.02)
    (hx : 84.99 ≤ x) (hl : l ≤ 11) :
    (k+2*(x+l))/3 < x := by linarith

theorem bcenterbands_scale :
    2*(40-27.1)-(4*40-85-11)/3=(67/15:ℝ) ∧ (67/15:ℝ)<12.9 := by norm_num

end B33

#print axioms B33.bcenterbands_shift
#print axioms B33.bcenterbands_hyperbola
#print axioms B33.bcenterbands_nonzero
#print axioms B33.bcenterbands_box
#print axioms B33.bcenterbands_window
#print axioms B33.bcenterbands_scale
