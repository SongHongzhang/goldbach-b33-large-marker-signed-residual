import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Basic.Complex.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Units.Equiv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem browstrips_block {I : Type*} [Fintype I] (w : I → ℝ) (d : ℝ)
    (hd : d ≠ 0) (hc : (Fintype.card I : ℝ) = d) :
    (∑ _i : I, (∑ j, w j)/d) = ∑ j, w j := by
  simp only [sum_const, card_univ, nsmul_eq_mul, hc]
  field_simp

theorem browstrips_cover (k j a b : ℝ) (hk : 0 < k) (hj : 0 < j) :
    (a*k+2*b*(k/j))/k = a+2*b/j := by
  field_simp

theorem browstrips_projection (a b c d : ℝ) (hab : 0 ≤ a) (hcd : 0 ≤ b)
    (hac : a ≤ c) (hbd : b ≤ d) : a*b ≤ c*d :=
  mul_le_mul hac hbd hcd (hab.trans hac)

theorem browstrips_absorb (s u v : ℝ) (h : s^2 ≤ u+v*s) : s^2 ≤ 2*u+v^2 := by
  nlinarith [sq_nonneg (s-v)]

theorem browstrips_budget (q h k r : ℝ) (hq : 0 < q) (hh : 0 < h) (hk : 0 < k) :
    ((k^4/(q*h))*r^2)*(q/k^2)^2*h=q*r^2 := by
  field_simp

theorem browstrips_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001)
    (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    let t := (x-d)/2-k
    let z₀ := 2*(p-l+0.10)+t
    let j := 4*k-x-d
    0 < z₀ → 5.57 < j-2*z₀ ∧ 21.53 < k-2*z₀ ∧
    0 < k-j ∧ 2*t-2*z₀ = 2*(t-z₀) := by
  dsimp
  intro hzpos
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.browstrips_block
#print axioms B33.browstrips_cover
#print axioms B33.browstrips_projection
#print axioms B33.browstrips_absorb
#print axioms B33.browstrips_budget
#print axioms B33.browstrips_window
